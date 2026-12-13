import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第二十二条（节选）　在过江隧道水中段上游一千米、下游三千米范围的河道内，禁止采砂。
局部禁止事项与适用对象
-/
def check_a731c7e7d414_22 : Rule :=
  ⟨"在过江隧道水中段上游一千米、下游三千米范围的河道内，", "本分句依上下文确定的适用主体", "", "采砂", .ban⟩
theorem rule_a731c7e7d414_22 (e : Evidence) :
    review check_a731c7e7d414_22 e = outcome check_a731c7e7d414_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a731c7e7d414_22.context = .yes ∧ e.party check_a731c7e7d414_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a731c7e7d414_22.action = .yes ∧ qualification check_a731c7e7d414_22 e = .yes :=
  review_iff check_a731c7e7d414_22 e
example : tests check_a731c7e7d414_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
