import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第二十二条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由市人民代表大会主席团（以下简称主席团）、主任会议决定是否列入会议议程；
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_293e5007a7be_22 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_293e5007a7be_22 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_293e5007a7be_22 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_293e5007a7be_22, and_assoc]
example : check_293e5007a7be_22 true true true = true := rfl
example : check_293e5007a7be_22 false true true = false := rfl
example : check_293e5007a7be_22 true false true = false := rfl
example : check_293e5007a7be_22 true true false = false := rfl

end LocalLaw.Supplement
