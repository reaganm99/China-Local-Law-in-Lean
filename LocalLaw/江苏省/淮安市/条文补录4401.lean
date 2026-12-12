import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第十七条（节选）　全国重点文物保护单位、省级文物保护单位的保护范围和建设控制地带由所在地文物行政部门会同城乡规划主管部门提出意见，按照法定程序报批。
会同分工核对
-/
def check_0cf3cf18efbb_17 : Rule := ⟨"全国重点文物保护单位、省级文物保护单位的保护范围和建设控制地带", "所在地文物行政部门", .assignment, .joint, "城乡规划主管部门", "提出意见，按照法定程序报批"⟩
theorem rule_0cf3cf18efbb_17 (e : Evidence) :
    review check_0cf3cf18efbb_17 e = outcome .assignment (e check_0cf3cf18efbb_17).performed ∧
      outcome .assignment (e check_0cf3cf18efbb_17).performed ≠ .pending ↔
    corresponds check_0cf3cf18efbb_17 e ∧ outcome .assignment (e check_0cf3cf18efbb_17).performed ≠ .pending :=
  review_iff check_0cf3cf18efbb_17 e
example : tests check_0cf3cf18efbb_17 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
