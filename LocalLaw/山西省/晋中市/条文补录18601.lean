import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第七十四条（节选）　经市人民代表大会或者其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_f3155e3327e6_74 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_f3155e3327e6_74 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_f3155e3327e6_74 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_f3155e3327e6_74, and_assoc]
example : check_f3155e3327e6_74 true true true = true := rfl
example : check_f3155e3327e6_74 false true true = false := rfl
example : check_f3155e3327e6_74 true false true = false := rfl
example : check_f3155e3327e6_74 true true false = false := rfl

end LocalLaw.Supplement
