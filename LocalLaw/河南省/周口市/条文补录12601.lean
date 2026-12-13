import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第五条（节选）　发展改革、教育体育、公安、民政、财政、自然资源和规划、生态环境、住房和城乡建设、水利、文化和旅游、应急管理、市场监管、港航管理等部门，按照各自职责做好公园的服务管理等工作。
按分工核对各方职责与具体任务
-/
def check_e469d20e0ef2_5 : Rule :=
  ⟨"发展改革、教育体育、公安、民政、财政、自然资源和规划、生态环境、住房和城乡建设、水利、文化和旅游、应急管理、市场监管、港航管理等部门", "，按照各自职责", "做好公园的服务管理等工作", .separate⟩
theorem rule_e469d20e0ef2_5 (e : Record) :
    confirmed check_e469d20e0ef2_5 e = true ↔ e.sameCase = true ∧
      e.scope check_e469d20e0ef2_5.bodies check_e469d20e0ef2_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e469d20e0ef2_5 e a = true :=
  confirmed_iff check_e469d20e0ef2_5 e
example : tests check_e469d20e0ef2_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第五条（节选）　发展改革、公安、财政、自然资源和规划、生态环境、交通运输、水利、审计、市场监管、气象、林业、电力等部门和单位，在各自职责范围内，做好高标准农田建设和保护有关工作。
按分工核对各方职责与具体任务
-/
def check_04415d1bb956_5 : Rule :=
  ⟨"发展改革、公安、财政、自然资源和规划、生态环境、交通运输、水利、审计、市场监管、气象、林业、电力等部门和单位", "，在各自职责范围内，", "做好高标准农田建设和保护有关工作", .separate⟩
theorem rule_04415d1bb956_5 (e : Record) :
    confirmed check_04415d1bb956_5 e = true ↔ e.sameCase = true ∧
      e.scope check_04415d1bb956_5.bodies check_04415d1bb956_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_04415d1bb956_5 e a = true :=
  confirmed_iff check_04415d1bb956_5 e
example : tests check_04415d1bb956_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
