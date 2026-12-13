import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第四十四条（节选）　在重污染天气集中出现的季节，市、县（区）人民政府可以组织错峰生产。
适用语境与选择办理
-/
def check_ded606e038a1_44 : Rule :=
  ⟨"在重污染天气集中出现的季节", "市、县（区）人民政府", "", "组织错峰生产", .choice⟩
theorem rule_ded606e038a1_44 (e : Evidence) :
    review check_ded606e038a1_44 e = outcome check_ded606e038a1_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_ded606e038a1_44.context = .yes ∧ e.party check_ded606e038a1_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ded606e038a1_44.action = .yes ∧ qualification check_ded606e038a1_44 e = .yes :=
  review_iff check_ded606e038a1_44 e
example : tests check_ded606e038a1_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
