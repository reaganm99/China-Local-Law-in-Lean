import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第六条（节选）　市场监管、文化广电旅游、发展改革、教育体育、科技、工业和信息化、公安、财政、人力资源社会保障、自然资源和规划、生态环境、水利、商务、林业、气象等部门按照各自职责，做好信阳毛尖茶的保护和管理工作。
按分工核对各方职责与具体任务
-/
def check_c7aa218003b2_6 : Rule :=
  ⟨"市场监管、文化广电旅游、发展改革、教育体育、科技、工业和信息化、公安、财政、人力资源社会保障、自然资源和规划、生态环境、水利、商务、林业、气象等部门", "按照各自职责，", "做好信阳毛尖茶的保护和管理工作", .separate⟩
theorem rule_c7aa218003b2_6 (e : Record) :
    confirmed check_c7aa218003b2_6 e = true ↔ e.sameCase = true ∧
      e.scope check_c7aa218003b2_6.bodies check_c7aa218003b2_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c7aa218003b2_6 e a = true :=
  confirmed_iff check_c7aa218003b2_6 e
example : tests check_c7aa218003b2_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第五条（节选）　发展改革、教育、公安、民政、财政、人力资源社会保障、自然资源和规划、生态环境、住房城乡建设、交通运输、水利、商务、文化广电旅游、卫生健康、市场监管、林业茶业等部门及电力、电信等单位按照各自职责，做好城乡人居环境综合治理相关工作。
按分工核对各方职责与具体任务
-/
def check_37343e54f7f2_5 : Rule :=
  ⟨"发展改革、教育、公安、民政、财政、人力资源社会保障、自然资源和规划、生态环境、住房城乡建设、交通运输、水利、商务、文化广电旅游、卫生健康、市场监管、林业茶业等部门及电力、电信等单位", "按照各自职责，", "做好城乡人居环境综合治理相关工作", .separate⟩
theorem rule_37343e54f7f2_5 (e : Record) :
    confirmed check_37343e54f7f2_5 e = true ↔ e.sameCase = true ∧
      e.scope check_37343e54f7f2_5.bodies check_37343e54f7f2_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_37343e54f7f2_5 e a = true :=
  confirmed_iff check_37343e54f7f2_5 e
example : tests check_37343e54f7f2_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
