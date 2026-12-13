import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第五十四条（节选）　市人民代表大会常务委员会作出的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_6d9f1df4566d_54 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_6d9f1df4566d_54 (authorized matchingLaw sameRank : Bool) :
    check_6d9f1df4566d_54 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_6d9f1df4566d_54, and_assoc]
example : check_6d9f1df4566d_54 true true true = true := rfl
example : check_6d9f1df4566d_54 false true true = false := rfl
example : check_6d9f1df4566d_54 true false true = false := rfl
example : check_6d9f1df4566d_54 true true false = false := rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第三十二条（节选）　质询案在受质询机关答复前，提质询案的常务委员会组成人员要求撤回的，经主任会议同意，对该质询案的答复即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_225dcff0277c_32 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_225dcff0277c_32 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_225dcff0277c_32 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_225dcff0277c_32, and_assoc]
example : check_225dcff0277c_32 true true true true = true := rfl
example : check_225dcff0277c_32 false true true true = false := rfl
example : check_225dcff0277c_32 true false true true = false := rfl
example : check_225dcff0277c_32 true true false true = false := rfl
example : check_225dcff0277c_32 true true true false = false := rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第三十三条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_225dcff0277c_33 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_225dcff0277c_33 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_225dcff0277c_33 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_225dcff0277c_33, and_assoc]
example : check_225dcff0277c_33 true true true = true := rfl
example : check_225dcff0277c_33 false true true = false := rfl
example : check_225dcff0277c_33 true false true = false := rfl
example : check_225dcff0277c_33 true true false = false := rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第三十六条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_225dcff0277c_36 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_225dcff0277c_36 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_225dcff0277c_36 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_225dcff0277c_36, and_assoc]
example : check_225dcff0277c_36 true true true = true := rfl
example : check_225dcff0277c_36 false true true = false := rfl
example : check_225dcff0277c_36 true false true = false := rfl
example : check_225dcff0277c_36 true true false = false := rfl

end LocalLaw.Supplement
