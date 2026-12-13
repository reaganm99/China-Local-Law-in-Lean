import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第六十三条（节选）　经常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本章规定的程序重新提出。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_a4984693d1e8_63 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_a4984693d1e8_63 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_a4984693d1e8_63 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_a4984693d1e8_63, and_assoc]
example : check_a4984693d1e8_63 true true true = true := rfl
example : check_a4984693d1e8_63 false true true = false := rfl
example : check_a4984693d1e8_63 true false true = false := rfl
example : check_a4984693d1e8_63 true true false = false := rfl

end LocalLaw.Supplement
