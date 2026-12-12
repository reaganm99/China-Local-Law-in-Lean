import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第三十一条（节选）　市、县（市、区）人民政府自然资源主管部门应当会同有关部门，组织本行政区域水库水资源调查，建立包括名称、位置、面积、库容、水质、调蓄能力、主要功能、保护区范围等内容的水库水资源档案。
会同办理义务核对
-/
def check_63b72d68c5c6_31 : Rule := ⟨"", "市、县（市、区）人民政府自然资源主管部门", .duty, .joint, "有关部门", "组织本行政区域水库水资源调查，建立包括名称、位置、面积、库容、水质、调蓄能力、主要功能、保护区范围等内容的水库水资源档案"⟩
theorem rule_63b72d68c5c6_31 (e : Evidence) :
    review check_63b72d68c5c6_31 e = outcome .duty (e check_63b72d68c5c6_31).performed ∧
      outcome .duty (e check_63b72d68c5c6_31).performed ≠ .pending ↔
    corresponds check_63b72d68c5c6_31 e ∧ outcome .duty (e check_63b72d68c5c6_31).performed ≠ .pending :=
  review_iff check_63b72d68c5c6_31 e
example : tests check_63b72d68c5c6_31 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
