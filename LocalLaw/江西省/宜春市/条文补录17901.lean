import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第三条（节选）　文明行为促进工作坚持党委领导、政府主导、全民参与相统一，坚持依法治市和以德治市相结合，注重发挥公民的主体作用。
制度和政策行动的记录与成效分核
-/
def check_380079c54302_3 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委领导、政府主导、全民参与相统一，坚持依法治市和以德治市相结合，注重发挥公民的主体作用"⟩
theorem rule_380079c54302_3 (e : Evidence) (f : String → Fact) :
    ((review check_380079c54302_3 e).1 = .recorded ↔
      check_380079c54302_3.verbs ≠ [] ∧ e.scope check_380079c54302_3.context = .yes ∧
      e.sameSubject check_380079c54302_3.subject = .yes ∧
      ∀ v ∈ check_380079c54302_3.verbs, e.measure v check_380079c54302_3.subject = .yes) ∧
    review check_380079c54302_3 {e with outcome := f} = ((review check_380079c54302_3 e).1, f check_380079c54302_3.subject) :=
  ⟨recorded_iff check_380079c54302_3 e, outcome_independent check_380079c54302_3 e f⟩
example : tests check_380079c54302_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
