import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第二十六条（节选）　公安机关交通管理部门根据道路通行情况，可以在一定时间一定路段对电动车采取限制通行、禁止通行等交通管理措施。
分句前提与独立选择许可核查
-/
def check_b9a31a5a3abc_26 : Rule :=
  ⟨"公安机关交通管理部门根据道路通行情况，", "本分句依上下文确定的适用主体", "", "在一定时间一定路段对电动车采取限制通行、禁止通行等交通管理措施", .choice⟩
theorem rule_b9a31a5a3abc_26 (e : Evidence) :
    review check_b9a31a5a3abc_26 e = outcome check_b9a31a5a3abc_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9a31a5a3abc_26.context = .yes ∧ e.party check_b9a31a5a3abc_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9a31a5a3abc_26.action = .yes ∧ qualification check_b9a31a5a3abc_26 e = .yes :=
  review_iff check_b9a31a5a3abc_26 e
example : tests check_b9a31a5a3abc_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
