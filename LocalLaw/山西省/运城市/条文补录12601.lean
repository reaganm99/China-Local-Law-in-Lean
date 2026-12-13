import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第五条（节选）　市、新绛县人民政府发展和改革、工业和信息化、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、文化旅游等主管部门以及行政审批服务管理、能源、林业草原、地质勘查等有关单位在各自的职责范围内，做好古堆泉水资源保护相关工作。
按分工核对各方职责与具体任务
-/
def check_a5a2842ebe55_5 : Rule :=
  ⟨"市、新绛县人民政府发展和改革、工业和信息化、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、文化旅游等主管部门以及行政审批服务管理、能源、林业草原、地质勘查等有关单位", "在各自的职责范围内，", "做好古堆泉水资源保护相关工作", .separate⟩
theorem rule_a5a2842ebe55_5 (e : Record) :
    confirmed check_a5a2842ebe55_5 e = true ↔ e.sameCase = true ∧
      e.scope check_a5a2842ebe55_5.bodies check_a5a2842ebe55_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_a5a2842ebe55_5 e a = true :=
  confirmed_iff check_a5a2842ebe55_5 e
example : tests check_a5a2842ebe55_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
