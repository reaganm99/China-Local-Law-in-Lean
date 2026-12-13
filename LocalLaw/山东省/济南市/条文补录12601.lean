import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第三条（节选）　发展改革、公安、民政、自然资源和规划、生态环境、住房城乡建设、综合行政执法、农业农村、园林和林业绿化、文化和旅游、行政审批服务、气象、水文等有关部门按照各自职责做好名泉保护相关工作。
按分工核对各方职责与具体任务
-/
def check_c423a8a4710f_3 : Rule :=
  ⟨"发展改革、公安、民政、自然资源和规划、生态环境、住房城乡建设、综合行政执法、农业农村、园林和林业绿化、文化和旅游、行政审批服务、气象、水文等有关部门", "按照各自职责", "做好名泉保护相关工作", .separate⟩
theorem rule_c423a8a4710f_3 (e : Record) :
    confirmed check_c423a8a4710f_3 e = true ↔ e.sameCase = true ∧
      e.scope check_c423a8a4710f_3.bodies check_c423a8a4710f_3.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c423a8a4710f_3 e a = true :=
  confirmed_iff check_c423a8a4710f_3 e
example : tests check_c423a8a4710f_3 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
