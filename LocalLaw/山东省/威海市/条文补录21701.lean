import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第二十一条（节选）　公民应当文明就医,尊重医学规律和医务人员,不得侮辱、诽谤、威胁、殴打医务人员,不得在医疗场所聚众闹事。
局部规范明示行为与前置范围
-/
def check_7605d4e0e6dc_21 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "文明就医,尊重医学规律和医务人员", .duty⟩
theorem rule_7605d4e0e6dc_21 (e : Evidence) :
    review check_7605d4e0e6dc_21 e = outcome check_7605d4e0e6dc_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7605d4e0e6dc_21.context = .yes ∧ e.party check_7605d4e0e6dc_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7605d4e0e6dc_21.action = .yes ∧ qualification check_7605d4e0e6dc_21 e = .yes :=
  review_iff check_7605d4e0e6dc_21 e
example : tests check_7605d4e0e6dc_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
