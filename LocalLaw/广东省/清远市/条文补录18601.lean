import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第三十八条（节选）　交付市人民代表大会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定程序重新提出，由主席团决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_90a8829823c6_38 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_90a8829823c6_38 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_90a8829823c6_38 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_90a8829823c6_38, and_assoc]
example : check_90a8829823c6_38 true true true = true := rfl
example : check_90a8829823c6_38 false true true = false := rfl
example : check_90a8829823c6_38 true false true = false := rfl
example : check_90a8829823c6_38 true true false = false := rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第六十三条（节选）　交付市人民代表大会常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该法规的，可以按照法定程序重新提出，由主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_90a8829823c6_63 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_90a8829823c6_63 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_90a8829823c6_63 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_90a8829823c6_63, and_assoc]
example : check_90a8829823c6_63 true true true = true := rfl
example : check_90a8829823c6_63 false true true = false := rfl
example : check_90a8829823c6_63 true false true = false := rfl
example : check_90a8829823c6_63 true true false = false := rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第七十一条（节选）　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_90a8829823c6_71 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_90a8829823c6_71 (authorized matchingLaw sameRank : Bool) :
    check_90a8829823c6_71 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_90a8829823c6_71, and_assoc]
example : check_90a8829823c6_71 true true true = true := rfl
example : check_90a8829823c6_71 false true true = false := rfl
example : check_90a8829823c6_71 true false true = false := rfl
example : check_90a8829823c6_71 true true false = false := rfl

end LocalLaw.Supplement
