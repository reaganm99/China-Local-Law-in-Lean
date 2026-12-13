import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第四条（节选）　发展改革、自然资源和规划、公安、财政、城市管理、住房城乡建设、数据和政务服务、商务、工业和信息化、应急管理、水利、交通运输、农业农村、市场监管、卫生健康、气象等部门，应当按照各自职责做好生态环境保护的相关工作。
按分工核对各方职责与具体任务
-/
def check_30e576357e9a_4 : Rule :=
  ⟨"发展改革、自然资源和规划、公安、财政、城市管理、住房城乡建设、数据和政务服务、商务、工业和信息化、应急管理、水利、交通运输、农业农村、市场监管、卫生健康、气象等部门", "，应当按照各自职责", "做好生态环境保护的相关工作", .separate⟩
theorem rule_30e576357e9a_4 (e : Record) :
    confirmed check_30e576357e9a_4 e = true ↔ e.sameCase = true ∧
      e.scope check_30e576357e9a_4.bodies check_30e576357e9a_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_30e576357e9a_4 e a = true :=
  confirmed_iff check_30e576357e9a_4 e
example : tests check_30e576357e9a_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
