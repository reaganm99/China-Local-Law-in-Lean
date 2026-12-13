import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第六十三条（节选）　地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_220289818c48_63 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_220289818c48_63 (authorized matchingLaw sameRank : Bool) :
    check_220289818c48_63 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_220289818c48_63, and_assoc]
example : check_220289818c48_63 true true true = true := rfl
example : check_220289818c48_63 false true true = false := rfl
example : check_220289818c48_63 true false true = false := rfl
example : check_220289818c48_63 true true false = false := rfl

end LocalLaw.Supplement
