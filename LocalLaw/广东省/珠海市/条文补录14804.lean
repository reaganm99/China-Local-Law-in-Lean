import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第十条（节选）　进行供油、供电、供水、维修、海上过驳、船舶污染物接收等作业的船舶需在码头进行并靠的，并靠宽度不得超过泊位的设计靠泊宽度。
适用语境与禁止行为
-/
def check_3c4dcfe661fa_10 : Rule :=
  ⟨"进行供油、供电、供水、维修、海上过驳、船舶污染物接收等作业的船舶需在码头进行并靠的", "并靠宽度", "", "超过泊位的设计靠泊宽度", .ban⟩
theorem rule_3c4dcfe661fa_10 (e : Evidence) :
    review check_3c4dcfe661fa_10 e = outcome check_3c4dcfe661fa_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c4dcfe661fa_10.context = .yes ∧ e.party check_3c4dcfe661fa_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c4dcfe661fa_10.action = .yes ∧ qualification check_3c4dcfe661fa_10 e = .yes :=
  review_iff check_3c4dcfe661fa_10 e
example : tests check_3c4dcfe661fa_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
