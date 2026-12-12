import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第三十五条（节选）　传统风貌建筑由城乡规划主管部门会同文物主管部门根据建设年代、建筑风貌、建筑材料等因素确定后公布。
会同分工核对
-/
def check_8ac48433caf4_35 : Rule := ⟨"传统风貌建筑", "城乡规划主管部门", .assignment, .joint, "文物主管部门", "根据建设年代、建筑风貌、建筑材料等因素确定后公布"⟩
theorem rule_8ac48433caf4_35 (e : Evidence) :
    review check_8ac48433caf4_35 e = outcome .assignment (e check_8ac48433caf4_35).performed ∧
      outcome .assignment (e check_8ac48433caf4_35).performed ≠ .pending ↔
    corresponds check_8ac48433caf4_35 e ∧ outcome .assignment (e check_8ac48433caf4_35).performed ≠ .pending :=
  review_iff check_8ac48433caf4_35 e
example : tests check_8ac48433caf4_35 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
