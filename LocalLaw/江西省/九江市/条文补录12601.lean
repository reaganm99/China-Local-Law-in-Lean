import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第五条（节选）　市、县（市、区）人民政府自然资源、生态环境、城市管理、应急管理、市场监督管理、国有资产管理、民族宗教、交通运输、财政、公安、旅游、教育、史志等部门，应当按照各自职责做好历史建筑保护的相关工作。
按分工核对各方职责与具体任务
-/
def check_7f35c026810a_5 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源、生态环境、城市管理、应急管理、市场监督管理、国有资产管理、民族宗教、交通运输、财政、公安、旅游、教育、史志等部门", "，应当按照各自职责", "做好历史建筑保护的相关工作", .separate⟩
theorem rule_7f35c026810a_5 (e : Record) :
    confirmed check_7f35c026810a_5 e = true ↔ e.sameCase = true ∧
      e.scope check_7f35c026810a_5.bodies check_7f35c026810a_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_7f35c026810a_5 e a = true :=
  confirmed_iff check_7f35c026810a_5 e
example : tests check_7f35c026810a_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第四条（节选）　发展改革、科技、工业和信息化、公安、财政、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、城市管理、应急管理、市场监管等部门按照各自职责，做好固体废物污染环境防治相关工作。
按分工核对各方职责与具体任务
-/
def check_d6def982a399_4 : Rule :=
  ⟨"发展改革、科技、工业和信息化、公安、财政、自然资源、住房城乡建设、交通运输、农业农村、商务、卫生健康、城市管理、应急管理、市场监管等部门", "按照各自职责，", "做好固体废物污染环境防治相关工作", .separate⟩
theorem rule_d6def982a399_4 (e : Record) :
    confirmed check_d6def982a399_4 e = true ↔ e.sameCase = true ∧
      e.scope check_d6def982a399_4.bodies check_d6def982a399_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d6def982a399_4 e a = true :=
  confirmed_iff check_d6def982a399_4 e
example : tests check_d6def982a399_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
