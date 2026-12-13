import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第五条（节选）　发展和改革、工业和信息化、公安、自然资源和规划、住房和城乡建设、城市管理综合行政执法、交通运输、农业农村、商务、应急管理、市场监督管理、财政、行政审批等部门在各自职责范围内，共同做好大气污染防治监督管理工作。
按分工核对职责与协同记录
-/
def check_e3cf3aa6b199_5 : Rule :=
  ⟨"发展和改革、工业和信息化、公安、自然资源和规划、住房和城乡建设、城市管理综合行政执法、交通运输、农业农村、商务、应急管理、市场监督管理、财政、行政审批等部门", "在各自职责范围内，", "共同做好大气污染防治监督管理工作", .coordinated⟩
theorem rule_e3cf3aa6b199_5 (e : Record) :
    confirmed check_e3cf3aa6b199_5 e = true ↔ e.sameCase = true ∧
      e.scope check_e3cf3aa6b199_5.bodies check_e3cf3aa6b199_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e3cf3aa6b199_5 e a = true :=
  confirmed_iff check_e3cf3aa6b199_5 e
example : tests check_e3cf3aa6b199_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
