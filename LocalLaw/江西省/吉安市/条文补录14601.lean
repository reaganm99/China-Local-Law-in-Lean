import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第五十一条（节选）　有关部门可以依照法律、法规的规定，委托具有管理公共事务职能的水库管理单位行使对污染水库水质行为的行政处罚。
适用语境与选择办理
-/
def check_63b72d68c5c6_51 : Rule :=
  ⟨"有关部门", "有关部门", "", "依照法律、法规的规定，委托具有管理公共事务职能的水库管理单位行使对污染水库水质行为的行政处罚", .choice⟩
theorem rule_63b72d68c5c6_51 (e : Evidence) :
    review check_63b72d68c5c6_51 e = outcome check_63b72d68c5c6_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_63b72d68c5c6_51.context = .yes ∧ e.party check_63b72d68c5c6_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63b72d68c5c6_51.action = .yes ∧ qualification check_63b72d68c5c6_51 e = .yes :=
  review_iff check_63b72d68c5c6_51 e
example : tests check_63b72d68c5c6_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
