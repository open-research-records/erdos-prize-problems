/-
Copyright: MIT, see LICENSE.

The answer audit: decides whether a submitted `answer` is an explicit formula.

Problems that ask Erdős's "find the formula" questions are stated here as `Target answer`, where the
submitter supplies `answer` (a definition in their `Answer.lean`). Without a rule on `answer`, such a
target is closed by `answer := <the left-hand side>`. This audit is that rule. It is trusted code
(default branch only); it runs on the elaborated, kernel-checked definition, inside the sandbox.

It collects every constant in `answer`'s value, unfolding only the definitions that `Answer.lean`
itself added (those are audited the same way), and accepts the answer only if every constant is
  * on the allowlist's `free` list (arithmetic, `Real.log`, `Real.exp`, `Real.sqrt`, `Real.pi`, …);
  * on its `closed_only` list (`Finset.sum`, `Nat.factorial`, floor, …) and used in a subterm that
    does not mention the answer's variables (so it can build constants such as `∑ i ∈ range 10, …`
    but cannot iterate or branch on the variables, which would allow a brute-force formula);
  * a theorem (proofs carry no data);
  * an instance from the imported libraries (instances are not unfolded; the operations that use
    them must themselves be on the allowlist), unless it is forbidden.
Everything else is refused, and the `forbidden` list gives the reason for the common cases
(`Classical.choose`, `sSup`, `Nat.find`, limits, `sorryAx`, the problem's own definitions).
It also refuses dependent `∀` (quantifiers) inside the value, and checks that `answer` has exactly
the type the target expects (so no coercion can be inserted when the target is elaborated).

Output: one line `ANSWER-AUDIT <json>` with `ok`, `findings` and `constants`.
-/
import Lean

open Lean Meta

namespace AnswerAudit

structure Config where
  /-- Constants allowed anywhere. -/
  free : Std.HashSet Name := {}
  /-- Constants allowed only in a subterm that does not mention the answer's variables. -/
  closedOnly : Std.HashSet Name := {}
  /-- Operations allowed anywhere when their first (type) argument is one of the listed types,
  and only in variable-free subterms otherwise. -/
  typed : Std.HashMap Name (Array Name) := {}
  /-- Forbidden constants with the reason shown to the submitter. -/
  forbidden : Std.HashMap Name String := {}
  /-- Forbidden name prefixes with the reason. -/
  forbiddenPrefixes : Array (Name × String) := #[]

structure State where
  visited : Std.HashSet Name := {}
  findings : Array String := #[]
  used : Std.HashSet Name := {}
  fresh : Nat := 0

abbrev M := ReaderT (Config × Environment × Option ModuleIdx) (StateT State Id)

def addFinding (s : String) : M Unit :=
  modify fun st => if st.findings.contains s then st else { st with findings := st.findings.push s }

def freshFVar : M Expr := do
  let st ← get
  set { st with fresh := st.fresh + 1 }
  return .fvar ⟨Name.mkNum `_answer_audit st.fresh⟩

/-- Is `c` one of the submission's own constants? -/
def isOwn (c : Name) : M Bool := do
  let (_, env, own) ← read
  match own, env.getModuleIdxFor? c with
  | some i, some j => return i == j
  | _, _ => return false

def forbiddenReason (c : Name) : M (Option String) := do
  let (cfg, _, _) ← read
  if let some r := cfg.forbidden[c]? then return some r
  for (p, r) in cfg.forbiddenPrefixes do
    -- string prefix, so `Erdos` covers `Erdos142.r`
    if p.toString.isPrefixOf c.toString then return some r
  match c with
  | .str _ s =>
    if s == "rec" || s == "recOn" || s == "brecOn" || s == "binductionOn" || s == "casesOn" then
      return some "recursion and pattern matching are not allowed in an answer"
    return none
  | _ => return none

/-- Variables are the fvars this audit introduced for the answer's (and its helpers') parameters. -/
def mentionsVar (vars : Std.HashSet FVarId) (e : Expr) : Bool :=
  (e.find? fun x => match x with | .fvar f => vars.contains f | _ => false).isSome

mutual

partial def checkConst (c : Name) (app : Expr) (args : Array Expr) (vars : Std.HashSet FVarId) : M Unit := do
  let (cfg, env, _) ← read
  if let some r ← forbiddenReason c then
    addFinding s!"`{c}` is not allowed: {r}"
    return
  if ← isOwn c then
    auditOwn c
    return
  let some info := env.find? c
    | addFinding s!"unknown constant `{c}`"; return
  if info matches .thmInfo _ then return
  modify fun st => { st with used := st.used.insert c }
  if cfg.free.contains c then return
  if let some tys := cfg.typed[c]? then
    let ty := (args[0]?).bind fun a => a.constName?
    if ty.any tys.contains then return
    if mentionsVar vars app then
      addFinding s!"`{c}` at type `{(ty.map toString).getD "?"}` may only be applied to constants, not to the answer's variables"
    return
  if cfg.closedOnly.contains c then
    if mentionsVar vars app then
      addFinding s!"`{c}` may only be used in a constant subterm (one that does not mention the answer's variables)"
    return
  if isInstanceCore env c then return
  addFinding s!"`{c}` is not on the answer allowlist (checker/answer_allowlist.json)"

/-- Walk an expression. `vars`: fvars standing for the answer's variables. `closed`: whether we are
inside a closed-only application (lambdas there bind local indices, not variables). -/
partial def walk (e : Expr) (vars : Std.HashSet FVarId) (closed : Bool) : M Unit := do
  match e with
  | .bvar _ | .fvar _ | .mvar _ | .sort _ | .lit _ => return
  | .const c _ => checkConst c e #[] vars
  | .mdata _ b => walk b vars closed
  | .proj s _ b =>
    let (cfg, _, _) ← read
    unless cfg.free.contains s do
      addFinding s!"projection out of `{s}` is not allowed in an answer"
    walk b vars closed
  | .lam _ ty body _ =>
    walk ty vars closed
    let x ← freshFVar
    let vars' := if closed then vars else vars.insert x.fvarId!
    walk (body.instantiate1 x) vars' closed
  | .forallE _ ty body _ =>
    walk ty vars closed
    if body.hasLooseBVars then
      addFinding "quantifiers (a dependent ∀ or a Π-type) are not allowed inside an answer"
    let x ← freshFVar
    walk (body.instantiate1 x) vars closed
  | .letE _ ty v body _ =>
    walk ty vars closed
    walk v vars closed
    let x ← freshFVar
    walk (body.instantiate1 x) (vars.insert x.fvarId!) closed
  | .app .. =>
    let f := e.getAppFn
    let args := e.getAppArgs
    match f with
    | .const c _ =>
      checkConst c e args vars
      let (cfg, _, _) ← read
      let closedHere := closed || cfg.closedOnly.contains c ||
        ((cfg.typed[c]?).isSome && !((args[0]?).bind (·.constName?)).any (fun t => (cfg.typed[c]?.getD #[]).contains t))
      for a in args do walk a vars closedHere
    | _ =>
      walk f vars closed
      for a in args do walk a vars closed

/-- Audit a definition the submission added: its value is walked with its parameters as variables. -/
partial def auditOwn (c : Name) : M Unit := do
  if (← get).visited.contains c then return
  modify fun st => { st with visited := st.visited.insert c }
  let (_, env, _) ← read
  match env.find? c with
  | some (.thmInfo _) => return
  | some (.defnInfo d) =>
    if d.safety != .safe then
      addFinding s!"`{c}` is not a safe definition"
    walk d.value {} false
  | some _ => addFinding s!"`{c}` must be a plain definition (`def`, `abbrev` or `instance`)"
  | none => addFinding s!"unknown constant `{c}`"

end

def parseConfig (j : Json) : Except String Config := do
  let names (k : String) : Except String (Array Name) := do
    let a ← (j.getObjValD k).getArr?
    a.mapM fun x => do return (← x.getStr?).toName
  let free ← names "free"
  let closed ← names "closed_only"
  let typedObj ← (j.getObjValD "typed").getObj?
  let mut typed : Std.HashMap Name (Array Name) := {}
  for ⟨k, v⟩ in typedObj.toArray do
    let tys ← v.getArr?
    typed := typed.insert k.toName (← tys.mapM fun x => do return (← x.getStr?).toName)
  let forb ← (j.getObjValD "forbidden").getObj?
  let mut forbidden : Std.HashMap Name String := {}
  for ⟨k, v⟩ in forb.toArray do
    forbidden := forbidden.insert k.toName (← v.getStr?)
  let fp ← (j.getObjValD "forbidden_prefixes").getObj?
  let prefixes ← fp.toArray.mapM fun ⟨k, v⟩ => do return (k.toName, ← v.getStr?)
  return { free := Std.HashSet.ofArray free, closedOnly := Std.HashSet.ofArray closed, typed,
           forbidden, forbiddenPrefixes := prefixes }

/-- Audit `answerName` for the target definition `targetName` (`def Target (answer : T) : Prop`). -/
def run (targetName answerName : Name) (configJson : String) : CoreM Unit := do
  let env ← getEnv
  let mut findings : Array String := #[]
  let mut used : Array Name := #[]
  match Json.parse configJson >>= parseConfig with
  | .error e => findings := findings.push s!"internal: bad allowlist: {e}"
  | .ok cfg =>
    let own := env.getModuleIdx? `Answer
    match env.find? targetName, env.find? answerName with
    | none, _ => findings := findings.push s!"internal: no target definition `{targetName}`"
    | _, none => findings := findings.push s!"Answer.lean must define `{answerName}` (at the root, no namespace)"
    | some tgt, some ans =>
      if own.isNone || env.getModuleIdxFor? answerName != own then
        findings := findings.push s!"`{answerName}` must be defined in Answer.lean"
      let expected := match tgt.type with
        | .forallE _ d _ _ => some d
        | _ => none
      if !ans.levelParams.isEmpty then
        findings := findings.push s!"`{answerName}` must not be universe polymorphic"
      if expected != some ans.type then
        findings := findings.push s!"`{answerName}` must have exactly the type the target expects: {expected.map toString |>.getD "?"}"
      match ans with
      | .defnInfo _ => pure ()
      | _ => findings := findings.push s!"`{answerName}` must be a `def` (or `noncomputable def`)"
      let ((), st) := ((auditOwn answerName).run (cfg, env, own)).run {}
      findings := findings ++ st.findings
      used := st.used.toArray.qsort (·.toString < ·.toString)
  let out := Json.mkObj [
    ("ok", Json.bool findings.isEmpty),
    ("findings", Json.arr (findings.map Json.str)),
    ("constants", Json.arr (used.map fun n => Json.str n.toString))]
  IO.println s!"ANSWER-AUDIT {out.compress}"

end AnswerAudit
