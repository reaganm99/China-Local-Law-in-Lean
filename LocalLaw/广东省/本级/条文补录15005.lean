import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第四条（节选）　各有关行政主管部门在职责范围内负责查处瓶装气体销售单位违法经营行为。
按分工核对各方职责与具体任务
-/
def check_77abbe477540_4 : Rule :=
  ⟨"各有关行政主管部门", "在职责范围内", "负责查处瓶装气体销售单位违法经营行为", .separate⟩
theorem rule_77abbe477540_4 (e : Record) :
    confirmed check_77abbe477540_4 e = true ↔ e.sameCase = true ∧
      e.scope check_77abbe477540_4.bodies check_77abbe477540_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_77abbe477540_4 e a = true :=
  confirmed_iff check_77abbe477540_4 e
example : tests check_77abbe477540_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
