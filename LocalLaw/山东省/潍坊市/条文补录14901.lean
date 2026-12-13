import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第三十二条（节选）　公安机关交通管理部门可以在学校、幼儿园周边设置临时停车区域，供接送学生、幼儿的车辆临时停车。
明示主体的整句选择办理
-/
def check_3b38080ff161_32 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "在学校、幼儿园周边设置临时停车区域，供接送学生、幼儿的车辆临时停车", .choice⟩
theorem rule_3b38080ff161_32 (e : Evidence) :
    review check_3b38080ff161_32 e = outcome check_3b38080ff161_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b38080ff161_32.context = .yes ∧ e.party check_3b38080ff161_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b38080ff161_32.action = .yes ∧ qualification check_3b38080ff161_32 e = .yes :=
  review_iff check_3b38080ff161_32 e
example : tests check_3b38080ff161_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第四十四条（节选）　道路管理部门、公安机关交通管理部门应当在路口设置提示标志、标线。
明示主体的整句履行义务
-/
def check_3b38080ff161_44 : Rule :=
  ⟨"道路管理部门、公安机关交通管理部门", "道路管理部门、公安机关交通管理部门", "", "在路口设置提示标志、标线", .duty⟩
theorem rule_3b38080ff161_44 (e : Evidence) :
    review check_3b38080ff161_44 e = outcome check_3b38080ff161_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b38080ff161_44.context = .yes ∧ e.party check_3b38080ff161_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b38080ff161_44.action = .yes ∧ qualification check_3b38080ff161_44 e = .yes :=
  review_iff check_3b38080ff161_44 e
example : tests check_3b38080ff161_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
