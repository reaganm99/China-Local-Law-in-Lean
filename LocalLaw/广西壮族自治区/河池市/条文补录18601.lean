import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第三十三条（节选）　交付市人民代表大会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主席团决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_905f717b5231_33 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_905f717b5231_33 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_905f717b5231_33 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_905f717b5231_33, and_assoc]
example : check_905f717b5231_33 true true true = true := rfl
example : check_905f717b5231_33 false true true = false := rfl
example : check_905f717b5231_33 true false true = false := rfl
example : check_905f717b5231_33 true true false = false := rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第五十二条（节选）　交付常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_905f717b5231_52 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_905f717b5231_52 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_905f717b5231_52 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_905f717b5231_52, and_assoc]
example : check_905f717b5231_52 true true true = true := rfl
example : check_905f717b5231_52 false true true = false := rfl
example : check_905f717b5231_52 true false true = false := rfl
example : check_905f717b5231_52 true true false = false := rfl

end LocalLaw.Supplement
