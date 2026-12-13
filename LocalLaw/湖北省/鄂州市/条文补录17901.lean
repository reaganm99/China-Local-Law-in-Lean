import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第四条（节选）　现代物流业发展坚持市场主导、政府引导，统筹推进、创新驱动，绿色低碳、安全韧性的原则。
制度和政策行动的记录与成效分核
-/
def check_f56d63836b01_4 : Rule :=
  ⟨"现代物流业发展", ["坚持"], "市场主导、政府引导，统筹推进、创新驱动，绿色低碳、安全韧性的原则"⟩
theorem rule_f56d63836b01_4 (e : Evidence) (f : String → Fact) :
    ((review check_f56d63836b01_4 e).1 = .recorded ↔
      check_f56d63836b01_4.verbs ≠ [] ∧ e.scope check_f56d63836b01_4.context = .yes ∧
      e.sameSubject check_f56d63836b01_4.subject = .yes ∧
      ∀ v ∈ check_f56d63836b01_4.verbs, e.measure v check_f56d63836b01_4.subject = .yes) ∧
    review check_f56d63836b01_4 {e with outcome := f} = ((review check_f56d63836b01_4 e).1, f check_f56d63836b01_4.subject) :=
  ⟨recorded_iff check_f56d63836b01_4 e, outcome_independent check_f56d63836b01_4 e f⟩
example : tests check_f56d63836b01_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
