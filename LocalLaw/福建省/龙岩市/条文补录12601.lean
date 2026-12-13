import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第六条（节选）　市、县（市、区）人民政府发展和改革、财政、水行政、住房和城乡建设、自然资源、卫生健康、农业农村、林业、公安、交通运输、文化和旅游、民政、应急管理等部门以及水源保护管理机构，应当按照各自职责做好饮用水水源保护的相关工作。
按分工核对各方职责与具体任务
-/
def check_c2062644816b_6 : Rule :=
  ⟨"市、县（市、区）人民政府发展和改革、财政、水行政、住房和城乡建设、自然资源、卫生健康、农业农村、林业、公安、交通运输、文化和旅游、民政、应急管理等部门以及水源保护管理机构", "，应当按照各自职责", "做好饮用水水源保护的相关工作", .separate⟩
theorem rule_c2062644816b_6 (e : Record) :
    confirmed check_c2062644816b_6 e = true ↔ e.sameCase = true ∧
      e.scope check_c2062644816b_6.bodies check_c2062644816b_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c2062644816b_6 e a = true :=
  confirmed_iff check_c2062644816b_6 e
example : tests check_c2062644816b_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
