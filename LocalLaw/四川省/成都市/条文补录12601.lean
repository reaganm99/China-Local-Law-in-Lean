import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第六条（节选）　市和区（市）县规划和自然资源、生态环境、住建、城市管理、农业农村、文广旅、民族宗教等有关部门在职责范围内做好古树名木保护和管理工作。
按分工核对各方职责与具体任务
-/
def check_986f4c53a5f9_6 : Rule :=
  ⟨"市和区（市）县规划和自然资源、生态环境、住建、城市管理、农业农村、文广旅、民族宗教等有关部门", "在职责范围内", "做好古树名木保护和管理工作", .separate⟩
theorem rule_986f4c53a5f9_6 (e : Record) :
    confirmed check_986f4c53a5f9_6 e = true ↔ e.sameCase = true ∧
      e.scope check_986f4c53a5f9_6.bodies check_986f4c53a5f9_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_986f4c53a5f9_6 e a = true :=
  confirmed_iff check_986f4c53a5f9_6 e
example : tests check_986f4c53a5f9_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
