import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第四条（节选）　文明行为促进工作坚持党委统一领导、政府组织实施、社会协同推进、公民共同参与，构建共建、共治、共享工作格局。
制度和政策行动的记录与成效分核
-/
def check_75bcef496782_4 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委统一领导、政府组织实施、社会协同推进、公民共同参与，构建共建、共治、共享工作格局"⟩
theorem rule_75bcef496782_4 (e : Evidence) (f : String → Fact) :
    ((review check_75bcef496782_4 e).1 = .recorded ↔
      check_75bcef496782_4.verbs ≠ [] ∧ e.scope check_75bcef496782_4.context = .yes ∧
      e.sameSubject check_75bcef496782_4.subject = .yes ∧
      ∀ v ∈ check_75bcef496782_4.verbs, e.measure v check_75bcef496782_4.subject = .yes) ∧
    review check_75bcef496782_4 {e with outcome := f} = ((review check_75bcef496782_4 e).1, f check_75bcef496782_4.subject) :=
  ⟨recorded_iff check_75bcef496782_4 e, outcome_independent check_75bcef496782_4 e f⟩
example : tests check_75bcef496782_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第五条（节选）　文明行为促进工作坚持以人民为中心，遵循规范与倡导相结合、重点治理与统筹推进相结合、激励与惩戒相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_75bcef496782_5 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "以人民为中心，遵循规范与倡导相结合、重点治理与统筹推进相结合、激励与惩戒相结合的原则"⟩
theorem rule_75bcef496782_5 (e : Evidence) (f : String → Fact) :
    ((review check_75bcef496782_5 e).1 = .recorded ↔
      check_75bcef496782_5.verbs ≠ [] ∧ e.scope check_75bcef496782_5.context = .yes ∧
      e.sameSubject check_75bcef496782_5.subject = .yes ∧
      ∀ v ∈ check_75bcef496782_5.verbs, e.measure v check_75bcef496782_5.subject = .yes) ∧
    review check_75bcef496782_5 {e with outcome := f} = ((review check_75bcef496782_5 e).1, f check_75bcef496782_5.subject) :=
  ⟨recorded_iff check_75bcef496782_5 e, outcome_independent check_75bcef496782_5 e f⟩
example : tests check_75bcef496782_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
