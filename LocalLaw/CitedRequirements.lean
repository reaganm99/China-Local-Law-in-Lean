import LocalLaw.Conditional
namespace LocalLaw.CitedRequirements
open LocalLaw.Conditional (Fact)

/-- 仅标识地方条文引用的依据类别，既不导入其他法律，也不判断其效力。 -/
inductive Source where
  | national | provincial | municipal | regional | prefecture
  | laws | regulations | administrative | localRegulations | rules
  deriving DecidableEq

structure Rule where
  context : String
  reference : String
  first : Source
  second : Option Source
  action : String

/-- 每个被引用的类别须独立核对。同类别内多份依据的版本、内容、
    适用范围和冲突由外部审查。不能把某一类别的结论外推到另一类别。
    以下仅核对给定行为与明确引用的要求是否相符，不据此推出行为是义务。 -/
structure Record where
  applies : Fact
  actionMatches : String → Fact
  compatible : Fact
  verified : Source → Fact
  conforms : Source → String → Fact

abbrev Evidence := Rule → Record

inductive Result where
  | outside | differentAction | needsReview | pending | conforms | discrepancy
  deriving DecidableEq

def checkSource (r : Rule) (x : Record) (s : Source) : Fact :=
  if x.verified s = .yes then x.conforms s r.action else .unknown

def combine : Fact → Fact → Result
  | .no, _ | _, .no => .discrepancy
  | .yes, .yes => .conforms
  | _, _ => .pending

def additional (r : Rule) (x : Record) : Fact :=
  match r.second with
  | none => .yes
  | some s => checkSource r x s

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  match x.applies, x.actionMatches r.action, x.compatible with
  | .no, _, _ => .outside
  | .yes, .no, _ => .differentAction
  | .yes, .yes, .no => .needsReview
  | .yes, .yes, .yes => combine (checkSource r x r.first) (additional r x)
  | _, _, _ => .pending

def confirmed (r : Rule) (x : Record) (s : Source) : Prop :=
  x.verified s = .yes ∧ x.conforms s r.action = .yes

def aligned (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.applies = .yes ∧ x.actionMatches r.action = .yes ∧ x.compatible = .yes ∧
  confirmed r x r.first ∧ ∀ s ∈ r.second, confirmed r x s

theorem combine_iff (a b : Fact) :
    combine a b = .conforms ↔ a = .yes ∧ b = .yes := by
  cases a <;> cases b <;> simp [combine]

theorem source_iff (r : Rule) (x : Record) (s : Source) :
    checkSource r x s = .yes ↔ confirmed r x s := by
  unfold checkSource confirmed
  split <;> simp_all

theorem aligned_iff (r : Rule) (e : Evidence) :
    review r e = .conforms ↔ aligned r e := by
  cases a : (e r).applies <;> cases b : (e r).actionMatches r.action <;>
    cases c : (e r).compatible <;> simp [review, aligned, a,b,c,combine_iff,source_iff]
  cases h : r.second <;> simp [additional,h,source_iff]

def tests (r : Rule) : List Result :=
  let f := fun a b c va vb xa xb => review r (fun _ =>
    ⟨a,fun _ => b,c,fun s => if s == r.first then va else vb,
      fun s _ => if s == r.first then xa else xb⟩)
  let g := f .yes .yes .yes
  let h := g .yes .yes
  [h .yes .yes,h .no .yes,h .unknown .yes,h .yes .no,h .yes .unknown,h .no .unknown,
   g .no .yes .yes .yes,g .unknown .yes .no .yes,g .yes .no .yes .yes,g .yes .unknown .yes .no,
   f .no .yes .yes .yes .yes .yes .yes,f .yes .no .yes .yes .yes .yes .yes,
   f .yes .yes .no .yes .yes .yes .yes,f .yes .yes .unknown .yes .yes .yes .yes]
end LocalLaw.CitedRequirements
