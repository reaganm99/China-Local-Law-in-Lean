import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第五十四条（节选）　常务委员会作出的法规解释同法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_c1a3abfdb4f8_54 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_c1a3abfdb4f8_54 (authorized matchingLaw sameRank : Bool) :
    check_c1a3abfdb4f8_54 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_c1a3abfdb4f8_54, and_assoc]
example : check_c1a3abfdb4f8_54 true true true = true := rfl
example : check_c1a3abfdb4f8_54 false true true = false := rfl
example : check_c1a3abfdb4f8_54 true false true = false := rfl
example : check_c1a3abfdb4f8_54 true true false = false := rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第六十条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_c1a3abfdb4f8_60 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_c1a3abfdb4f8_60 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_c1a3abfdb4f8_60 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_c1a3abfdb4f8_60, and_assoc]
example : check_c1a3abfdb4f8_60 true true true = true := rfl
example : check_c1a3abfdb4f8_60 false true true = false := rfl
example : check_c1a3abfdb4f8_60 true false true = false := rfl
example : check_c1a3abfdb4f8_60 true true false = false := rfl

end LocalLaw.Supplement
