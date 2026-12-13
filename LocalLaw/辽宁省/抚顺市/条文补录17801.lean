import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第十五条（节选）　禁止在环境卫生设施用地范围内或者作业场所挖掘，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_06e405dce61d_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在环境卫生设施用地范围内或者作业场所挖掘", .ban⟩
theorem rule_06e405dce61d_15 (e : Evidence) :
    review check_06e405dce61d_15 e = outcome check_06e405dce61d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_06e405dce61d_15.context = .yes ∧ e.party check_06e405dce61d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06e405dce61d_15.action = .yes ∧ qualification check_06e405dce61d_15 e = .yes :=
  review_iff check_06e405dce61d_15 e
example : tests check_06e405dce61d_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
