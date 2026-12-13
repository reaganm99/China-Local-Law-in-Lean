import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第五条（节选）　市、县（区）人民政府水务、住房和城乡建设、发展和改革、工业和信息化、财政、规划和自然资源、交通运输、农业农村、卫生健康、公安、应急管理等部门在各自职责范围内，做好水污染防治工作。
按分工核对各方职责与具体任务
-/
def check_e3b261dde8e6_5 : Rule :=
  ⟨"市、县（区）人民政府水务、住房和城乡建设、发展和改革、工业和信息化、财政、规划和自然资源、交通运输、农业农村、卫生健康、公安、应急管理等部门", "在各自职责范围内，", "做好水污染防治工作", .separate⟩
theorem rule_e3b261dde8e6_5 (e : Record) :
    confirmed check_e3b261dde8e6_5 e = true ↔ e.sameCase = true ∧
      e.scope check_e3b261dde8e6_5.bodies check_e3b261dde8e6_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e3b261dde8e6_5 e a = true :=
  confirmed_iff check_e3b261dde8e6_5 e
example : tests check_e3b261dde8e6_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
