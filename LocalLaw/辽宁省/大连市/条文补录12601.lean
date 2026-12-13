import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第五条（节选）　市及区（市）县人民政府发展改革、教育、工业和信息化、民族和宗教、公安、民政、财政、住房和城乡建设、水务、应急管理、人防、城市管理等工作的主管部门按照各自职责，共同做好历史文化名城保护和监督管理的相关工作。
按分工核对职责与协同记录
-/
def check_2028b2c6187d_5 : Rule :=
  ⟨"市及区（市）县人民政府发展改革、教育、工业和信息化、民族和宗教、公安、民政、财政、住房和城乡建设、水务、应急管理、人防、城市管理等工作的主管部门", "按照各自职责，", "共同做好历史文化名城保护和监督管理的相关工作", .coordinated⟩
theorem rule_2028b2c6187d_5 (e : Record) :
    confirmed check_2028b2c6187d_5 e = true ↔ e.sameCase = true ∧
      e.scope check_2028b2c6187d_5.bodies check_2028b2c6187d_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_2028b2c6187d_5 e a = true :=
  confirmed_iff check_2028b2c6187d_5 e
example : tests check_2028b2c6187d_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第八条（节选）　工会、共青团、妇联、残联、科协、工商联、法学会、红十字会等群团组织，按照各自职责协同做好基层社会治理工作。
按分工核对职责与协同记录
-/
def check_39094a5725f9_8 : Rule :=
  ⟨"工会、共青团、妇联、残联、科协、工商联、法学会、红十字会等群团组织", "，按照各自职责", "协同做好基层社会治理工作", .coordinated⟩
theorem rule_39094a5725f9_8 (e : Record) :
    confirmed check_39094a5725f9_8 e = true ↔ e.sameCase = true ∧
      e.scope check_39094a5725f9_8.bodies check_39094a5725f9_8.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_39094a5725f9_8 e a = true :=
  confirmed_iff check_39094a5725f9_8 e
example : tests check_39094a5725f9_8 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第七条（节选）　市及区（市）县人民政府发展改革、教育、工业和信息化、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、商务、文化旅游、市场监督管理、机关事务管理等部门按照各自职责，做好生活垃圾分类管理相关工作。
按分工核对各方职责与具体任务
-/
def check_4f9a76a581cd_7 : Rule :=
  ⟨"市及区（市）县人民政府发展改革、教育、工业和信息化、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、商务、文化旅游、市场监督管理、机关事务管理等部门", "按照各自职责，", "做好生活垃圾分类管理相关工作", .separate⟩
theorem rule_4f9a76a581cd_7 (e : Record) :
    confirmed check_4f9a76a581cd_7 e = true ↔ e.sameCase = true ∧
      e.scope check_4f9a76a581cd_7.bodies check_4f9a76a581cd_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_4f9a76a581cd_7 e a = true :=
  confirmed_iff check_4f9a76a581cd_7 e
example : tests check_4f9a76a581cd_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
