import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第十二条（节选）　自治区行政区域内跨县江河、湖泊、水库的流域水污染防治规划和地下水污染防治规划，由自治区人民政府生态环境主管部门会同同级水利等部门按照国家确定的重要江河、湖泊、水库的流域水污染防治规划和自治区实际情况编制，经自治区人民政府批准后实施，并报国务院备案。
会同分工核对
-/
def check_3d2ad24e5d8b_12 : Rule := ⟨"自治区行政区域内跨县江河、湖泊、水库的流域水污染防治规划和地下水污染防治规划，", "自治区人民政府生态环境主管部门", .assignment, .joint, "同级水利等部门", "按照国家确定的重要江河、湖泊、水库的流域水污染防治规划和自治区实际情况编制，经自治区人民政府批准后实施，并报国务院备案"⟩
theorem rule_3d2ad24e5d8b_12 (e : Evidence) :
    review check_3d2ad24e5d8b_12 e = outcome .assignment (e check_3d2ad24e5d8b_12).performed ∧
      outcome .assignment (e check_3d2ad24e5d8b_12).performed ≠ .pending ↔
    corresponds check_3d2ad24e5d8b_12 e ∧ outcome .assignment (e check_3d2ad24e5d8b_12).performed ≠ .pending :=
  review_iff check_3d2ad24e5d8b_12 e
example : tests check_3d2ad24e5d8b_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
