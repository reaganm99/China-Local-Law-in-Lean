import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第五条（节选）　市、县（区）人民政府发展改革、财政、公安、自然资源、林业草原、生态环境、住房城乡建设、交通运输、农业农村、市场监督管理、应急管理等部门按照各自职责，负责河道采砂管理有关工作。
按分工核对各方职责与具体任务
-/
def check_0bb8b763f17f_5 : Rule :=
  ⟨"市、县（区）人民政府发展改革、财政、公安、自然资源、林业草原、生态环境、住房城乡建设、交通运输、农业农村、市场监督管理、应急管理等部门", "按照各自职责，", "负责河道采砂管理有关工作", .separate⟩
theorem rule_0bb8b763f17f_5 (e : Record) :
    confirmed check_0bb8b763f17f_5 e = true ↔ e.sameCase = true ∧
      e.scope check_0bb8b763f17f_5.bodies check_0bb8b763f17f_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_0bb8b763f17f_5 e a = true :=
  confirmed_iff check_0bb8b763f17f_5 e
example : tests check_0bb8b763f17f_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第六条（节选）　发展改革、财政、经济信息化、交通运输、自然资源、住房城乡建设、水行政、农业农村、卫生健康、文化旅游、应急管理、林业草原、城市管理等有关部门，在各自职责范围内做好饮用水水源地保护有关工作。
按分工核对各方职责与具体任务
-/
def check_a12d7e6b2700_6 : Rule :=
  ⟨"发展改革、财政、经济信息化、交通运输、自然资源、住房城乡建设、水行政、农业农村、卫生健康、文化旅游、应急管理、林业草原、城市管理等有关部门", "，在各自职责范围内", "做好饮用水水源地保护有关工作", .separate⟩
theorem rule_a12d7e6b2700_6 (e : Record) :
    confirmed check_a12d7e6b2700_6 e = true ↔ e.sameCase = true ∧
      e.scope check_a12d7e6b2700_6.bodies check_a12d7e6b2700_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_a12d7e6b2700_6 e a = true :=
  confirmed_iff check_a12d7e6b2700_6 e
example : tests check_a12d7e6b2700_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
