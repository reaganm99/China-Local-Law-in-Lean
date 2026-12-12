import LocalLaw.Standards

namespace LocalLaw.Documentary
open LocalLaw.Conditional (Fact)
open LocalLaw.Standards (assess Result negative)

inductive Mode where
  | explain | record | specify | submit | attach | sign | publish
  deriving DecidableEq

structure Rule where
  lead : String
  mode : Mode
  modifier : Option String
  verb : String
  first : String
  others : List String

/-- scope 包含责任主体、适用事项、条件、时点与例外。
    performed 核对原文动作，例如出具、提交或公开。给出文书不等于已经完成提交。
    present 对记载内容等逐项取证。保留成一项的并列、选择或条件须整体判断。
    modifier 只核对另列的书面、及时等原文限定。 -/
structure Record where
  scope : Fact
  performed : Mode → String → Fact
  present : String → Fact
  modifier : String → Fact

abbrev Evidence := Rule → Record

def requirements (r : Rule) (e : Evidence) : List Fact :=
  let x := e r
  x.performed r.mode r.verb ::
    ((r.first :: r.others).map x.present ++ r.modifier.toList.map x.modifier)

def review (r : Rule) (e : Evidence) : Result :=
  match (e r).scope with
  | .no => .outside
  | .unknown => .pending
  | .yes => assess (requirements r e)

def deficient (r : Rule) (e : Evidence) : Prop :=
  (e r).scope = .yes ∧
  ((e r).performed r.mode r.verb = .no ∨
    (∃ t ∈ r.first :: r.others, (e r).present t = .no) ∨
    ∃ t ∈ r.modifier.toList, (e r).modifier t = .no)

theorem gap_iff (r : Rule) (e : Evidence) :
    review r e = .unmet ↔ deficient r e := by
  cases h : (e r).scope <;>
    simp [review, deficient, h, negative, requirements, List.mem_map, or_assoc]
  simp only [eq_comm]

def tests (r : Rule) : List Result :=
  let sample := fun a b c d => review r (fun _ => ⟨a, fun _ _ => b, fun _ => c, fun _ => d⟩)
  let only := fun k => review r (fun _ => ⟨.yes, fun m _ => if m == k then .yes else .unknown,
    fun _ => .yes, fun _ => .yes⟩)
  [only .explain, only .record, only .specify, only .submit, only .attach, only .sign, only .publish,
   sample .yes .no .yes .yes, sample .yes .yes .no .yes, sample .yes .yes .yes .no,
   sample .yes .yes .yes .unknown, sample .yes .unknown .yes .yes,
   sample .no .no .no .no, sample .unknown .yes .yes .yes, sample .yes .unknown .no .yes]

example : review ⟨"申请书", .record, none, "载明", "申请人姓名", ["联系方式"]⟩
    (fun _ => ⟨.yes, fun _ _ => .yes,
      fun t => if t == "联系方式" then .no else .yes, fun _ => .unknown⟩) = .unmet := rfl

end LocalLaw.Documentary
