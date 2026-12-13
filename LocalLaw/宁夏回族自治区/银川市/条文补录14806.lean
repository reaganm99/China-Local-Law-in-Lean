import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第三条（节选）　发展改革、财政、通信、科技、交通、水利、质量技术监督等部门，按照各自职责做好相关工作。
按分工核对各方职责与具体任务
-/
def check_e87cadd6622b_3 : Rule :=
  ⟨"发展改革、财政、通信、科技、交通、水利、质量技术监督等部门", "，按照各自职责", "做好相关工作", .separate⟩
theorem rule_e87cadd6622b_3 (e : Record) :
    confirmed check_e87cadd6622b_3 e = true ↔ e.sameCase = true ∧
      e.scope check_e87cadd6622b_3.bodies check_e87cadd6622b_3.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e87cadd6622b_3 e a = true :=
  confirmed_iff check_e87cadd6622b_3 e
example : tests check_e87cadd6622b_3 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
