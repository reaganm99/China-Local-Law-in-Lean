import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二十二条（节选）　经营快递业务的企业无正当理由不得低于成本价格提供快递服务，不得实施市场垄断行为。
局部禁止事项与适用对象
-/
def check_21a3c99fbc5d_22 : Rule :=
  ⟨"经营快递业务的企业无正当理由", "本分句依上下文确定的适用主体", "", "低于成本价格提供快递服务", .ban⟩
theorem rule_21a3c99fbc5d_22 (e : Evidence) :
    review check_21a3c99fbc5d_22 e = outcome check_21a3c99fbc5d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_21a3c99fbc5d_22.context = .yes ∧ e.party check_21a3c99fbc5d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21a3c99fbc5d_22.action = .yes ∧ qualification check_21a3c99fbc5d_22 e = .yes :=
  review_iff check_21a3c99fbc5d_22 e
example : tests check_21a3c99fbc5d_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
