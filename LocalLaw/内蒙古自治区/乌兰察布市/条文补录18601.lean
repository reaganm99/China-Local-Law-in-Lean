import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第五十五条（节选）　常务委员会作出的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_0250b44c6cf1_55 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_0250b44c6cf1_55 (authorized matchingLaw sameRank : Bool) :
    check_0250b44c6cf1_55 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_0250b44c6cf1_55, and_assoc]
example : check_0250b44c6cf1_55 true true true = true := rfl
example : check_0250b44c6cf1_55 false true true = false := rfl
example : check_0250b44c6cf1_55 true false true = false := rfl
example : check_0250b44c6cf1_55 true true false = false := rfl

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第五十八条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规的，可以按照本条例规定的程序重新提出，由主席团或者常务委员会主任会议决定是否列入以后的会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_0250b44c6cf1_58 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_0250b44c6cf1_58 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_0250b44c6cf1_58 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_0250b44c6cf1_58, and_assoc]
example : check_0250b44c6cf1_58 true true true = true := rfl
example : check_0250b44c6cf1_58 false true true = false := rfl
example : check_0250b44c6cf1_58 true false true = false := rfl
example : check_0250b44c6cf1_58 true true false = false := rfl

end LocalLaw.Supplement
