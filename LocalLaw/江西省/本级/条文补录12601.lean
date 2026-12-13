import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、财政、公安、住房城乡建设、农业农村、自然资源、市场监督管理、水行政、林业、生态环境、应急管理、档案等部门应当在各自职责范围内做好与公路相关的工作。
按分工核对各方职责与具体任务
-/
def check_831da815302e_5 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、财政、公安、住房城乡建设、农业农村、自然资源、市场监督管理、水行政、林业、生态环境、应急管理、档案等部门", "应当在各自职责范围内", "做好与公路相关的工作", .separate⟩
theorem rule_831da815302e_5 (e : Record) :
    confirmed check_831da815302e_5 e = true ↔ e.sameCase = true ∧
      e.scope check_831da815302e_5.bodies check_831da815302e_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_831da815302e_5 e a = true :=
  confirmed_iff check_831da815302e_5 e
example : tests check_831da815302e_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第五条（节选）　县级以上人民政府发展改革、住房和城乡建设、生态环境、自然资源、工业和信息化、交通运输、科学技术、教育、农业农村、林业、水利、文化和旅游、公安等部门在各自职责范围内做好气候资源保护和利用的相关工作。
按分工核对各方职责与具体任务
-/
def check_0e237a72c83b_5 : Rule :=
  ⟨"县级以上人民政府发展改革、住房和城乡建设、生态环境、自然资源、工业和信息化、交通运输、科学技术、教育、农业农村、林业、水利、文化和旅游、公安等部门", "在各自职责范围内", "做好气候资源保护和利用的相关工作", .separate⟩
theorem rule_0e237a72c83b_5 (e : Record) :
    confirmed check_0e237a72c83b_5 e = true ↔ e.sameCase = true ∧
      e.scope check_0e237a72c83b_5.bodies check_0e237a72c83b_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_0e237a72c83b_5 e a = true :=
  confirmed_iff check_0e237a72c83b_5 e
example : tests check_0e237a72c83b_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
