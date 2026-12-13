import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第五条（节选）　发展和改革、工业和信息化、国有资产管理、财政、住房和城乡建设、自然资源和规划、交通运输、农业农村、水利、林业、生态环境、商务、城市管理、市场监督管理等部门，在各自职责范围内做好公共资源交易监督管理有关工作。
按分工核对各方职责与具体任务
-/
def check_ce3e65f7da7d_5 : Rule :=
  ⟨"发展和改革、工业和信息化、国有资产管理、财政、住房和城乡建设、自然资源和规划、交通运输、农业农村、水利、林业、生态环境、商务、城市管理、市场监督管理等部门", "，在各自职责范围内", "做好公共资源交易监督管理有关工作", .separate⟩
theorem rule_ce3e65f7da7d_5 (e : Record) :
    confirmed check_ce3e65f7da7d_5 e = true ↔ e.sameCase = true ∧
      e.scope check_ce3e65f7da7d_5.bodies check_ce3e65f7da7d_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_ce3e65f7da7d_5 e a = true :=
  confirmed_iff check_ce3e65f7da7d_5 e
example : tests check_ce3e65f7da7d_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
