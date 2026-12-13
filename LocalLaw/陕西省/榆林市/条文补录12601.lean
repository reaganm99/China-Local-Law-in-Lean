import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第五条（节选）　市、靖边县人民政府发展和改革、教育、公安、财政、自然资源和规划、生态环境、交通运输、农业农村、应急管理、市场监督管理、林业和草原等部门在各自职责范围内，做好与统万城遗址保护有关的工作。
按分工核对各方职责与具体任务
-/
def check_e57a31b82af3_5 : Rule :=
  ⟨"市、靖边县人民政府发展和改革、教育、公安、财政、自然资源和规划、生态环境、交通运输、农业农村、应急管理、市场监督管理、林业和草原等部门", "在各自职责范围内，", "做好与统万城遗址保护有关的工作", .separate⟩
theorem rule_e57a31b82af3_5 (e : Record) :
    confirmed check_e57a31b82af3_5 e = true ↔ e.sameCase = true ∧
      e.scope check_e57a31b82af3_5.bodies check_e57a31b82af3_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e57a31b82af3_5 e a = true :=
  confirmed_iff check_e57a31b82af3_5 e
example : tests check_e57a31b82af3_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
