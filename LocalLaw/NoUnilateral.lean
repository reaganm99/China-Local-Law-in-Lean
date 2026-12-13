import LocalLaw.Conditional

namespace LocalLaw.NoUnilateral
open LocalLaw.Conditional (Fact)

inductive Gate where
  | approval | consent | permission | authority | confirmation | reviewConsent
  | writtenConsent | writtenApproval
  deriving DecidableEq

structure Rule where
  context : String
  issuer : String
  gate : Option Gate
  requiresUnilateral : Bool
  action : String

/-- 同一事项、同一行为时点的证据。仅写“擅自”时不补入原文没有的批准机关。
    是否属于擅自实施须外部核定，有明示门槛时另查对应机关和同意方式。 -/
structure Record where
  applies : Fact
  happened : Fact
  unilateral : Fact
  obtained : String → Gate → Fact

abbrev Evidence := Rule → Record

def missing (r : Rule) (x : Record) : Fact :=
  match r.gate with
  | none => .yes
  | some k =>
    match x.obtained r.issuer k with
    | .yes => .no
    | .no => .yes
    | .unknown => .unknown

def manner (r : Rule) (x : Record) : Fact :=
  if r.requiresUnilateral then x.unilateral else .yes

inductive Finding where
  | outside | pending | notTriggered | triggered
  deriving DecidableEq

def decideCase : Fact → Fact → Fact → Fact → Finding
  | .no, _, _, _ => .outside
  | .yes, .no, _, _ | .yes, _, .no, _ | .yes, _, _, .no => .notTriggered
  | .yes, .yes, .yes, .yes => .triggered
  | _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Finding :=
  let x := e r
  decideCase x.applies x.happened (missing r x) (manner r x)

def triggered (r : Rule) (e : Evidence) : Prop :=
  (e r).applies = .yes ∧ (e r).happened = .yes ∧
    (∀ k, r.gate = some k → (e r).obtained r.issuer k = .no) ∧
    (r.requiresUnilateral = true → (e r).unilateral = .yes)

theorem cases_iff (a b c d : Fact) :
    decideCase a b c d = .triggered ↔ a = .yes ∧ b = .yes ∧ c = .yes ∧ d = .yes := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem missing_iff (r : Rule) (x : Record) :
    missing r x = .yes ↔ ∀ k, r.gate = some k → x.obtained r.issuer k = .no := by
  cases h : r.gate with
  | none => simp [missing,h]
  | some k => cases a : x.obtained r.issuer k <;> simp [missing,h,a]

theorem triggered_iff (r : Rule) (e : Evidence) :
    review r e = .triggered ↔ triggered r e := by
  cases h : r.requiresUnilateral <;>
    simp [review,triggered,cases_iff,missing_iff,manner,h]

def tests (r : Rule) : List Finding :=
  let f := fun a b c d => review r (fun _ => ⟨a,b,c,fun _ _ => d⟩)
  let g := f .yes .yes
  let only := fun k => review r (fun _ =>
    ⟨.yes,.yes,.yes,fun _ t => if t == k then .yes else .no⟩)
  [g .yes .no,g .no .no,g .unknown .no,g .yes .yes,g .yes .unknown,
   f .no .yes .yes .no,f .unknown .yes .yes .no,f .yes .no .yes .no,
   f .yes .unknown .yes .no,only .approval,only .consent,only .authority,
   only .writtenConsent,only .permission]

end LocalLaw.NoUnilateral
