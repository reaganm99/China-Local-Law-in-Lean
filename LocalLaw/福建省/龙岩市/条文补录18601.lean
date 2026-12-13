import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第五十二条（节选）　市人民代表大会常务委员会的法规解释同法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_b974e8d83f89_52 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_b974e8d83f89_52 (authorized matchingLaw sameRank : Bool) :
    check_b974e8d83f89_52 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_b974e8d83f89_52, and_assoc]
example : check_b974e8d83f89_52 true true true = true := rfl
example : check_b974e8d83f89_52 false true true = false := rfl
example : check_b974e8d83f89_52 true false true = false := rfl
example : check_b974e8d83f89_52 true true false = false := rfl

end LocalLaw.Supplement
