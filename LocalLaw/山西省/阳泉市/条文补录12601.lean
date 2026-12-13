import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第四条（节选）　市、县(区)人民政府发展和改革、工业和信息化、财政、规划和自然资源、生态环境、住房和城乡建设、交通运输、应急管理、市场监督管理、行政审批服务管理、能源等有关部门，按照各自职责，共同做好供热管理工作。
按分工核对职责与协同记录
-/
def check_574e8e95fe28_4 : Rule :=
  ⟨"市、县(区)人民政府发展和改革、工业和信息化、财政、规划和自然资源、生态环境、住房和城乡建设、交通运输、应急管理、市场监督管理、行政审批服务管理、能源等有关部门", "，按照各自职责，", "共同做好供热管理工作", .coordinated⟩
theorem rule_574e8e95fe28_4 (e : Record) :
    confirmed check_574e8e95fe28_4 e = true ↔ e.sameCase = true ∧
      e.scope check_574e8e95fe28_4.bodies check_574e8e95fe28_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_574e8e95fe28_4 e a = true :=
  confirmed_iff check_574e8e95fe28_4 e
example : tests check_574e8e95fe28_4 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
