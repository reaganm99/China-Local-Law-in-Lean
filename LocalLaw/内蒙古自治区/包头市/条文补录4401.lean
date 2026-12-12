import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第七条（节选）　商业网点发展规划，由商业网点行政主管部门会同计划、规划等行政主管部门编制，并纳入国民经济和社会发展以及城市总体规划。
会同分工核对
-/
def check_16cacf10d39e_7 : Rule := ⟨"商业网点发展规划，", "商业网点行政主管部门", .assignment, .joint, "计划、规划等行政主管部门", "编制，并纳入国民经济和社会发展以及城市总体规划"⟩
theorem rule_16cacf10d39e_7 (e : Evidence) :
    review check_16cacf10d39e_7 e = outcome .assignment (e check_16cacf10d39e_7).performed ∧
      outcome .assignment (e check_16cacf10d39e_7).performed ≠ .pending ↔
    corresponds check_16cacf10d39e_7 e ∧ outcome .assignment (e check_16cacf10d39e_7).performed ≠ .pending :=
  review_iff check_16cacf10d39e_7 e
example : tests check_16cacf10d39e_7 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
