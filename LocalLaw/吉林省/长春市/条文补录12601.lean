import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第九条（节选）　政务服务和数字化管理、市场监管、税务、统计、民政、公安、住房保障和房屋管理、人力资源和社会保障、规划和自然资源、社会保险管理等部门，按照各自职责做好信息共享工作。
按分工核对各方职责与具体任务
-/
def check_d5befb561a8b_9 : Rule :=
  ⟨"政务服务和数字化管理、市场监管、税务、统计、民政、公安、住房保障和房屋管理、人力资源和社会保障、规划和自然资源、社会保险管理等部门", "，按照各自职责", "做好信息共享工作", .separate⟩
theorem rule_d5befb561a8b_9 (e : Record) :
    confirmed check_d5befb561a8b_9 e = true ↔ e.sameCase = true ∧
      e.scope check_d5befb561a8b_9.bodies check_d5befb561a8b_9.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d5befb561a8b_9 e a = true :=
  confirmed_iff check_d5befb561a8b_9 e
example : tests check_d5befb561a8b_9 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
