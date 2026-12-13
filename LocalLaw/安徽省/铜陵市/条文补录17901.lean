import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第十二条（节选）　个人饲养犬只的，倡导每户只养一只。
制度和政策行动的记录与成效分核
-/
def check_50f446337642_12 : Rule :=
  ⟨"个人饲养犬只的，", ["倡导"], "每户只养一只"⟩
theorem rule_50f446337642_12 (e : Evidence) (f : String → Fact) :
    ((review check_50f446337642_12 e).1 = .recorded ↔
      check_50f446337642_12.verbs ≠ [] ∧ e.scope check_50f446337642_12.context = .yes ∧
      e.sameSubject check_50f446337642_12.subject = .yes ∧
      ∀ v ∈ check_50f446337642_12.verbs, e.measure v check_50f446337642_12.subject = .yes) ∧
    review check_50f446337642_12 {e with outcome := f} = ((review check_50f446337642_12 e).1, f check_50f446337642_12.subject) :=
  ⟨recorded_iff check_50f446337642_12 e, outcome_independent check_50f446337642_12 e f⟩
example : tests check_50f446337642_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第三条（节选）　文明行为促进工作坚持党委领导、政府实施、社会参与、奖惩结合、统筹推进的原则。
制度和政策行动的记录与成效分核
-/
def check_96e99a09e514_3 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委领导、政府实施、社会参与、奖惩结合、统筹推进的原则"⟩
theorem rule_96e99a09e514_3 (e : Evidence) (f : String → Fact) :
    ((review check_96e99a09e514_3 e).1 = .recorded ↔
      check_96e99a09e514_3.verbs ≠ [] ∧ e.scope check_96e99a09e514_3.context = .yes ∧
      e.sameSubject check_96e99a09e514_3.subject = .yes ∧
      ∀ v ∈ check_96e99a09e514_3.verbs, e.measure v check_96e99a09e514_3.subject = .yes) ∧
    review check_96e99a09e514_3 {e with outcome := f} = ((review check_96e99a09e514_3 e).1, f check_96e99a09e514_3.subject) :=
  ⟨recorded_iff check_96e99a09e514_3 e, outcome_independent check_96e99a09e514_3 e f⟩
example : tests check_96e99a09e514_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
