import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第七条（节选）　发展改革、工业和信息化、财政、公安、人力资源社会保障、城市管理、交通运输、商务、文化和旅游、卫生健康、外事、体育、统计、知识产权、应急管理、市场监管、海关、投资促进等行政管理部门，在各自职责范围内做好会展业相关工作。
按分工核对各方职责与具体任务
-/
def check_f2fc287c1390_7 : Rule :=
  ⟨"发展改革、工业和信息化、财政、公安、人力资源社会保障、城市管理、交通运输、商务、文化和旅游、卫生健康、外事、体育、统计、知识产权、应急管理、市场监管、海关、投资促进等行政管理部门", "，在各自职责范围内", "做好会展业相关工作", .separate⟩
theorem rule_f2fc287c1390_7 (e : Record) :
    confirmed check_f2fc287c1390_7 e = true ↔ e.sameCase = true ∧
      e.scope check_f2fc287c1390_7.bodies check_f2fc287c1390_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f2fc287c1390_7 e a = true :=
  confirmed_iff check_f2fc287c1390_7 e
example : tests check_f2fc287c1390_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《潍坊市燃气管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a
原文节选
第三条（节选）　发展改革、工业和信息化、公安、自然资源和规划、住房城乡建设、交通运输、农业农村、商务、应急管理、行政审批服务、市场监督管理、消防救援等部门，在各自职责范围内做好燃气管理相关工作。
按分工核对各方职责与具体任务
-/
def check_bfa8c2f07ff7_3 : Rule :=
  ⟨"发展改革、工业和信息化、公安、自然资源和规划、住房城乡建设、交通运输、农业农村、商务、应急管理、行政审批服务、市场监督管理、消防救援等部门", "，在各自职责范围内", "做好燃气管理相关工作", .separate⟩
theorem rule_bfa8c2f07ff7_3 (e : Record) :
    confirmed check_bfa8c2f07ff7_3 e = true ↔ e.sameCase = true ∧
      e.scope check_bfa8c2f07ff7_3.bodies check_bfa8c2f07ff7_3.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_bfa8c2f07ff7_3 e a = true :=
  confirmed_iff check_bfa8c2f07ff7_3 e
example : tests check_bfa8c2f07ff7_3 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
