import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第六条（节选）　市人民政府发展改革、公安、财政、规划和自然资源、生态环境、住房和城乡建设、交通运输、水行政、市场监督、行政审批等部门，在各自职责范围内做好建筑垃圾管理的相关工作。
按分工核对各方职责与具体任务
-/
def check_c74753939a5b_6 : Rule :=
  ⟨"市人民政府发展改革、公安、财政、规划和自然资源、生态环境、住房和城乡建设、交通运输、水行政、市场监督、行政审批等部门", "，在各自职责范围内", "做好建筑垃圾管理的相关工作", .separate⟩
theorem rule_c74753939a5b_6 (e : Record) :
    confirmed check_c74753939a5b_6 e = true ↔ e.sameCase = true ∧
      e.scope check_c74753939a5b_6.bodies check_c74753939a5b_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c74753939a5b_6 e a = true :=
  confirmed_iff check_c74753939a5b_6 e
example : tests check_c74753939a5b_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
