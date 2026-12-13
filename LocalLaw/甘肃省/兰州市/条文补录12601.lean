import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第六条（节选）　发展改革、教育、工信、公安、民政、人社、自然资源、生态环境、住建、交通运输、商务、文旅、卫生健康、应急、林草、市场监管、金融、城管、数据等有关部门以及黄河风情线大景区管理机构应当按照各自职责做好文明城市建设促进工作。
按分工核对各方职责与具体任务
-/
def check_24ab4220355f_6 : Rule :=
  ⟨"发展改革、教育、工信、公安、民政、人社、自然资源、生态环境、住建、交通运输、商务、文旅、卫生健康、应急、林草、市场监管、金融、城管、数据等有关部门以及黄河风情线大景区管理机构", "应当按照各自职责", "做好文明城市建设促进工作", .separate⟩
theorem rule_24ab4220355f_6 (e : Record) :
    confirmed check_24ab4220355f_6 e = true ↔ e.sameCase = true ∧
      e.scope check_24ab4220355f_6.bodies check_24ab4220355f_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_24ab4220355f_6 e a = true :=
  confirmed_iff check_24ab4220355f_6 e
example : tests check_24ab4220355f_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第十九条（节选）　市、县（区）人民政府及其相关部门和单位在各自职责范围内做好河道保洁工作。
按分工核对各方职责与具体任务
-/
def check_f772148ff8c2_19 : Rule :=
  ⟨"市、县（区）人民政府及其相关部门和单位", "在各自职责范围内", "做好河道保洁工作", .separate⟩
theorem rule_f772148ff8c2_19 (e : Record) :
    confirmed check_f772148ff8c2_19 e = true ↔ e.sameCase = true ∧
      e.scope check_f772148ff8c2_19.bodies check_f772148ff8c2_19.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f772148ff8c2_19 e a = true :=
  confirmed_iff check_f772148ff8c2_19 e
example : tests check_f772148ff8c2_19 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
