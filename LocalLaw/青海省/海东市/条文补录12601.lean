import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第八条（节选）　工会、共青团、妇联、残联、科协、工商联、红十字会等人民团体，按照各自职责协同做好基层社会治理工作。
按分工核对职责与协同记录
-/
def check_f0e6ee2ddbb1_8 : Rule :=
  ⟨"工会、共青团、妇联、残联、科协、工商联、红十字会等人民团体", "，按照各自职责", "协同做好基层社会治理工作", .coordinated⟩
theorem rule_f0e6ee2ddbb1_8 (e : Record) :
    confirmed check_f0e6ee2ddbb1_8 e = true ↔ e.sameCase = true ∧
      e.scope check_f0e6ee2ddbb1_8.bodies check_f0e6ee2ddbb1_8.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f0e6ee2ddbb1_8 e a = true :=
  confirmed_iff check_f0e6ee2ddbb1_8 e
example : tests check_f0e6ee2ddbb1_8 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第九条（节选）　市、县（区）人民政府发展改革、教育、民族宗教、公安、民政、司法行政、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、农业农村、卫生健康、乡村振兴等部门，按照各自职责做好河湟文化保护相关工作。
按分工核对各方职责与具体任务
-/
def check_1d37096abfea_9 : Rule :=
  ⟨"市、县（区）人民政府发展改革、教育、民族宗教、公安、民政、司法行政、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、农业农村、卫生健康、乡村振兴等部门", "，按照各自职责", "做好河湟文化保护相关工作", .separate⟩
theorem rule_1d37096abfea_9 (e : Record) :
    confirmed check_1d37096abfea_9 e = true ↔ e.sameCase = true ∧
      e.scope check_1d37096abfea_9.bodies check_1d37096abfea_9.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1d37096abfea_9 e a = true :=
  confirmed_iff check_1d37096abfea_9 e
example : tests check_1d37096abfea_9 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
