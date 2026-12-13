import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第五条（节选）　发展改革、教育、财政、生态环境、交通运输、农业农村、水利、商务、文化旅游、卫生健康、应急管理、城市管理、自然资源和规划等有关部门和机构，按照各自职责负责海绵城市建设管理相关工作。
按分工核对各方职责与具体任务
-/
def check_b3a2da714978_5 : Rule :=
  ⟨"发展改革、教育、财政、生态环境、交通运输、农业农村、水利、商务、文化旅游、卫生健康、应急管理、城市管理、自然资源和规划等有关部门和机构", "，按照各自职责", "负责海绵城市建设管理相关工作", .separate⟩
theorem rule_b3a2da714978_5 (e : Record) :
    confirmed check_b3a2da714978_5 e = true ↔ e.sameCase = true ∧
      e.scope check_b3a2da714978_5.bodies check_b3a2da714978_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b3a2da714978_5 e a = true :=
  confirmed_iff check_b3a2da714978_5 e
example : tests check_b3a2da714978_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
