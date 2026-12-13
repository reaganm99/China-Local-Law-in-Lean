import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第五条（节选）　市级及遗址所在地的县发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化和旅游、行政审批、林业、应急管理等有关部门，按照各自职责做好周原遗址保护工作。
按分工核对各方职责与具体任务
-/
def check_9abb529e6cd5_5 : Rule :=
  ⟨"市级及遗址所在地的县发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化和旅游、行政审批、林业、应急管理等有关部门", "，按照各自职责", "做好周原遗址保护工作", .separate⟩
theorem rule_9abb529e6cd5_5 (e : Record) :
    confirmed check_9abb529e6cd5_5 e = true ↔ e.sameCase = true ∧
      e.scope check_9abb529e6cd5_5.bodies check_9abb529e6cd5_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_9abb529e6cd5_5 e a = true :=
  confirmed_iff check_9abb529e6cd5_5 e
example : tests check_9abb529e6cd5_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第五条（节选）　市、县（区）自然资源和规划、住房和城乡建设、市场监管、公安、行政审批、生态环境等行政主管部门，按照各自职责做好市容环卫管理工作。
按分工核对各方职责与具体任务
-/
def check_17caea9dfeb5_5 : Rule :=
  ⟨"市、县（区）自然资源和规划、住房和城乡建设、市场监管、公安、行政审批、生态环境等行政主管部门", "，按照各自职责", "做好市容环卫管理工作", .separate⟩
theorem rule_17caea9dfeb5_5 (e : Record) :
    confirmed check_17caea9dfeb5_5 e = true ↔ e.sameCase = true ∧
      e.scope check_17caea9dfeb5_5.bodies check_17caea9dfeb5_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_17caea9dfeb5_5 e a = true :=
  confirmed_iff check_17caea9dfeb5_5 e
example : tests check_17caea9dfeb5_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
