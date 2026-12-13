import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第七条（节选）　发展改革、工业和信息化、教育、公安、财政、自然资源、生态环境、交通运输、农业农村、商务、文化旅游、市场监督等部门按照职责分工，做好生活垃圾分类管理的相关工作。
按分工核对各方职责与具体任务
-/
def check_83e6d764a761_7 : Rule :=
  ⟨"发展改革、工业和信息化、教育、公安、财政、自然资源、生态环境、交通运输、农业农村、商务、文化旅游、市场监督等部门", "按照职责分工，", "做好生活垃圾分类管理的相关工作", .separate⟩
theorem rule_83e6d764a761_7 (e : Record) :
    confirmed check_83e6d764a761_7 e = true ↔ e.sameCase = true ∧
      e.scope check_83e6d764a761_7.bodies check_83e6d764a761_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_83e6d764a761_7 e a = true :=
  confirmed_iff check_83e6d764a761_7 e
example : tests check_83e6d764a761_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
