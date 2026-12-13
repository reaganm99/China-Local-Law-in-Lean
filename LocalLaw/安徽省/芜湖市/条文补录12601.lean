import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第五条（节选）　发展和改革、教育、科技、经济和信息化、财政、生态环境、交通运输、水务、文化和旅游、应急管理、自然资源和规划、城市管理、土地储备、气象等有关部门和单位，按照各自职责负责海绵城市建设管理相关工作。
按分工核对各方职责与具体任务
-/
def check_20a3838f59d5_5 : Rule :=
  ⟨"发展和改革、教育、科技、经济和信息化、财政、生态环境、交通运输、水务、文化和旅游、应急管理、自然资源和规划、城市管理、土地储备、气象等有关部门和单位", "，按照各自职责", "负责海绵城市建设管理相关工作", .separate⟩
theorem rule_20a3838f59d5_5 (e : Record) :
    confirmed check_20a3838f59d5_5 e = true ↔ e.sameCase = true ∧
      e.scope check_20a3838f59d5_5.bodies check_20a3838f59d5_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_20a3838f59d5_5 e a = true :=
  confirmed_iff check_20a3838f59d5_5 e
example : tests check_20a3838f59d5_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
