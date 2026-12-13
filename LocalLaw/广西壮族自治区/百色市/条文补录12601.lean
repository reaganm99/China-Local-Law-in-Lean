import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第五条（节选）　市、县（市、区）人民政府发展改革、工业和信息化、自然资源、生态环境、科学技术、文化广电体育和旅游、林业、水利、民政、交通运输、公安、财政、大数据发展等有关部门和供销合作社、海关、气象、邮政等有关单位按照各自职责，依法做好芒果产业发展相关工作。
按分工核对各方职责与具体任务
-/
def check_ce0ed6dd129c_5 : Rule :=
  ⟨"市、县（市、区）人民政府发展改革、工业和信息化、自然资源、生态环境、科学技术、文化广电体育和旅游、林业、水利、民政、交通运输、公安、财政、大数据发展等有关部门和供销合作社、海关、气象、邮政等有关单位", "按照各自职责，", "依法做好芒果产业发展相关工作", .separate⟩
theorem rule_ce0ed6dd129c_5 (e : Record) :
    confirmed check_ce0ed6dd129c_5 e = true ↔ e.sameCase = true ∧
      e.scope check_ce0ed6dd129c_5.bodies check_ce0ed6dd129c_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_ce0ed6dd129c_5 e a = true :=
  confirmed_iff check_ce0ed6dd129c_5 e
example : tests check_ce0ed6dd129c_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
