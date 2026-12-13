import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第五条（节选）　水利、生态环境、林业和草原、自然资源等主管部门以及博河流域管理机构按照各自职责，负责博河流域生态环境保护相关管理工作。
按分工核对各方职责与具体任务
-/
def check_eb6ce32262eb_5 : Rule :=
  ⟨"水利、生态环境、林业和草原、自然资源等主管部门以及博河流域管理机构", "按照各自职责，", "负责博河流域生态环境保护相关管理工作", .separate⟩
theorem rule_eb6ce32262eb_5 (e : Record) :
    confirmed check_eb6ce32262eb_5 e = true ↔ e.sameCase = true ∧
      e.scope check_eb6ce32262eb_5.bodies check_eb6ce32262eb_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_eb6ce32262eb_5 e a = true :=
  confirmed_iff check_eb6ce32262eb_5 e
example : tests check_eb6ce32262eb_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
