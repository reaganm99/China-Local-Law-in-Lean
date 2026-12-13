import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第五条（节选）　市、县(市、区)人民政府发展和改革、科学技术、工业和信息化、公安、规划和自然资源、住房和城乡建设、城市管理、交通运输、农业农村、商务、卫生健康、应急管理、市场监督管理、行政审批、能源、税务、海关等部门，在各自职责范围内负责固体废物污染环境防治的监督管理工作。
按分工核对各方职责与具体任务
-/
def check_ed87aab0dcb2_5 : Rule :=
  ⟨"市、县(市、区)人民政府发展和改革、科学技术、工业和信息化、公安、规划和自然资源、住房和城乡建设、城市管理、交通运输、农业农村、商务、卫生健康、应急管理、市场监督管理、行政审批、能源、税务、海关等部门", "，在各自职责范围内", "负责固体废物污染环境防治的监督管理工作", .separate⟩
theorem rule_ed87aab0dcb2_5 (e : Record) :
    confirmed check_ed87aab0dcb2_5 e = true ↔ e.sameCase = true ∧
      e.scope check_ed87aab0dcb2_5.bodies check_ed87aab0dcb2_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_ed87aab0dcb2_5 e a = true :=
  confirmed_iff check_ed87aab0dcb2_5 e
example : tests check_ed87aab0dcb2_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
