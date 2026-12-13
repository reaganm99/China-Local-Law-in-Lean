import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第六条（节选）　市、县（市、区）人民政府发展改革、行政审批、工业和信息化、公安、自然资源、住房城乡建设、交通运输、商务、市场监管、城市管理执法、农业农村、林业、水务、教育、气象等有关部门在各自职责范围内履行大气污染防治监督管理职责。
按分工核对各方职责与具体任务
-/
def check_9baf11b4df71_6 : Rule :=
  ⟨"市、县（市、区）人民政府发展改革、行政审批、工业和信息化、公安、自然资源、住房城乡建设、交通运输、商务、市场监管、城市管理执法、农业农村、林业、水务、教育、气象等有关部门", "在各自职责范围内", "履行大气污染防治监督管理职责", .separate⟩
theorem rule_9baf11b4df71_6 (e : Record) :
    confirmed check_9baf11b4df71_6 e = true ↔ e.sameCase = true ∧
      e.scope check_9baf11b4df71_6.bodies check_9baf11b4df71_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_9baf11b4df71_6 e a = true :=
  confirmed_iff check_9baf11b4df71_6 e
example : tests check_9baf11b4df71_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第五条（节选）　市、县（市、区）发展改革、住房和城乡建设、行政审批、自然资源、生态环境、应急管理、财政、国有资产监督管理、市场监督管理、公安、信访等部门，按照各自职责做好集中供热管理工作。
按分工核对各方职责与具体任务
-/
def check_670cafe70ca9_5 : Rule :=
  ⟨"市、县（市、区）发展改革、住房和城乡建设、行政审批、自然资源、生态环境、应急管理、财政、国有资产监督管理、市场监督管理、公安、信访等部门", "，按照各自职责", "做好集中供热管理工作", .separate⟩
theorem rule_670cafe70ca9_5 (e : Record) :
    confirmed check_670cafe70ca9_5 e = true ↔ e.sameCase = true ∧
      e.scope check_670cafe70ca9_5.bodies check_670cafe70ca9_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_670cafe70ca9_5 e a = true :=
  confirmed_iff check_670cafe70ca9_5 e
example : tests check_670cafe70ca9_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
