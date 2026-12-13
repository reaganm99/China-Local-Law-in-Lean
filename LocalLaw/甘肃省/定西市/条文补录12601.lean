import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第十条（节选）　漳县发展和改革、住房和城乡建设、自然资源、生态环境、交通运输、水务、文体旅游、市场监管、应急管理、公安等部门，应当在各自职责范围内，负责汪氏家族墓地保护、管理和利用的相关工作。
按分工核对各方职责与具体任务
-/
def check_cc4364dfccc8_10 : Rule :=
  ⟨"漳县发展和改革、住房和城乡建设、自然资源、生态环境、交通运输、水务、文体旅游、市场监管、应急管理、公安等部门", "，应当在各自职责范围内，", "负责汪氏家族墓地保护、管理和利用的相关工作", .separate⟩
theorem rule_cc4364dfccc8_10 (e : Record) :
    confirmed check_cc4364dfccc8_10 e = true ↔ e.sameCase = true ∧
      e.scope check_cc4364dfccc8_10.bodies check_cc4364dfccc8_10.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_cc4364dfccc8_10 e a = true :=
  confirmed_iff check_cc4364dfccc8_10 e
example : tests check_cc4364dfccc8_10 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第七条（节选）　市、县（区）文物、发展和改革、财政、公安、农业农村、住房和城乡建设、自然资源、生态环境、应急管理、民政、档案等部门，按照各自职责，做好红色资源保护传承的相关工作。
按分工核对各方职责与具体任务
-/
def check_36b7e20ad8e0_7 : Rule :=
  ⟨"市、县（区）文物、发展和改革、财政、公安、农业农村、住房和城乡建设、自然资源、生态环境、应急管理、民政、档案等部门", "，按照各自职责，", "做好红色资源保护传承的相关工作", .separate⟩
theorem rule_36b7e20ad8e0_7 (e : Record) :
    confirmed check_36b7e20ad8e0_7 e = true ↔ e.sameCase = true ∧
      e.scope check_36b7e20ad8e0_7.bodies check_36b7e20ad8e0_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_36b7e20ad8e0_7 e a = true :=
  confirmed_iff check_36b7e20ad8e0_7 e
example : tests check_36b7e20ad8e0_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
