import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第四十一条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_10f051256158_41 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_10f051256158_41 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_10f051256158_41 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_10f051256158_41, and_assoc]
example : check_10f051256158_41 true true true = true := rfl
example : check_10f051256158_41 false true true = false := rfl
example : check_10f051256158_41 true false true = false := rfl
example : check_10f051256158_41 true true false = false := rfl

end LocalLaw.Supplement
