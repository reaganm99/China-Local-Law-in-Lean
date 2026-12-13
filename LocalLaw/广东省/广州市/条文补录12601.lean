import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第四条（节选）　住房城乡建设、农业农村、林业园林、税务、公安、市场监督管理、民政、教育、司法行政、城市管理综合执法、财政、国有资产监督管理、政务服务数据管理等部门依照各自职责，配合做好不动产登记工作。
按分工核对职责与配合记录
-/
def check_7def60b050f4_4 : Rule :=
  ⟨"住房城乡建设、农业农村、林业园林、税务、公安、市场监督管理、民政、教育、司法行政、城市管理综合执法、财政、国有资产监督管理、政务服务数据管理等部门", "依照各自职责，", "配合做好不动产登记工作", .support⟩
theorem rule_7def60b050f4_4 (e : Record) :
    confirmed check_7def60b050f4_4 e = true ↔ e.sameCase = true ∧
      e.scope check_7def60b050f4_4.bodies check_7def60b050f4_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_7def60b050f4_4 e a = true :=
  confirmed_iff check_7def60b050f4_4 e
example : tests check_7def60b050f4_4 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第二条（节选）　市、区人民政府财政、民政、人力资源和社会保障、公安、司法行政、卫生、农业、教育、体育、市场监督管理、国土、房屋、统计等有关行政管理部门应当按照各自的职能，依法履行保障和维护妇女权益的职责。
按分工核对各方职责与具体任务
-/
def check_9b8b8c0ce158_2 : Rule :=
  ⟨"市、区人民政府财政、民政、人力资源和社会保障、公安、司法行政、卫生、农业、教育、体育、市场监督管理、国土、房屋、统计等有关行政管理部门", "应当按照各自的职能，", "依法履行保障和维护妇女权益的职责", .separate⟩
theorem rule_9b8b8c0ce158_2 (e : Record) :
    confirmed check_9b8b8c0ce158_2 e = true ↔ e.sameCase = true ∧
      e.scope check_9b8b8c0ce158_2.bodies check_9b8b8c0ce158_2.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_9b8b8c0ce158_2 e a = true :=
  confirmed_iff check_9b8b8c0ce158_2 e
example : tests check_9b8b8c0ce158_2 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第五条（节选）　市、区人民政府民政、财政、卫生、教育、劳动保障、文化、体育、市场监督管理、建设、规划、国土、房屋、市政、公安、交通、司法行政、人事等有关行政管理部门应当按照各自的职能，依法履行维护和保障残疾人权益的职责。
按分工核对各方职责与具体任务
-/
def check_44d37c6babfb_5 : Rule :=
  ⟨"市、区人民政府民政、财政、卫生、教育、劳动保障、文化、体育、市场监督管理、建设、规划、国土、房屋、市政、公安、交通、司法行政、人事等有关行政管理部门", "应当按照各自的职能，", "依法履行维护和保障残疾人权益的职责", .separate⟩
theorem rule_44d37c6babfb_5 (e : Record) :
    confirmed check_44d37c6babfb_5 e = true ↔ e.sameCase = true ∧
      e.scope check_44d37c6babfb_5.bodies check_44d37c6babfb_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_44d37c6babfb_5 e a = true :=
  confirmed_iff check_44d37c6babfb_5 e
example : tests check_44d37c6babfb_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
