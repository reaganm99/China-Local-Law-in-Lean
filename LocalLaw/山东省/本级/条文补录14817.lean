import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第五条（节选）　县级以上人民政府其他有关部门，按照各自职责做好循环经济发展的相关工作。
按分工核对各方职责与具体任务
-/
def check_9a5819594652_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门", "，按照各自职责", "做好循环经济发展的相关工作", .separate⟩
theorem rule_9a5819594652_5 (e : Record) :
    confirmed check_9a5819594652_5 e = true ↔ e.sameCase = true ∧
      e.scope check_9a5819594652_5.bodies check_9a5819594652_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_9a5819594652_5 e a = true :=
  confirmed_iff check_9a5819594652_5 e
example : tests check_9a5819594652_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第五条（节选）　县级以上人民政府财政部门和各级税务机关按照职责分工，负责本行政区域内的税收保障工作。
按分工核对各方职责与具体任务
-/
def check_9dc624140249_5 : Rule :=
  ⟨"县级以上人民政府财政部门和各级税务机关", "按照职责分工，", "负责本行政区域内的税收保障工作", .separate⟩
theorem rule_9dc624140249_5 (e : Record) :
    confirmed check_9dc624140249_5 e = true ↔ e.sameCase = true ∧
      e.scope check_9dc624140249_5.bodies check_9dc624140249_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_9dc624140249_5 e a = true :=
  confirmed_iff check_9dc624140249_5 e
example : tests check_9dc624140249_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
