import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第十一条（节选）　县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、住房和城乡建设、交通运输、水利、商务、文广新旅、生态环境、市场监督管理等部门，应当在各自职责范围内，共同做好城市管理的相关工作。
按分工核对职责与协同记录
-/
def check_cbe634df6daf_11 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、住房和城乡建设、交通运输、水利、商务、文广新旅、生态环境、市场监督管理等部门", "，应当在各自职责范围内，", "共同做好城市管理的相关工作", .coordinated⟩
theorem rule_cbe634df6daf_11 (e : Record) :
    confirmed check_cbe634df6daf_11 e = true ↔ e.sameCase = true ∧
      e.scope check_cbe634df6daf_11.bodies check_cbe634df6daf_11.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_cbe634df6daf_11 e a = true :=
  confirmed_iff check_cbe634df6daf_11 e
example : tests check_cbe634df6daf_11 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
