import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第五条（节选）　市和区的计划、规划、财政、建设、交通、商业、民政、卫生、环境保护、物资、电力、电信、公用事业、气象等部门，在各自职责范围内负责有关的民防工作。
按分工核对各方职责与具体任务
-/
def check_aca421d320bd_5 : Rule :=
  ⟨"市和区的计划、规划、财政、建设、交通、商业、民政、卫生、环境保护、物资、电力、电信、公用事业、气象等部门", "，在各自职责范围内", "负责有关的民防工作", .separate⟩
theorem rule_aca421d320bd_5 (e : Record) :
    confirmed check_aca421d320bd_5 e = true ↔ e.sameCase = true ∧
      e.scope check_aca421d320bd_5.bodies check_aca421d320bd_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_aca421d320bd_5 e a = true :=
  confirmed_iff check_aca421d320bd_5 e
example : tests check_aca421d320bd_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
