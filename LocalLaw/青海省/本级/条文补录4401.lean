import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十五条（节选）　州（市）级、县级文物保护单位的建设控制地带，由州（市）、县人民政府文物行政部门会同同级城乡规划主管部门划定，经同级人民政府批准后予以公布。
会同分工核对
-/
def check_b050fcd417b2_15 : Rule := ⟨"州（市）级、县级文物保护单位的建设控制地带，", "州（市）、县人民政府文物行政部门", .assignment, .joint, "同级城乡规划主管部门", "划定，经同级人民政府批准后予以公布"⟩
theorem rule_b050fcd417b2_15 (e : Evidence) :
    review check_b050fcd417b2_15 e = outcome .assignment (e check_b050fcd417b2_15).performed ∧
      outcome .assignment (e check_b050fcd417b2_15).performed ≠ .pending ↔
    corresponds check_b050fcd417b2_15 e ∧ outcome .assignment (e check_b050fcd417b2_15).performed ≠ .pending :=
  review_iff check_b050fcd417b2_15 e
example : tests check_b050fcd417b2_15 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
