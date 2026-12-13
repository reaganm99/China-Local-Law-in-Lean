import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五十三条（节选）　交付市人民代表大会及其常务委员会会议表决未获得通过的法规草案，如果提案人认为必须制定的，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_637dda4ef60e_53 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_637dda4ef60e_53 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_637dda4ef60e_53 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_637dda4ef60e_53, and_assoc]
example : check_637dda4ef60e_53 true true true = true := rfl
example : check_637dda4ef60e_53 false true true = false := rfl
example : check_637dda4ef60e_53 true false true = false := rfl
example : check_637dda4ef60e_53 true true false = false := rfl

end LocalLaw.Supplement
