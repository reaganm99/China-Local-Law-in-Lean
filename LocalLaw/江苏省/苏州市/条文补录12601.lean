import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第五条（节选）　市、区发展和改革、教育、工业和信息化、宗教事务、财政、自然资源和规划、生态环境、住房和城乡建设、园林和绿化管理、城市管理、交通运输、水务、农业农村、商务、文化广电和旅游（文物）、体育等部门，在各自职责范围内，做好大运河文化保护传承利用有关工作。
按分工核对各方职责与具体任务
-/
def check_f080900bd144_5 : Rule :=
  ⟨"市、区发展和改革、教育、工业和信息化、宗教事务、财政、自然资源和规划、生态环境、住房和城乡建设、园林和绿化管理、城市管理、交通运输、水务、农业农村、商务、文化广电和旅游（文物）、体育等部门", "，在各自职责范围内，", "做好大运河文化保护传承利用有关工作", .separate⟩
theorem rule_f080900bd144_5 (e : Record) :
    confirmed check_f080900bd144_5 e = true ↔ e.sameCase = true ∧
      e.scope check_f080900bd144_5.bodies check_f080900bd144_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f080900bd144_5 e a = true :=
  confirmed_iff check_f080900bd144_5 e
example : tests check_f080900bd144_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第五条（节选）　发展和改革、科学技术、工业和信息化、公安、民政、司法行政、财政、人力资源和社会保障、自然资源和规划、园林和绿化管理、交通运输、农业农村、文化广电和旅游、卫生健康、应急管理、市场监督管理、体育等部门，应当按照各自职责做好终身学习促进工作。
按分工核对各方职责与具体任务
-/
def check_20e22f94e454_5 : Rule :=
  ⟨"发展和改革、科学技术、工业和信息化、公安、民政、司法行政、财政、人力资源和社会保障、自然资源和规划、园林和绿化管理、交通运输、农业农村、文化广电和旅游、卫生健康、应急管理、市场监督管理、体育等部门", "，应当按照各自职责", "做好终身学习促进工作", .separate⟩
theorem rule_20e22f94e454_5 (e : Record) :
    confirmed check_20e22f94e454_5 e = true ↔ e.sameCase = true ∧
      e.scope check_20e22f94e454_5.bodies check_20e22f94e454_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_20e22f94e454_5 e a = true :=
  confirmed_iff check_20e22f94e454_5 e
example : tests check_20e22f94e454_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
