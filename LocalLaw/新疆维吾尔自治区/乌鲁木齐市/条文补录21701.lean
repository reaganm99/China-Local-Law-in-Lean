import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第九条（节选）　公民、法人和其他组织应对违反本规定的行为向公安机关举报。
局部规范明示行为与前置范围
-/
def check_cb2b2b2597cb_9 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "对违反本规定的行为向公安机关举报", .duty⟩
theorem rule_cb2b2b2597cb_9 (e : Evidence) :
    review check_cb2b2b2597cb_9 e = outcome check_cb2b2b2597cb_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb2b2b2597cb_9.context = .yes ∧ e.party check_cb2b2b2597cb_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb2b2b2597cb_9.action = .yes ∧ qualification check_cb2b2b2597cb_9 e = .yes :=
  review_iff check_cb2b2b2597cb_9 e
example : tests check_cb2b2b2597cb_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
