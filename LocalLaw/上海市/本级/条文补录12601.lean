import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第六条（节选）　工商、公安、财政、税务、技术监督以及其他有关行政管理部门和负有行政管理职能的组织，根据各自职责，协同同级价格主管部门做好价格监督管理工作。
按分工核对职责与协同记录
-/
def check_af5ba4684db7_6 : Rule :=
  ⟨"工商、公安、财政、税务、技术监督以及其他有关行政管理部门和负有行政管理职能的组织", "，根据各自职责，", "协同同级价格主管部门做好价格监督管理工作", .coordinated⟩
theorem rule_af5ba4684db7_6 (e : Record) :
    confirmed check_af5ba4684db7_6 e = true ↔ e.sameCase = true ∧
      e.scope check_af5ba4684db7_6.bodies check_af5ba4684db7_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_af5ba4684db7_6 e a = true :=
  confirmed_iff check_af5ba4684db7_6 e
example : tests check_af5ba4684db7_6 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
