import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十八条（节选）　道路测试、示范应用主体应当在公安机关交通管理部门指导下对事故过程进行技术分析，将事故原因、责任认定结果以及完整的事故分析报告报送市工业和信息化主管部门、市公安机关交通管理部门。
明示主体的整句履行义务
-/
def check_58d4255729b2_28 : Rule :=
  ⟨"道路测试、示范应用主体", "道路测试、示范应用主体", "", "在公安机关交通管理部门指导下对事故过程进行技术分析，将事故原因、责任认定结果以及完整的事故分析报告报送市工业和信息化主管部门、市公安机关交通管理部门", .duty⟩
theorem rule_58d4255729b2_28 (e : Evidence) :
    review check_58d4255729b2_28 e = outcome check_58d4255729b2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_58d4255729b2_28.context = .yes ∧ e.party check_58d4255729b2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58d4255729b2_28.action = .yes ∧ qualification check_58d4255729b2_28 e = .yes :=
  review_iff check_58d4255729b2_28 e
example : tests check_58d4255729b2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
