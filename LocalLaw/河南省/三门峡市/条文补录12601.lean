import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第七条（节选）　市、县（市）、区人民政府发展改革、公安、财政、自然资源和规划、生态环境、住房城乡建设、交通运输、水利、农业农村、林业、文化广电旅游等有关部门在各自职责范围内做好仰韶文化遗址保护工作。
按分工核对各方职责与具体任务
-/
def check_249386732b22_7 : Rule :=
  ⟨"市、县（市）、区人民政府发展改革、公安、财政、自然资源和规划、生态环境、住房城乡建设、交通运输、水利、农业农村、林业、文化广电旅游等有关部门", "在各自职责范围内", "做好仰韶文化遗址保护工作", .separate⟩
theorem rule_249386732b22_7 (e : Record) :
    confirmed check_249386732b22_7 e = true ↔ e.sameCase = true ∧
      e.scope check_249386732b22_7.bodies check_249386732b22_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_249386732b22_7 e a = true :=
  confirmed_iff check_249386732b22_7 e
example : tests check_249386732b22_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第六条（节选）　市、县（市、区）人民政府发展改革、工业和信息化、民族宗教、公安、民政、财政、生态环境、住房城乡建设、城市管理、交通运输、水利、农业农村、林业、文化广电和旅游、应急管理、大数据管理等有关部门按照各自职责，做好本行政区域内的山体保护相关工作。
按分工核对各方职责与具体任务
-/
def check_1f33dbecf7bf_6 : Rule :=
  ⟨"市、县（市、区）人民政府发展改革、工业和信息化、民族宗教、公安、民政、财政、生态环境、住房城乡建设、城市管理、交通运输、水利、农业农村、林业、文化广电和旅游、应急管理、大数据管理等有关部门", "按照各自职责，", "做好本行政区域内的山体保护相关工作", .separate⟩
theorem rule_1f33dbecf7bf_6 (e : Record) :
    confirmed check_1f33dbecf7bf_6 e = true ↔ e.sameCase = true ∧
      e.scope check_1f33dbecf7bf_6.bodies check_1f33dbecf7bf_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1f33dbecf7bf_6 e a = true :=
  confirmed_iff check_1f33dbecf7bf_6 e
example : tests check_1f33dbecf7bf_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
