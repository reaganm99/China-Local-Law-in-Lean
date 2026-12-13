import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第六条（节选）　发展改革、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、城市管理、交通运输、城乡水务、农业农村、应急管理、国有资产监管、市场监督管理、能源、商务等部门按照各自职责，做好大气污染防治的监督管理工作。
按分工核对各方职责与具体任务
-/
def check_66b0fbec1776_6 : Rule :=
  ⟨"发展改革、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、城市管理、交通运输、城乡水务、农业农村、应急管理、国有资产监管、市场监督管理、能源、商务等部门", "按照各自职责，", "做好大气污染防治的监督管理工作", .separate⟩
theorem rule_66b0fbec1776_6 (e : Record) :
    confirmed check_66b0fbec1776_6 e = true ↔ e.sameCase = true ∧
      e.scope check_66b0fbec1776_6.bodies check_66b0fbec1776_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_66b0fbec1776_6 e a = true :=
  confirmed_iff check_66b0fbec1776_6 e
example : tests check_66b0fbec1776_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
