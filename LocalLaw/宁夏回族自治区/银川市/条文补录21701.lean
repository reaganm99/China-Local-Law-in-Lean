import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第十九条（节选）　行政执法责任制考核应采取行政执法主体自我考核与同级人民政府考核相结合的方式进行。
局部规范明示行为与前置范围
-/
def check_2ce60144cea6_19 : Rule :=
  ⟨"本条适用范围与共同条件", "行政执法责任制考核", "", "采取行政执法主体自我考核与同级人民政府考核相结合的方式进行", .duty⟩
theorem rule_2ce60144cea6_19 (e : Evidence) :
    review check_2ce60144cea6_19 e = outcome check_2ce60144cea6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ce60144cea6_19.context = .yes ∧ e.party check_2ce60144cea6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ce60144cea6_19.action = .yes ∧ qualification check_2ce60144cea6_19 e = .yes :=
  review_iff check_2ce60144cea6_19 e
example : tests check_2ce60144cea6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
