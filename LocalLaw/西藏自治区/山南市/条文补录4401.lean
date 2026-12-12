import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十八条（节选）　市、县（区）文化（文物）主管部门应当会同有关主管部门在红色文化资源保护名录公布之日起六个月内，完成对已公布的不可移动红色文化资源保护标志的设置。
会同办理义务核对
-/
def check_5b6f965d9a34_18 : Rule := ⟨"", "市、县（区）文化（文物）主管部门", .duty, .joint, "有关主管部门", "在红色文化资源保护名录公布之日起六个月内，完成对已公布的不可移动红色文化资源保护标志的设置"⟩
theorem rule_5b6f965d9a34_18 (e : Evidence) :
    review check_5b6f965d9a34_18 e = outcome .duty (e check_5b6f965d9a34_18).performed ∧
      outcome .duty (e check_5b6f965d9a34_18).performed ≠ .pending ↔
    corresponds check_5b6f965d9a34_18 e ∧ outcome .duty (e check_5b6f965d9a34_18).performed ≠ .pending :=
  review_iff check_5b6f965d9a34_18 e
example : tests check_5b6f965d9a34_18 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
