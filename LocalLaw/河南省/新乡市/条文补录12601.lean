import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第六条（节选）　市、北部矿山所在地县级人民政府生态环境、公安、应急管理、交通运输、发展改革、财政、住房城乡建设、农业农村、文化旅游、水利、林业等部门按照各自职责，共同做好北部矿山生态保护与修复工作。
按分工核对职责与协同记录
-/
def check_01f1c77c94f8_6 : Rule :=
  ⟨"市、北部矿山所在地县级人民政府生态环境、公安、应急管理、交通运输、发展改革、财政、住房城乡建设、农业农村、文化旅游、水利、林业等部门", "按照各自职责，", "共同做好北部矿山生态保护与修复工作", .coordinated⟩
theorem rule_01f1c77c94f8_6 (e : Record) :
    confirmed check_01f1c77c94f8_6 e = true ↔ e.sameCase = true ∧
      e.scope check_01f1c77c94f8_6.bodies check_01f1c77c94f8_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_01f1c77c94f8_6 e a = true :=
  confirmed_iff check_01f1c77c94f8_6 e
example : tests check_01f1c77c94f8_6 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
