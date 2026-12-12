import LocalLaw.Conditional

namespace LocalLaw.Referrals
open LocalLaw.Conditional (Fact)

inductive Target where
  | criminal | judicial | statutes | administrative | regulations

structure Rule where
  article : String
  target : Target
  premise : String

/-- 只核对条文指定的责任分支或转致范围。每个档案条号单独取证。
    scope 包括前文限定的行为、主体、适用情形和例外。criminal 只能由外部提供。
    后三项分别指已核明有符合该前提的法律、行政法规或其他法规规定。 -/
structure Record where
  scope : Fact
  criminal : Fact
  statute : Fact
  administrative : Fact
  otherRegulation : Fact

abbrev Evidence := String → String → Record

def either : Fact → Fact → Fact
  | .yes, _ | _, .yes => .yes
  | .no, .no => .no
  | _, _ => .unknown

def prerequisite (t : Target) (e : Record) : Fact :=
  match t with
  | .criminal | .judicial => e.criminal
  | .statutes => e.statute
  | .administrative => either e.statute e.administrative
  | .regulations => either e.statute (either e.administrative e.otherRegulation)

inductive Result where
  | outside | pending | follow | criminal | judicial
  deriving DecidableEq

def effect : Target → Result
  | .criminal => .criminal
  | .judicial => .judicial
  | _ => .follow

def evaluate (t : Target) (e : Record) : Result :=
  match e.scope, prerequisite t e with
  | .no, _ | _, .no => .outside
  | .yes, .yes => effect t
  | _, _ => .pending

def review (r : Rule) (x : Evidence) : Result :=
  evaluate r.target (x r.article r.premise)

def supported (r : Rule) (x : Evidence) : Prop :=
  let e := x r.article r.premise
  e.scope = .yes ∧ prerequisite r.target e = .yes

theorem reached (t : Target) (e : Record) :
    evaluate t e = effect t ↔ e.scope = .yes ∧ prerequisite t e = .yes := by
  cases h : e.scope <;> cases p : prerequisite t e <;> cases t <;>
    simp [evaluate, h, p, effect]

theorem supported_iff (r : Rule) (x : Evidence) :
    review r x = effect r.target ↔ supported r x :=
  reached r.target (x r.article r.premise)

def tests (r : Rule) : List Result :=
  let f := fun e => review r (fun _ _ => e)
  [f ⟨.yes,.yes,.no,.no,.no⟩, f ⟨.yes,.no,.yes,.no,.no⟩,
   f ⟨.yes,.no,.no,.yes,.no⟩, f ⟨.yes,.no,.no,.no,.yes⟩,
   f ⟨.yes,.unknown,.unknown,.no,.no⟩, f ⟨.unknown,.yes,.yes,.yes,.yes⟩,
   f ⟨.no,.yes,.yes,.yes,.yes⟩, f ⟨.yes,.no,.no,.no,.no⟩]

example : either .unknown .yes = .yes := rfl
example : either .no .unknown = .unknown := rfl

end LocalLaw.Referrals
