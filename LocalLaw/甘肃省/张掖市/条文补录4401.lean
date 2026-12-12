import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第十七条（节选）　市、县（区）人民政府价格主管部门应当会同有关部门，根据经济社会发展状况、水资源条件、用水定额标准、供水成本、用水户承受能力等因素，建立地下水水价调节机制。
会同办理义务核对
-/
def check_1df3539796b1_17 : Rule := ⟨"", "市、县（区）人民政府价格主管部门", .duty, .joint, "有关部门", "根据经济社会发展状况、水资源条件、用水定额标准、供水成本、用水户承受能力等因素，建立地下水水价调节机制"⟩
theorem rule_1df3539796b1_17 (e : Evidence) :
    review check_1df3539796b1_17 e = outcome .duty (e check_1df3539796b1_17).performed ∧
      outcome .duty (e check_1df3539796b1_17).performed ≠ .pending ↔
    corresponds check_1df3539796b1_17 e ∧ outcome .duty (e check_1df3539796b1_17).performed ≠ .pending :=
  review_iff check_1df3539796b1_17 e
example : tests check_1df3539796b1_17 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
