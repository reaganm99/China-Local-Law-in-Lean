import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第十九条（节选）　建设文明乡村，完善村规民约，开展文明村镇、文明农户创建，树立文明乡风。
制度和政策行动的记录与成效分核
-/
def check_de46115e1705_19 : Rule :=
  ⟨"建设文明乡村，", ["完善"], "村规民约，开展文明村镇、文明农户创建，树立文明乡风"⟩
theorem rule_de46115e1705_19 (e : Evidence) (f : String → Fact) :
    ((review check_de46115e1705_19 e).1 = .recorded ↔
      check_de46115e1705_19.verbs ≠ [] ∧ e.scope check_de46115e1705_19.context = .yes ∧
      e.sameSubject check_de46115e1705_19.subject = .yes ∧
      ∀ v ∈ check_de46115e1705_19.verbs, e.measure v check_de46115e1705_19.subject = .yes) ∧
    review check_de46115e1705_19 {e with outcome := f} = ((review check_de46115e1705_19 e).1, f check_de46115e1705_19.subject) :=
  ⟨recorded_iff check_de46115e1705_19 e, outcome_independent check_de46115e1705_19 e f⟩
example : tests check_de46115e1705_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
