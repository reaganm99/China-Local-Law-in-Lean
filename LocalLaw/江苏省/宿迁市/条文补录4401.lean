import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第五十六条（节选）　实施政府指导价的收费项目，收费标准由市、县发展和改革部门会同同级物业管理行政主管部门依法制定。
会同分工核对
-/
def check_9df7081475d8_56 : Rule := ⟨"实施政府指导价的收费项目，收费标准", "市、县发展和改革部门", .assignment, .joint, "同级物业管理行政主管部门", "依法制定"⟩
theorem rule_9df7081475d8_56 (e : Evidence) :
    review check_9df7081475d8_56 e = outcome .assignment (e check_9df7081475d8_56).performed ∧
      outcome .assignment (e check_9df7081475d8_56).performed ≠ .pending ↔
    corresponds check_9df7081475d8_56 e ∧ outcome .assignment (e check_9df7081475d8_56).performed ≠ .pending :=
  review_iff check_9df7081475d8_56 e
example : tests check_9df7081475d8_56 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
