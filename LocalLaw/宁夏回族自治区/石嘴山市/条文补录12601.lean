import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第七条（节选）　发展改革、科学技术、公安、财政、自然资源、住房城乡建设、交通运输、应急管理、市场监督管理等有关部门在职责范围内，负责工业固体废物污染环境防治的监督管理和综合利用工作。
按分工核对各方职责与具体任务
-/
def check_5a84f254ab96_7 : Rule :=
  ⟨"发展改革、科学技术、公安、财政、自然资源、住房城乡建设、交通运输、应急管理、市场监督管理等有关部门", "在职责范围内，", "负责工业固体废物污染环境防治的监督管理和综合利用工作", .separate⟩
theorem rule_5a84f254ab96_7 (e : Record) :
    confirmed check_5a84f254ab96_7 e = true ↔ e.sameCase = true ∧
      e.scope check_5a84f254ab96_7.bodies check_5a84f254ab96_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_5a84f254ab96_7 e a = true :=
  confirmed_iff check_5a84f254ab96_7 e
example : tests check_5a84f254ab96_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第五条（节选）　市、县（区）人民政府自然资源、发展改革、工业和信息化、公安、民政、住房和城乡建设、交通运输、农业农村、文化旅游广电、卫生健康、应急管理、市场监督管理等部门，按照各自职责做好饮用水水源保护工作。
按分工核对各方职责与具体任务
-/
def check_ee218804171f_5 : Rule :=
  ⟨"市、县（区）人民政府自然资源、发展改革、工业和信息化、公安、民政、住房和城乡建设、交通运输、农业农村、文化旅游广电、卫生健康、应急管理、市场监督管理等部门", "，按照各自职责", "做好饮用水水源保护工作", .separate⟩
theorem rule_ee218804171f_5 (e : Record) :
    confirmed check_ee218804171f_5 e = true ↔ e.sameCase = true ∧
      e.scope check_ee218804171f_5.bodies check_ee218804171f_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_ee218804171f_5 e a = true :=
  confirmed_iff check_ee218804171f_5 e
example : tests check_ee218804171f_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
