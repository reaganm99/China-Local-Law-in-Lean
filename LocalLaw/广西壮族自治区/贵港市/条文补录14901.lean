import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第十二条（节选）　市、县（市）人民政府公安机关交通管理部门可以根据法律、法规规定和道路交通状况，在客运站点、公共交通枢纽、商业聚集区、公共服务机构等人员聚集区域的车行道两侧，设置临停快走区域，用于机动车临时停靠上下乘客。
明示主体的整句选择办理
-/
def check_7701f799edc0_12 : Rule :=
  ⟨"市、县（市）人民政府公安机关交通管理部门", "市、县（市）人民政府公安机关交通管理部门", "", "根据法律、法规规定和道路交通状况，在客运站点、公共交通枢纽、商业聚集区、公共服务机构等人员聚集区域的车行道两侧，设置临停快走区域，用于机动车临时停靠上下乘客", .choice⟩
theorem rule_7701f799edc0_12 (e : Evidence) :
    review check_7701f799edc0_12 e = outcome check_7701f799edc0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7701f799edc0_12.context = .yes ∧ e.party check_7701f799edc0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7701f799edc0_12.action = .yes ∧ qualification check_7701f799edc0_12 e = .yes :=
  review_iff check_7701f799edc0_12 e
example : tests check_7701f799edc0_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
