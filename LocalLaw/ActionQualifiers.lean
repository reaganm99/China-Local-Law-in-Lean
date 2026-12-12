import LocalLaw.Conditional

namespace LocalLaw.ActionQualifiers
open LocalLaw.Conditional (Fact)

inductive Qualifier where
  | timely | immediate | periodic | proactive | truthful | written | publicly
  | onSite | onTime | annual | free | priority | accurate | complete | proper | full
  deriving DecidableEq

structure Rule where
  context : String
  action : String
  primary : Qualifier
  additional : Option Qualifier

/-- 核对时先确认行为人、时段、适用范围及例外。及时、立即、定期等标准分别
    依据原文和外部事实给出。不能将及时视作立即，也不能用一次行为代替定期取证。 -/
structure Record where
  applicable : Fact
  performed : Fact
  evidence : Qualifier → Fact

abbrev Evidence := Rule → Record

def extra (r : Rule) (x : Record) : Fact :=
  match r.additional with
  | none => .yes
  | some q => x.evidence q

inductive Finding where
  | outside | pending | missing | wrongPrimary | wrongAdditional | bothWrong | met
  deriving DecidableEq

def assess : Fact → Fact → Finding
  | .no, .no => .bothWrong
  | .no, _ => .wrongPrimary
  | _, .no => .wrongAdditional
  | .yes, .yes => .met
  | _, _ => .pending

def review (r : Rule) (e : Evidence) : Finding :=
  let x := e r
  match x.applicable, x.performed with
  | .no, _ => .outside
  | .yes, .no => .missing
  | .yes, .yes => assess (x.evidence r.primary) (extra r x)
  | _, _ => .pending

def fulfilled (r : Rule) (e : Evidence) : Prop :=
  (e r).applicable = .yes ∧ (e r).performed = .yes ∧
    (e r).evidence r.primary = .yes ∧
    ∀ q, r.additional = some q → (e r).evidence q = .yes

theorem assess_iff (a b : Fact) : assess a b = .met ↔ a = .yes ∧ b = .yes := by
  cases a <;> cases b <;> decide

theorem extra_iff (r : Rule) (x : Record) :
    extra r x = .yes ↔ ∀ q, r.additional = some q → x.evidence q = .yes := by
  cases h : r.additional <;> simp [extra,h]

theorem met_iff (r : Rule) (e : Evidence) :
    review r e = .met ↔ fulfilled r e := by
  cases a : (e r).applicable <;> cases b : (e r).performed <;>
    simp [review,fulfilled,a,b,assess_iff,extra_iff]

def tests (r : Rule) : List Finding :=
  let f := fun a b c d => review r (fun _ =>
    ⟨a,b,fun q => if q == r.primary then c else d⟩)
  let g := f .yes .yes
  let only := fun q => review r (fun _ =>
    ⟨.yes,.yes,fun p => if p == q then .yes else .unknown⟩)
  [g .yes .yes,g .no .yes,g .unknown .yes,g .yes .no,g .yes .unknown,
   g .no .no,g .unknown .no,f .no .yes .yes .yes,f .unknown .yes .yes .yes,
   f .yes .no .yes .yes,f .yes .unknown .yes .yes,
   only .timely,only .immediate,only .periodic,only .written,only .truthful]

end LocalLaw.ActionQualifiers
