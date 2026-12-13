import LocalLaw.Conditional

namespace LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

inductive Aspect where
  | basis | principle | means | occasion | recipient | target
  | executor | subjectMatter | purpose | timing | joint
  deriving DecidableEq

structure Rule where
  context : String
  aspect : Aspect
  conduct : String

/-- 核对同一事项中基础行为的证据与明列限定的证据，二者都以完整原文为准。
例如向谁报告要核对接收者，何时报告要另核时间。仅有其他种类的记录不能替代当前限定。 -/
structure Evidence where
  scope : String → Fact
  linked : Fact
  action : String → Fact
  qualification : Aspect → String → Fact

inductive Result where
  | outside | unrelated | pending | matched | noAction | wrongQualification
  | noActionAndMismatch | missingWithUnknown | mismatchWithUnknown
  deriving DecidableEq

def combine : Fact → Fact → Result
  | .yes, .yes => .matched
  | .yes, .no => .wrongQualification
  | .no, .yes => .noAction
  | .no, .no => .noActionAndMismatch
  | .unknown, .no => .mismatchWithUnknown
  | .no, .unknown => .missingWithUnknown
  | _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope r.context, e.linked with
  | .no, _ => .outside
  | .yes, .no => .unrelated
  | .yes, .yes => combine (e.action r.conduct) (e.qualification r.aspect r.conduct)
  | _, _ => .pending

theorem outcomes (r : Rule) (e : Evidence) :
    (review r e = .matched ↔
      e.scope r.context = .yes ∧ e.linked = .yes ∧
      e.action r.conduct = .yes ∧ e.qualification r.aspect r.conduct = .yes) ∧
    (review r e = .wrongQualification ↔
      e.scope r.context = .yes ∧ e.linked = .yes ∧
      e.action r.conduct = .yes ∧ e.qualification r.aspect r.conduct = .no) := by
  unfold review
  cases e.scope r.context <;> cases e.linked <;> simp
  cases e.action r.conduct <;> cases e.qualification r.aspect r.conduct <;> decide

def tests (r : Rule) : List Result :=
  let f := fun a b => review r ⟨fun _ => .yes, .yes, fun _ => a, fun _ _ => b⟩
  let g := fun s l => review r ⟨fun _ => s, l, fun _ => .yes, fun _ _ => .yes⟩
  let h := fun p => review r ⟨fun _ => .yes, .yes, fun _ => .yes,
    fun a _ => if a = p then .yes else .unknown⟩
  [g .no .yes, g .unknown .yes, g .yes .no, g .yes .unknown,
   f .yes .yes, f .yes .no, f .yes .unknown, f .no .yes, f .no .no,
   f .no .unknown, f .unknown .yes, f .unknown .no, f .unknown .unknown,
   h .basis, h .principle, h .means, h .occasion, h .recipient, h .target,
   h .executor, h .subjectMatter, h .purpose, h .timing, h .joint]

end LocalLaw.QualifiedConduct
