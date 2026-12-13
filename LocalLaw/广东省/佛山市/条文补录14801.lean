import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第四条（节选）　自然资源、农业农村、水利、住建、商务等主管部门根据职责分工，负责对本行业道路货物运输源头单位（以下简称货运源头单位）的监督检查。
按分工核对各方职责与具体任务
-/
def check_55ea5c3b1fac_4 : Rule :=
  ⟨"自然资源、农业农村、水利、住建、商务等主管部门", "根据职责分工，", "负责对本行业道路货物运输源头单位（以下简称货运源头单位）的监督检查", .separate⟩
theorem rule_55ea5c3b1fac_4 (e : Record) :
    confirmed check_55ea5c3b1fac_4 e = true ↔ e.sameCase = true ∧
      e.scope check_55ea5c3b1fac_4.bodies check_55ea5c3b1fac_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_55ea5c3b1fac_4 e a = true :=
  confirmed_iff check_55ea5c3b1fac_4 e
example : tests check_55ea5c3b1fac_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
