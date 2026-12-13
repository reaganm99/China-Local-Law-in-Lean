import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第二十四条（节选）　人才评价应科学设置周期，结合过程与结果评价。
局部规范明示行为与前置范围
-/
def check_cb17a89e187d_24 : Rule :=
  ⟨"人才评价", "本分句依上下文确定的适用主体", "", "科学设置周期，结合过程与结果评价", .duty⟩
theorem rule_cb17a89e187d_24 (e : Evidence) :
    review check_cb17a89e187d_24 e = outcome check_cb17a89e187d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb17a89e187d_24.context = .yes ∧ e.party check_cb17a89e187d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb17a89e187d_24.action = .yes ∧ qualification check_cb17a89e187d_24 e = .yes :=
  review_iff check_cb17a89e187d_24 e
example : tests check_cb17a89e187d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
