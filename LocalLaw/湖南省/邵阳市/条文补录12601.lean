import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第五条（节选）　市、县（市、区）人民政府水行政、生态环境、发展和改革、工业和信息化、教育、公安、财政、自然资源和规划、住房和城乡建设、城市管理、交通运输、农业农村、林业、文旅广体、卫生健康、应急管理等有关部门应当按照职责分工，做好本行政区域内资江保护工作。
按分工核对各方职责与具体任务
-/
def check_35b2af2797c6_5 : Rule :=
  ⟨"市、县（市、区）人民政府水行政、生态环境、发展和改革、工业和信息化、教育、公安、财政、自然资源和规划、住房和城乡建设、城市管理、交通运输、农业农村、林业、文旅广体、卫生健康、应急管理等有关部门", "应当按照职责分工，", "做好本行政区域内资江保护工作", .separate⟩
theorem rule_35b2af2797c6_5 (e : Record) :
    confirmed check_35b2af2797c6_5 e = true ↔ e.sameCase = true ∧
      e.scope check_35b2af2797c6_5.bodies check_35b2af2797c6_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_35b2af2797c6_5 e a = true :=
  confirmed_iff check_35b2af2797c6_5 e
example : tests check_35b2af2797c6_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
