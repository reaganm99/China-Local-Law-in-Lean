import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第二十八条（节选）　价格主管部门应当会同有关部门，建立完善农村供水水价形成机制。
会同办理义务核对
-/
def check_85f4f6db0340_28 : Rule := ⟨"", "价格主管部门", .duty, .joint, "有关部门", "建立完善农村供水水价形成机制"⟩
theorem rule_85f4f6db0340_28 (e : Evidence) :
    review check_85f4f6db0340_28 e = outcome .duty (e check_85f4f6db0340_28).performed ∧
      outcome .duty (e check_85f4f6db0340_28).performed ≠ .pending ↔
    corresponds check_85f4f6db0340_28 e ∧ outcome .duty (e check_85f4f6db0340_28).performed ≠ .pending :=
  review_iff check_85f4f6db0340_28 e
example : tests check_85f4f6db0340_28 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
