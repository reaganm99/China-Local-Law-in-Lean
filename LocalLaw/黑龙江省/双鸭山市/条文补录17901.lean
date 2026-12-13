import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第三条（节选）　文明行为促进工作坚持党委领导、政府推进、社会共治、全民参与、奖惩并举的原则，形成文明建设共建、共治、共享的长效机制。
制度和政策行动的记录与成效分核
-/
def check_bfd708fa97c9_3 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委领导、政府推进、社会共治、全民参与、奖惩并举的原则，形成文明建设共建、共治、共享的长效机制"⟩
theorem rule_bfd708fa97c9_3 (e : Evidence) (f : String → Fact) :
    ((review check_bfd708fa97c9_3 e).1 = .recorded ↔
      check_bfd708fa97c9_3.verbs ≠ [] ∧ e.scope check_bfd708fa97c9_3.context = .yes ∧
      e.sameSubject check_bfd708fa97c9_3.subject = .yes ∧
      ∀ v ∈ check_bfd708fa97c9_3.verbs, e.measure v check_bfd708fa97c9_3.subject = .yes) ∧
    review check_bfd708fa97c9_3 {e with outcome := f} = ((review check_bfd708fa97c9_3 e).1, f check_bfd708fa97c9_3.subject) :=
  ⟨recorded_iff check_bfd708fa97c9_3 e, outcome_independent check_bfd708fa97c9_3 e f⟩
example : tests check_bfd708fa97c9_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
