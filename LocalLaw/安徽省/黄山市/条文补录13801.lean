import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第十六条（节选）　经营者不得超出规定的地点、线路、范围或者未经授权从事经营。
适用语境与禁止行为
-/
def check_11481a4da9fc_16 : Rule :=
  ⟨"经营者", "经营者", "", "超出规定的地点、线路、范围或者未经授权从事经营", .ban⟩
theorem rule_11481a4da9fc_16 (e : Evidence) :
    review check_11481a4da9fc_16 e = outcome check_11481a4da9fc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_11481a4da9fc_16.context = .yes ∧ e.party check_11481a4da9fc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11481a4da9fc_16.action = .yes ∧ qualification check_11481a4da9fc_16 e = .yes :=
  review_iff check_11481a4da9fc_16 e
example : tests check_11481a4da9fc_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
