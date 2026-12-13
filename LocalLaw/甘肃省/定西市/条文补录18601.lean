import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第五十四条（节选）　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_fe4c05c628f2_54 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_fe4c05c628f2_54 (authorized matchingLaw sameRank : Bool) :
    check_fe4c05c628f2_54 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_fe4c05c628f2_54, and_assoc]
example : check_fe4c05c628f2_54 true true true = true := rfl
example : check_fe4c05c628f2_54 false true true = false := rfl
example : check_fe4c05c628f2_54 true false true = false := rfl
example : check_fe4c05c628f2_54 true true false = false := rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第五十七条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本规则规定的程序重新提出，由市人民代表大会主席团或者市人民代表大会常务委员会主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_fe4c05c628f2_57 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_fe4c05c628f2_57 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_fe4c05c628f2_57 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_fe4c05c628f2_57, and_assoc]
example : check_fe4c05c628f2_57 true true true = true := rfl
example : check_fe4c05c628f2_57 false true true = false := rfl
example : check_fe4c05c628f2_57 true false true = false := rfl
example : check_fe4c05c628f2_57 true true false = false := rfl

end LocalLaw.Supplement
