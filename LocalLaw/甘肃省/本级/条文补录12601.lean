import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第五条（节选）　县级以上人民政府发展改革、财政、人社、住建、自然资源、公安、市场监管、文旅、卫生健康等有关部门和机构，依照各自职责做好义务教育的相关工作。
按分工核对各方职责与具体任务
-/
def check_94d3dd12bdde_5 : Rule :=
  ⟨"县级以上人民政府发展改革、财政、人社、住建、自然资源、公安、市场监管、文旅、卫生健康等有关部门和机构", "，依照各自职责", "做好义务教育的相关工作", .separate⟩
theorem rule_94d3dd12bdde_5 (e : Record) :
    confirmed check_94d3dd12bdde_5 e = true ↔ e.sameCase = true ∧
      e.scope check_94d3dd12bdde_5.bodies check_94d3dd12bdde_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_94d3dd12bdde_5 e a = true :=
  confirmed_iff check_94d3dd12bdde_5 e
example : tests check_94d3dd12bdde_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第六条（节选）　县级以上人民政府发展和改革、工业和信息化、公安、财政、自然资源、生态环境、住房和城乡建设、农业农村、林业和草原、水利、市场监督管理、应急管理等部门在各自职责范围内做好公路相关工作。
按分工核对各方职责与具体任务
-/
def check_85b302223cfa_6 : Rule :=
  ⟨"县级以上人民政府发展和改革、工业和信息化、公安、财政、自然资源、生态环境、住房和城乡建设、农业农村、林业和草原、水利、市场监督管理、应急管理等部门", "在各自职责范围内", "做好公路相关工作", .separate⟩
theorem rule_85b302223cfa_6 (e : Record) :
    confirmed check_85b302223cfa_6 e = true ↔ e.sameCase = true ∧
      e.scope check_85b302223cfa_6.bodies check_85b302223cfa_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_85b302223cfa_6 e a = true :=
  confirmed_iff check_85b302223cfa_6 e
example : tests check_85b302223cfa_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第五条（节选）　县级以上人民政府住建、自然资源、生态环境、水行政、林草、农业农村、交通运输、公安、应急、财政、市场监管等部门，按照各自职责做好电网建设与保护相关工作。
按分工核对各方职责与具体任务
-/
def check_24a561237054_5 : Rule :=
  ⟨"县级以上人民政府住建、自然资源、生态环境、水行政、林草、农业农村、交通运输、公安、应急、财政、市场监管等部门", "，按照各自职责", "做好电网建设与保护相关工作", .separate⟩
theorem rule_24a561237054_5 (e : Record) :
    confirmed check_24a561237054_5 e = true ↔ e.sameCase = true ∧
      e.scope check_24a561237054_5.bodies check_24a561237054_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_24a561237054_5 e a = true :=
  confirmed_iff check_24a561237054_5 e
example : tests check_24a561237054_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第四条（节选）　长城所在地县级以上人民政府发展改革、公安、财政、自然资源、住建、交通运输、水利、农业农村、文旅等部门在各自职责范围内，负责有关长城保护工作。
按分工核对各方职责与具体任务
-/
def check_3652e865cf0c_4 : Rule :=
  ⟨"长城所在地县级以上人民政府发展改革、公安、财政、自然资源、住建、交通运输、水利、农业农村、文旅等部门", "在各自职责范围内，", "负责有关长城保护工作", .separate⟩
theorem rule_3652e865cf0c_4 (e : Record) :
    confirmed check_3652e865cf0c_4 e = true ↔ e.sameCase = true ∧
      e.scope check_3652e865cf0c_4.bodies check_3652e865cf0c_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_3652e865cf0c_4 e a = true :=
  confirmed_iff check_3652e865cf0c_4 e
example : tests check_3652e865cf0c_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第五条（节选）　黄河流域县级以上人民政府发展改革、工业和信息化、生态环境、自然资源、水行政、财政、农业农村、住房和城乡建设、交通运输、应急管理、文化和旅游、科技、人力资源和社会保障、林业和草原、市场监督管理等有关主管部门和机构，按照职责分工负责黄河流域生态保护和高质量发展相关工作。
按分工核对各方职责与具体任务
-/
def check_480693c61ae8_5 : Rule :=
  ⟨"黄河流域县级以上人民政府发展改革、工业和信息化、生态环境、自然资源、水行政、财政、农业农村、住房和城乡建设、交通运输、应急管理、文化和旅游、科技、人力资源和社会保障、林业和草原、市场监督管理等有关主管部门和机构", "，按照职责分工", "负责黄河流域生态保护和高质量发展相关工作", .separate⟩
theorem rule_480693c61ae8_5 (e : Record) :
    confirmed check_480693c61ae8_5 e = true ↔ e.sameCase = true ∧
      e.scope check_480693c61ae8_5.bodies check_480693c61ae8_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_480693c61ae8_5 e a = true :=
  confirmed_iff check_480693c61ae8_5 e
example : tests check_480693c61ae8_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
