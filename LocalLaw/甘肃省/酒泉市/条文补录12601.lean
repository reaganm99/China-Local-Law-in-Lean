import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第四条（节选）　乡镇人民政府和街道办事处在其职责范围内负责本行政区域内的城市绿化工作。
按分工核对各方职责与具体任务
-/
def check_bd3a2edd12a5_4 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "在其职责范围内", "负责本行政区域内的城市绿化工作", .separate⟩
theorem rule_bd3a2edd12a5_4 (e : Record) :
    confirmed check_bd3a2edd12a5_4 e = true ↔ e.sameCase = true ∧
      e.scope check_bd3a2edd12a5_4.bodies check_bd3a2edd12a5_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_bd3a2edd12a5_4 e a = true :=
  confirmed_iff check_bd3a2edd12a5_4 e
example : tests check_bd3a2edd12a5_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
