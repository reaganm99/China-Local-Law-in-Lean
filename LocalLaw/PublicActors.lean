import LocalLaw.Conditional

namespace LocalLaw.PublicActors
open LocalLaw.Conditional (Fact)

inductive Category where
  | unit | individual | organization | citizen | legalPerson | otherOrganization | naturalPerson | unincorporated
  deriving DecidableEq

inductive Mode where
  | duty | ban | right | option
  deriving DecidableEq

structure Rule where
  context : String
  categories : List Category
  mode : Mode
  action : String

inductive Result where
  | otherCase | unknown | complied | missing | prohibited | notObserved
  | exercised | notExercised | chosen | notChosen
  deriving DecidableEq

/-- 机构、单位、个人等称谓按本法规的实际语义认定，同一当事人可符合多种身份。
    欠缺身份材料不作为明确排除身份的证据。 -/
structure Evidence where
  applied : String → Fact
  identity : Category → Fact
  observed : String → Fact

def classify (r : Rule) (e : Evidence) : Fact :=
  if r.categories.any (fun c => e.identity c == .yes) then .yes
  else if r.categories.any (fun c => e.identity c == .unknown) then .unknown
  else .no

def judge : Mode → Fact → Result
  | _, .unknown => .unknown
  | .duty, .yes => .complied
  | .duty, .no => .missing
  | .ban, .yes => .prohibited
  | .ban, .no => .notObserved
  | .right, .yes => .exercised
  | .right, .no => .notExercised
  | .option, .yes => .chosen
  | .option, .no => .notChosen

def assess (r : Rule) (e : Evidence) : Result :=
  match e.applied r.context, classify r e with
  | .no, _ | _, .no => .otherCase
  | .yes, .yes => judge r.mode (e.observed r.action)
  | _, _ => .unknown

theorem class_iff (r : Rule) (e : Evidence) :
    classify r e = .yes ↔ ∃ c ∈ r.categories, e.identity c = .yes := by
  unfold classify
  split
  · rename_i h
    simpa [List.any_eq_true] using h
  · rename_i h
    split <;> simp_all [List.any_eq_true]

theorem observed_iff (r : Rule) (e : Evidence) :
    assess r e = judge r.mode .yes ↔ e.applied r.context = .yes ∧
      (∃ c ∈ r.categories, e.identity c = .yes) ∧ e.observed r.action = .yes := by
  rw [← class_iff]
  cases a : e.applied r.context <;> cases k : classify r e <;> cases m : r.mode <;>
    cases o : e.observed r.action <;> simp [assess,a,k,m,o,judge]

def tests (r : Rule) : List Result :=
  let a := r.categories.headD .individual
  let b := r.categories.getLast?.getD .unit
  let only := fun (c : Category) (other : Fact) (t : Category) => if t == c then .yes else other
  let e : Evidence := ⟨fun _ => .yes, only a .no, fun _ => .yes⟩
  [assess r e, assess r {e with identity := only b .no},
   assess r {e with identity := only b .unknown},
   assess r {e with identity := fun _ => .no},
   assess r {e with identity := fun _ => .unknown},
   assess r {e with applied := fun _ => .no}, assess r {e with applied := fun _ => .unknown},
   assess r {e with observed := fun _ => .no}, assess r {e with observed := fun _ => .unknown}]

end LocalLaw.PublicActors
