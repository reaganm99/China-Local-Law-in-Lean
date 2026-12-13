import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第九条（节选）　税务、海关、邮政、交通等部门应按照各自职责，配合文化市场管理部门做好文化市场管理工作。
按分工核对职责与配合记录
-/
def check_1ec5836c191b_9 : Rule :=
  ⟨"税务、海关、邮政、交通等部门", "应按照各自职责，", "配合文化市场管理部门做好文化市场管理工作", .support⟩
theorem rule_1ec5836c191b_9 (e : Record) :
    confirmed check_1ec5836c191b_9 e = true ↔ e.sameCase = true ∧
      e.scope check_1ec5836c191b_9.bodies check_1ec5836c191b_9.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1ec5836c191b_9 e a = true :=
  confirmed_iff check_1ec5836c191b_9 e
example : tests check_1ec5836c191b_9 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

end LocalLaw.Supplement
