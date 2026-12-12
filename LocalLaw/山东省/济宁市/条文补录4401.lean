import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第二十五条（节选）　市、县（市、区）人民政府水行政主管部门应当会同教育、科技、工业和信息化、住房城乡建设、农业农村等相关部门，开展节约用水技术指导，支持节约用水技术研究，推广节约用水先进技术、经验和做法。
会同办理义务核对
-/
def check_3cd031aac6db_25 : Rule := ⟨"", "市、县（市、区）人民政府水行政主管部门", .duty, .joint, "教育、科技、工业和信息化、住房城乡建设、农业农村等相关部门", "开展节约用水技术指导，支持节约用水技术研究，推广节约用水先进技术、经验和做法"⟩
theorem rule_3cd031aac6db_25 (e : Evidence) :
    review check_3cd031aac6db_25 e = outcome .duty (e check_3cd031aac6db_25).performed ∧
      outcome .duty (e check_3cd031aac6db_25).performed ≠ .pending ↔
    corresponds check_3cd031aac6db_25 e ∧ outcome .duty (e check_3cd031aac6db_25).performed ≠ .pending :=
  review_iff check_3cd031aac6db_25 e
example : tests check_3cd031aac6db_25 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
