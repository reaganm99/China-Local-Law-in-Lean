import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第十八条（节选）　市、县（市、区）教育行政部门应当会同文化、体育等有关部门制订各类老年教育机构的评价标准，定期进行教学评估。
会同办理义务核对
-/
def check_b254fc823888_18 : Rule := ⟨"", "市、县（市、区）教育行政部门", .duty, .joint, "文化、体育等有关部门", "制订各类老年教育机构的评价标准，定期进行教学评估"⟩
theorem rule_b254fc823888_18 (e : Evidence) :
    review check_b254fc823888_18 e = outcome .duty (e check_b254fc823888_18).performed ∧
      outcome .duty (e check_b254fc823888_18).performed ≠ .pending ↔
    corresponds check_b254fc823888_18 e ∧ outcome .duty (e check_b254fc823888_18).performed ≠ .pending :=
  review_iff check_b254fc823888_18 e
example : tests check_b254fc823888_18 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
