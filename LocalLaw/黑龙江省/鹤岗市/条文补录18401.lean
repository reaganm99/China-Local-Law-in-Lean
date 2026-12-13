import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第二十四条（节选）　准许进入公园广场的车辆，应当按照公园广场管理机构规定的速度和路线行驶，
首项明确行为的履行义务
-/
def check_2908e4d3bf54_24 : Rule :=
  ⟨"准许进入公园广场的车辆，", "本分句依上下文确定的适用主体", "", "按照公园广场管理机构规定的速度和路线行驶", .duty⟩
theorem rule_2908e4d3bf54_24 (e : Evidence) :
    review check_2908e4d3bf54_24 e = outcome check_2908e4d3bf54_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2908e4d3bf54_24.context = .yes ∧ e.party check_2908e4d3bf54_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2908e4d3bf54_24.action = .yes ∧ qualification check_2908e4d3bf54_24 e = .yes :=
  review_iff check_2908e4d3bf54_24 e
example : tests check_2908e4d3bf54_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
