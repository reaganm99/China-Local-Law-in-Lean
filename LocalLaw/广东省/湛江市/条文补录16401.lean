import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第三十七条（节选）　本条例规定由有关行政主管部门实施的行政处罚，有关行政主管部门可以依法委托公园管理机构行使。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef5102b19337_37 : Rule :=
  ⟨"本条例规定由有关行政主管部门实施的行政处罚", "有关行政主管部门", "", "依法委托公园管理机构行使", .choice⟩
theorem rule_ef5102b19337_37 (e : Evidence) :
    review check_ef5102b19337_37 e = outcome check_ef5102b19337_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef5102b19337_37.context = .yes ∧ e.party check_ef5102b19337_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef5102b19337_37.action = .yes ∧ qualification check_ef5102b19337_37 e = .yes :=
  review_iff check_ef5102b19337_37 e
example : tests check_ef5102b19337_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
