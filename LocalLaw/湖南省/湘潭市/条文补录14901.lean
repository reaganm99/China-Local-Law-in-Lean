import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第十条（节选）　市、县（市）卫生健康主管部门应当利用长株潭采供血一体化信息平台建立健全献血者资料库和稀有血型公民资料库，建立捐献登记备案制度，并逐步实现上下联网管理。
明示主体的整句履行义务
-/
def check_d06fbeb054ee_10 : Rule :=
  ⟨"市、县（市）卫生健康主管部门", "市、县（市）卫生健康主管部门", "", "利用长株潭采供血一体化信息平台建立健全献血者资料库和稀有血型公民资料库，建立捐献登记备案制度，并逐步实现上下联网管理", .duty⟩
theorem rule_d06fbeb054ee_10 (e : Evidence) :
    review check_d06fbeb054ee_10 e = outcome check_d06fbeb054ee_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_d06fbeb054ee_10.context = .yes ∧ e.party check_d06fbeb054ee_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d06fbeb054ee_10.action = .yes ∧ qualification check_d06fbeb054ee_10 e = .yes :=
  review_iff check_d06fbeb054ee_10 e
example : tests check_d06fbeb054ee_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文节选
第六条（节选）　公安机关交通管理部门可以在老旧小区等周边，选择具备条件的支路，划定夜间、周末、法定假期或者其他时段停放机动车的路段，明确停车时间和停车要求，设置相应的交通标识、标线，供机动车临时免费停放。
明示主体的整句选择办理
-/
def check_64764830dd78_6 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "在老旧小区等周边，选择具备条件的支路，划定夜间、周末、法定假期或者其他时段停放机动车的路段，明确停车时间和停车要求，设置相应的交通标识、标线，供机动车临时免费停放", .choice⟩
theorem rule_64764830dd78_6 (e : Evidence) :
    review check_64764830dd78_6 e = outcome check_64764830dd78_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_64764830dd78_6.context = .yes ∧ e.party check_64764830dd78_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64764830dd78_6.action = .yes ∧ qualification check_64764830dd78_6 e = .yes :=
  review_iff check_64764830dd78_6 e
example : tests check_64764830dd78_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
