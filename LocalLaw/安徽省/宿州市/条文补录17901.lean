import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第三条（节选）　砀山酥梨产业发展坚持政府引导、市场主导，标准引领、质量优先，品牌赋能、创新驱动的原则。
制度和政策行动的记录与成效分核
-/
def check_e0b3d5aa808d_3 : Rule :=
  ⟨"砀山酥梨产业发展", ["坚持"], "政府引导、市场主导，标准引领、质量优先，品牌赋能、创新驱动的原则"⟩
theorem rule_e0b3d5aa808d_3 (e : Evidence) (f : String → Fact) :
    ((review check_e0b3d5aa808d_3 e).1 = .recorded ↔
      check_e0b3d5aa808d_3.verbs ≠ [] ∧ e.scope check_e0b3d5aa808d_3.context = .yes ∧
      e.sameSubject check_e0b3d5aa808d_3.subject = .yes ∧
      ∀ v ∈ check_e0b3d5aa808d_3.verbs, e.measure v check_e0b3d5aa808d_3.subject = .yes) ∧
    review check_e0b3d5aa808d_3 {e with outcome := f} = ((review check_e0b3d5aa808d_3 e).1, f check_e0b3d5aa808d_3.subject) :=
  ⟨recorded_iff check_e0b3d5aa808d_3 e, outcome_independent check_e0b3d5aa808d_3 e f⟩
example : tests check_e0b3d5aa808d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
