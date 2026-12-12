import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第二十五条（节选）　具体价格由价格主管部门会同城镇供水主管部门依法制定。
会同分工核对
-/
def check_2d399d8d95c9_25 : Rule := ⟨"具体价格", "价格主管部门", .assignment, .joint, "城镇供水主管部门", "依法制定"⟩
theorem rule_2d399d8d95c9_25 (e : Evidence) :
    review check_2d399d8d95c9_25 e = outcome .assignment (e check_2d399d8d95c9_25).performed ∧
      outcome .assignment (e check_2d399d8d95c9_25).performed ≠ .pending ↔
    corresponds check_2d399d8d95c9_25 e ∧ outcome .assignment (e check_2d399d8d95c9_25).performed ≠ .pending :=
  review_iff check_2d399d8d95c9_25 e
example : tests check_2d399d8d95c9_25 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第八条（节选）　市、县（市）人民政府民政部门应当会同自然资源和规划、发展改革等部门，根据老年人口分布和养老服务需求等因素，编制养老服务设施专项规划，经同级人民政府批准后组织实施。
会同办理义务核对
-/
def check_0f3e22b9d0dd_8 : Rule := ⟨"", "市、县（市）人民政府民政部门", .duty, .joint, "自然资源和规划、发展改革等部门", "根据老年人口分布和养老服务需求等因素，编制养老服务设施专项规划，经同级人民政府批准后组织实施"⟩
theorem rule_0f3e22b9d0dd_8 (e : Evidence) :
    review check_0f3e22b9d0dd_8 e = outcome .duty (e check_0f3e22b9d0dd_8).performed ∧
      outcome .duty (e check_0f3e22b9d0dd_8).performed ≠ .pending ↔
    corresponds check_0f3e22b9d0dd_8 e ∧ outcome .duty (e check_0f3e22b9d0dd_8).performed ≠ .pending :=
  review_iff check_0f3e22b9d0dd_8 e
example : tests check_0f3e22b9d0dd_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
