import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第四条（节选）　发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、海洋发展、数据、海事等部门按照职责分工，做好水利工程管理的相关工作。
按分工核对各方职责与具体任务
-/
def check_39f3af7ad3ce_4 : Rule :=
  ⟨"发展和改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、海洋发展、数据、海事等部门", "按照职责分工，", "做好水利工程管理的相关工作", .separate⟩
theorem rule_39f3af7ad3ce_4 (e : Record) :
    confirmed check_39f3af7ad3ce_4 e = true ↔ e.sameCase = true ∧
      e.scope check_39f3af7ad3ce_4.bodies check_39f3af7ad3ce_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_39f3af7ad3ce_4 e a = true :=
  confirmed_iff check_39f3af7ad3ce_4 e
example : tests check_39f3af7ad3ce_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第五条（节选）　宗教、公安、财政、自然资源和规划、农业农村、生态环境、住房建设、市政园林、城市管理、水利、文化旅游、卫生健康、应急管理、价格、市场监督管理等有关行政管理部门按照各自职责，依法做好森林公园的监督管理工作。
按分工核对各方职责与具体任务
-/
def check_8ff9306daebf_5 : Rule :=
  ⟨"宗教、公安、财政、自然资源和规划、农业农村、生态环境、住房建设、市政园林、城市管理、水利、文化旅游、卫生健康、应急管理、价格、市场监督管理等有关行政管理部门", "按照各自职责，", "依法做好森林公园的监督管理工作", .separate⟩
theorem rule_8ff9306daebf_5 (e : Record) :
    confirmed check_8ff9306daebf_5 e = true ↔ e.sameCase = true ∧
      e.scope check_8ff9306daebf_5.bodies check_8ff9306daebf_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_8ff9306daebf_5 e a = true :=
  confirmed_iff check_8ff9306daebf_5 e
example : tests check_8ff9306daebf_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
