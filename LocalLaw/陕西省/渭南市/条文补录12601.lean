import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第六条（节选）　市、县（市、区）人民政府发展和改革、工业和信息化、公安、自然资源和规划、住房和城乡建设、交通运输、水务、农业农村、市场监督管理、城市管理执法、行政审批等部门在各自职责范围内做好大气污染防治有关工作。
按分工核对各方职责与具体任务
-/
def check_baec4ad0fda2_6 : Rule :=
  ⟨"市、县（市、区）人民政府发展和改革、工业和信息化、公安、自然资源和规划、住房和城乡建设、交通运输、水务、农业农村、市场监督管理、城市管理执法、行政审批等部门", "在各自职责范围内", "做好大气污染防治有关工作", .separate⟩
theorem rule_baec4ad0fda2_6 (e : Record) :
    confirmed check_baec4ad0fda2_6 e = true ↔ e.sameCase = true ∧
      e.scope check_baec4ad0fda2_6.bodies check_baec4ad0fda2_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_baec4ad0fda2_6 e a = true :=
  confirmed_iff check_baec4ad0fda2_6 e
example : tests check_baec4ad0fda2_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第五条（节选）　市、县（市、区）自然资源规划、水行政、住房城乡建设、生态环境、农业农村等其他有关部门，在各自职责范围内承担湿地保护、修复、管理有关工作。
按分工核对各方职责与具体任务
-/
def check_fa2fa2b150d9_5 : Rule :=
  ⟨"市、县（市、区）自然资源规划、水行政、住房城乡建设、生态环境、农业农村等其他有关部门", "，在各自职责范围内", "承担湿地保护、修复、管理有关工作", .separate⟩
theorem rule_fa2fa2b150d9_5 (e : Record) :
    confirmed check_fa2fa2b150d9_5 e = true ↔ e.sameCase = true ∧
      e.scope check_fa2fa2b150d9_5.bodies check_fa2fa2b150d9_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_fa2fa2b150d9_5 e a = true :=
  confirmed_iff check_fa2fa2b150d9_5 e
example : tests check_fa2fa2b150d9_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
