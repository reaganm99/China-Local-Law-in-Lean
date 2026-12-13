import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第十九条（节选）　保护区的林木，禁止采伐。
局部禁止事项与适用对象
-/
def check_f312c8f03281_19 : Rule :=
  ⟨"保护区的林木，", "本分句依上下文确定的适用主体", "", "采伐", .ban⟩
theorem rule_f312c8f03281_19 (e : Evidence) :
    review check_f312c8f03281_19 e = outcome check_f312c8f03281_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f312c8f03281_19.context = .yes ∧ e.party check_f312c8f03281_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f312c8f03281_19.action = .yes ∧ qualification check_f312c8f03281_19 e = .yes :=
  review_iff check_f312c8f03281_19 e
example : tests check_f312c8f03281_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
