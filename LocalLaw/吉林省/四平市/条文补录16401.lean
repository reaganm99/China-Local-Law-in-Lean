import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第三十条（节选）　按照城市管理相对集中行政处罚权规定，市、县（市）人民政府可以依法将本条例中公安机关交通管理部门行使的有关行政处罚权交由城市管理行政执法部门行使。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c5f4d9d4e108_30 : Rule :=
  ⟨"按照城市管理相对集中行政处罚权规定", "市、县（市）人民政府", "", "依法将本条例中公安机关交通管理部门行使的有关行政处罚权交由城市管理行政执法部门行使", .choice⟩
theorem rule_c5f4d9d4e108_30 (e : Evidence) :
    review check_c5f4d9d4e108_30 e = outcome check_c5f4d9d4e108_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5f4d9d4e108_30.context = .yes ∧ e.party check_c5f4d9d4e108_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5f4d9d4e108_30.action = .yes ∧ qualification check_c5f4d9d4e108_30 e = .yes :=
  review_iff check_c5f4d9d4e108_30 e
example : tests check_c5f4d9d4e108_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
