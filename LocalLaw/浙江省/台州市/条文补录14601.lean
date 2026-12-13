import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第二十四条（节选）　有关行政主管部门可以在其法定职权范围内，将本条例规定的行政处罚委托黄岩区综合行政执法部门实施。
适用语境与选择办理
-/
def check_b34c6488b7fd_24 : Rule :=
  ⟨"有关行政主管部门", "有关行政主管部门", "", "在其法定职权范围内，将本条例规定的行政处罚委托黄岩区综合行政执法部门实施", .choice⟩
theorem rule_b34c6488b7fd_24 (e : Evidence) :
    review check_b34c6488b7fd_24 e = outcome check_b34c6488b7fd_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b34c6488b7fd_24.context = .yes ∧ e.party check_b34c6488b7fd_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b34c6488b7fd_24.action = .yes ∧ qualification check_b34c6488b7fd_24 e = .yes :=
  review_iff check_b34c6488b7fd_24 e
example : tests check_b34c6488b7fd_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
