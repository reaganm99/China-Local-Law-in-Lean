import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第十三条（节选）　出租人不得采取停止供水、供电、供热、供燃气等方式或者采取暴力、威胁等非法方式，迫使承租人变更、解除租赁合同，提前收回租赁住房。
整句前提与禁止行为
-/
def check_6d3113ccfabc_13 : Rule :=
  ⟨"出租人", "出租人", "", "采取停止供水、供电、供热、供燃气等方式或者采取暴力、威胁等非法方式，迫使承租人变更、解除租赁合同，提前收回租赁住房", .ban⟩
theorem rule_6d3113ccfabc_13 (e : Evidence) :
    review check_6d3113ccfabc_13 e = outcome check_6d3113ccfabc_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d3113ccfabc_13.context = .yes ∧ e.party check_6d3113ccfabc_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d3113ccfabc_13.action = .yes ∧ qualification check_6d3113ccfabc_13 e = .yes :=
  review_iff check_6d3113ccfabc_13 e
example : tests check_6d3113ccfabc_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
