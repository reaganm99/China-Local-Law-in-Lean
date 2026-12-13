import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第五条（节选）　发展和改革、公安、财政、自然资源、生态环境、交通运输、水行政、林业、文化和旅游、城市管理等部门，按照各自职责共同做好城市园林绿化相关工作。
按分工核对职责与协同记录
-/
def check_11ff289ebeb2_5 : Rule :=
  ⟨"发展和改革、公安、财政、自然资源、生态环境、交通运输、水行政、林业、文化和旅游、城市管理等部门", "，按照各自职责", "共同做好城市园林绿化相关工作", .coordinated⟩
theorem rule_11ff289ebeb2_5 (e : Record) :
    confirmed check_11ff289ebeb2_5 e = true ↔ e.sameCase = true ∧
      e.scope check_11ff289ebeb2_5.bodies check_11ff289ebeb2_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_11ff289ebeb2_5 e a = true :=
  confirmed_iff check_11ff289ebeb2_5 e
example : tests check_11ff289ebeb2_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
