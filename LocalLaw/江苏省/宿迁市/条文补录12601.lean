import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第五条（节选）　自然资源和规划、水利、生态环境、发展改革、工业和信息化、住房和城乡建设、交通运输、农业农村、财政、公安、城市管理等部门，按照各自职责分工，共同做好大运河文化遗产保护、传承和利用工作。
按分工核对职责与协同记录
-/
def check_d5a0f0e57234_5 : Rule :=
  ⟨"自然资源和规划、水利、生态环境、发展改革、工业和信息化、住房和城乡建设、交通运输、农业农村、财政、公安、城市管理等部门", "，按照各自职责分工，", "共同做好大运河文化遗产保护、传承和利用工作", .coordinated⟩
theorem rule_d5a0f0e57234_5 (e : Record) :
    confirmed check_d5a0f0e57234_5 e = true ↔ e.sameCase = true ∧
      e.scope check_d5a0f0e57234_5.bodies check_d5a0f0e57234_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d5a0f0e57234_5 e a = true :=
  confirmed_iff check_d5a0f0e57234_5 e
example : tests check_d5a0f0e57234_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
