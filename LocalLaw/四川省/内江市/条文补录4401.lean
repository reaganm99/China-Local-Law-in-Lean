import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十条（节选）　市、县（市、区）人民政府发展改革部门应当会同有关部门及时排查、清理或者废除市场准入不合理限制和隐性壁垒。
会同办理义务核对
-/
def check_8dd29563165c_10 : Rule := ⟨"", "市、县（市、区）人民政府发展改革部门", .duty, .joint, "有关部门", "及时排查、清理或者废除市场准入不合理限制和隐性壁垒"⟩
theorem rule_8dd29563165c_10 (e : Evidence) :
    review check_8dd29563165c_10 e = outcome .duty (e check_8dd29563165c_10).performed ∧
      outcome .duty (e check_8dd29563165c_10).performed ≠ .pending ↔
    corresponds check_8dd29563165c_10 e ∧ outcome .duty (e check_8dd29563165c_10).performed ≠ .pending :=
  review_iff check_8dd29563165c_10 e
example : tests check_8dd29563165c_10 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
