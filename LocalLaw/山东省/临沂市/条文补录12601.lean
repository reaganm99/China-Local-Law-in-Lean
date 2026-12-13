import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第六条（节选）　市、县（区）人民政府发展改革、教育、科学技术、公安、民政、司法、财政、自然资源和规划、生态环境、住房城乡建设、交通运输、农业农村、文化和旅游、卫生健康、体育等部门，按照各自职责做好文明乡村有关工作。
按分工核对各方职责与具体任务
-/
def check_5697bfb4a235_6 : Rule :=
  ⟨"市、县（区）人民政府发展改革、教育、科学技术、公安、民政、司法、财政、自然资源和规划、生态环境、住房城乡建设、交通运输、农业农村、文化和旅游、卫生健康、体育等部门", "，按照各自职责", "做好文明乡村有关工作", .separate⟩
theorem rule_5697bfb4a235_6 (e : Record) :
    confirmed check_5697bfb4a235_6 e = true ↔ e.sameCase = true ∧
      e.scope check_5697bfb4a235_6.bodies check_5697bfb4a235_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_5697bfb4a235_6 e a = true :=
  confirmed_iff check_5697bfb4a235_6 e
example : tests check_5697bfb4a235_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第七条（节选）　发展改革、公安、财政、人力资源社会保障、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水利、农业农村、文化和旅游、应急管理、市场监督管理、体育等部门按照各自职责，共同做好蒙山风景名胜区的保护、管理和蒙山保护相关工作。
按分工核对职责与协同记录
-/
def check_211ac0401dbe_7 : Rule :=
  ⟨"发展改革、公安、财政、人力资源社会保障、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水利、农业农村、文化和旅游、应急管理、市场监督管理、体育等部门", "按照各自职责，", "共同做好蒙山风景名胜区的保护、管理和蒙山保护相关工作", .coordinated⟩
theorem rule_211ac0401dbe_7 (e : Record) :
    confirmed check_211ac0401dbe_7 e = true ↔ e.sameCase = true ∧
      e.scope check_211ac0401dbe_7.bodies check_211ac0401dbe_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_211ac0401dbe_7 e a = true :=
  confirmed_iff check_211ac0401dbe_7 e
example : tests check_211ac0401dbe_7 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
