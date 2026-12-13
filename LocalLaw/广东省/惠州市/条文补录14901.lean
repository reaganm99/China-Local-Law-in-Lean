import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第三十四条（节选）　林业、城市管理综合执法、水利、农业农村、公安等主管部门可以在法定权限内委托惠州西湖风景名胜区管理机构实施本条例规定的行政处罚。
明示主体的整句选择办理
-/
def check_ac2da1bd71ad_34 : Rule :=
  ⟨"林业、城市管理综合执法、水利、农业农村、公安等主管部门", "林业、城市管理综合执法、水利、农业农村、公安等主管部门", "", "在法定权限内委托惠州西湖风景名胜区管理机构实施本条例规定的行政处罚", .choice⟩
theorem rule_ac2da1bd71ad_34 (e : Evidence) :
    review check_ac2da1bd71ad_34 e = outcome check_ac2da1bd71ad_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac2da1bd71ad_34.context = .yes ∧ e.party check_ac2da1bd71ad_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac2da1bd71ad_34.action = .yes ∧ qualification check_ac2da1bd71ad_34 e = .yes :=
  review_iff check_ac2da1bd71ad_34 e
example : tests check_ac2da1bd71ad_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
