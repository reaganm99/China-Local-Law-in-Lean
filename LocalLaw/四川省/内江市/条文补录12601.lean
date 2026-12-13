import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第五条（节选）　市、县（市、区）人民政府发展改革、科技、民族宗教、公安、财政、文化和旅游、人力资源社会保障、自然资源和规划、生态环境、住房城乡建设、交通运输、水行政、农业农村、林业、市场监管、应急管理、消防救援等部门在各自职责范围内，负责石窟石刻保护相关工作。
按分工核对各方职责与具体任务
-/
def check_6023f0a55c06_5 : Rule :=
  ⟨"市、县（市、区）人民政府发展改革、科技、民族宗教、公安、财政、文化和旅游、人力资源社会保障、自然资源和规划、生态环境、住房城乡建设、交通运输、水行政、农业农村、林业、市场监管、应急管理、消防救援等部门", "在各自职责范围内，", "负责石窟石刻保护相关工作", .separate⟩
theorem rule_6023f0a55c06_5 (e : Record) :
    confirmed check_6023f0a55c06_5 e = true ↔ e.sameCase = true ∧
      e.scope check_6023f0a55c06_5.bodies check_6023f0a55c06_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_6023f0a55c06_5 e a = true :=
  confirmed_iff check_6023f0a55c06_5 e
example : tests check_6023f0a55c06_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
