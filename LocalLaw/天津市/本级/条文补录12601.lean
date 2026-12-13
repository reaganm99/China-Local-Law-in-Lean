import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第五条（节选）　发展改革、工业和信息化、公安、住房城乡建设、城市管理、交通运输、水务、农业农村、商务、市场监管等有关部门，在各自职责范围内做好机动车和非道路移动机械排放污染防治监督管理工作。
按分工核对各方职责与具体任务
-/
def check_2f951d25b636_5 : Rule :=
  ⟨"发展改革、工业和信息化、公安、住房城乡建设、城市管理、交通运输、水务、农业农村、商务、市场监管等有关部门", "，在各自职责范围内", "做好机动车和非道路移动机械排放污染防治监督管理工作", .separate⟩
theorem rule_2f951d25b636_5 (e : Record) :
    confirmed check_2f951d25b636_5 e = true ↔ e.sameCase = true ∧
      e.scope check_2f951d25b636_5.bodies check_2f951d25b636_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_2f951d25b636_5 e a = true :=
  confirmed_iff check_2f951d25b636_5 e
example : tests check_2f951d25b636_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第六条（节选）　发展改革、规划和自然资源、城市管理、公安、民政、市场监管等相关部门，按照各自职责负责物业管理区域内相关的行政管理和服务工作。
按分工核对各方职责与具体任务
-/
def check_d020bc3e5b24_6 : Rule :=
  ⟨"发展改革、规划和自然资源、城市管理、公安、民政、市场监管等相关部门", "，按照各自职责", "负责物业管理区域内相关的行政管理和服务工作", .separate⟩
theorem rule_d020bc3e5b24_6 (e : Record) :
    confirmed check_d020bc3e5b24_6 e = true ↔ e.sameCase = true ∧
      e.scope check_d020bc3e5b24_6.bodies check_d020bc3e5b24_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d020bc3e5b24_6 e a = true :=
  confirmed_iff check_d020bc3e5b24_6 e
example : tests check_d020bc3e5b24_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第五条（节选）　发展改革、公安、规划资源、文化和旅游、应急管理、市场监管等部门，按照各自职责做好道路运输管理相关工作。
按分工核对各方职责与具体任务
-/
def check_b31ded5f9ff3_5 : Rule :=
  ⟨"发展改革、公安、规划资源、文化和旅游、应急管理、市场监管等部门", "，按照各自职责", "做好道路运输管理相关工作", .separate⟩
theorem rule_b31ded5f9ff3_5 (e : Record) :
    confirmed check_b31ded5f9ff3_5 e = true ↔ e.sameCase = true ∧
      e.scope check_b31ded5f9ff3_5.bodies check_b31ded5f9ff3_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b31ded5f9ff3_5 e a = true :=
  confirmed_iff check_b31ded5f9ff3_5 e
example : tests check_b31ded5f9ff3_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
