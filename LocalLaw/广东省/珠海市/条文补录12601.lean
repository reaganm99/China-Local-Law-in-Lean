import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第四条（节选）　市场监管、自然资源、文化、卫生、体育、建设、公安、水务、交通、应急管理、城市管理和综合执法等部门在其职责范围内依法做好服务业环境保护工作。
按分工核对各方职责与具体任务
-/
def check_6fe909cd165b_4 : Rule :=
  ⟨"市场监管、自然资源、文化、卫生、体育、建设、公安、水务、交通、应急管理、城市管理和综合执法等部门", "在其职责范围内", "依法做好服务业环境保护工作", .separate⟩
theorem rule_6fe909cd165b_4 (e : Record) :
    confirmed check_6fe909cd165b_4 e = true ↔ e.sameCase = true ∧
      e.scope check_6fe909cd165b_4.bodies check_6fe909cd165b_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_6fe909cd165b_4 e a = true :=
  confirmed_iff check_6fe909cd165b_4 e
example : tests check_6fe909cd165b_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
