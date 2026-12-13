import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第五条（节选）　市人民政府发展改革、财政、公安、规划、住建、国土资源、环境保护等有关部门，按照各自的职责，负责与煤矿文化遗产保护有关的其他工作。
按分工核对各方职责与具体任务
-/
def check_734a06b70d45_5 : Rule :=
  ⟨"市人民政府发展改革、财政、公安、规划、住建、国土资源、环境保护等有关部门", "，按照各自的职责，", "负责与煤矿文化遗产保护有关的其他工作", .separate⟩
theorem rule_734a06b70d45_5 (e : Record) :
    confirmed check_734a06b70d45_5 e = true ↔ e.sameCase = true ∧
      e.scope check_734a06b70d45_5.bodies check_734a06b70d45_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_734a06b70d45_5 e a = true :=
  confirmed_iff check_734a06b70d45_5 e
example : tests check_734a06b70d45_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
