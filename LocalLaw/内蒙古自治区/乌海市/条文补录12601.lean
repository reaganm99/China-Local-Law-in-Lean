import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第五条（节选）　市、区人民政府科学和技术、工业和信息化、财政、人力资源和社会保障、自然资源、生态环境、水行政、农牧、商务、文化和旅游、卫生健康、城市管理综合执法、市场监督管理、能源、金融管理等有关部门和单位在各自职责范围内，做好可降解材料产业发展的相关工作。
按分工核对各方职责与具体任务
-/
def check_e23b1d2ad508_5 : Rule :=
  ⟨"市、区人民政府科学和技术、工业和信息化、财政、人力资源和社会保障、自然资源、生态环境、水行政、农牧、商务、文化和旅游、卫生健康、城市管理综合执法、市场监督管理、能源、金融管理等有关部门和单位", "在各自职责范围内，", "做好可降解材料产业发展的相关工作", .separate⟩
theorem rule_e23b1d2ad508_5 (e : Record) :
    confirmed check_e23b1d2ad508_5 e = true ↔ e.sameCase = true ∧
      e.scope check_e23b1d2ad508_5.bodies check_e23b1d2ad508_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e23b1d2ad508_5 e a = true :=
  confirmed_iff check_e23b1d2ad508_5 e
example : tests check_e23b1d2ad508_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
