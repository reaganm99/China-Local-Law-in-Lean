import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第六条（节选）　规划、建设、城市管理、环境保护、交通运输、经济和信息化、标准化、商务、金融、会展、文化旅游、体育、卫生、教育、民政、公安、外侨、宣传、海关等部门，根据各自职责共同做好城市国际化促进的相关工作。
按分工核对职责与协同记录
-/
def check_b7fbb9fe4361_6 : Rule :=
  ⟨"规划、建设、城市管理、环境保护、交通运输、经济和信息化、标准化、商务、金融、会展、文化旅游、体育、卫生、教育、民政、公安、外侨、宣传、海关等部门", "，根据各自职责", "共同做好城市国际化促进的相关工作", .coordinated⟩
theorem rule_b7fbb9fe4361_6 (e : Record) :
    confirmed check_b7fbb9fe4361_6 e = true ↔ e.sameCase = true ∧
      e.scope check_b7fbb9fe4361_6.bodies check_b7fbb9fe4361_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b7fbb9fe4361_6 e a = true :=
  confirmed_iff check_b7fbb9fe4361_6 e
example : tests check_b7fbb9fe4361_6 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
