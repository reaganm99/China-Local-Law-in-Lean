import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第五条（节选）　发展改革、工业和信息化、公安、民政、财政、自然资源和规划、生态环境、交通运输、水利、应急管理、市场监督管理、城市管理、行政审批和政务信息管理、气象、供电等有关部门、单位，按照各自职责做好集中供热相关工作。
按分工核对各方职责与具体任务
-/
def check_c1de39ad20a4_5 : Rule :=
  ⟨"发展改革、工业和信息化、公安、民政、财政、自然资源和规划、生态环境、交通运输、水利、应急管理、市场监督管理、城市管理、行政审批和政务信息管理、气象、供电等有关部门、单位", "，按照各自职责", "做好集中供热相关工作", .separate⟩
theorem rule_c1de39ad20a4_5 (e : Record) :
    confirmed check_c1de39ad20a4_5 e = true ↔ e.sameCase = true ∧
      e.scope check_c1de39ad20a4_5.bodies check_c1de39ad20a4_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c1de39ad20a4_5 e a = true :=
  confirmed_iff check_c1de39ad20a4_5 e
example : tests check_c1de39ad20a4_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
