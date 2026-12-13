import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第四十八条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_bc010170df86_48 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_bc010170df86_48 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_bc010170df86_48 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_bc010170df86_48, and_assoc]
example : check_bc010170df86_48 true true true = true := rfl
example : check_bc010170df86_48 false true true = false := rfl
example : check_bc010170df86_48 true false true = false := rfl
example : check_bc010170df86_48 true true false = false := rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第五十一条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_bc010170df86_51 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_bc010170df86_51 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_bc010170df86_51 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_bc010170df86_51, and_assoc]
example : check_bc010170df86_51 true true true = true := rfl
example : check_bc010170df86_51 false true true = false := rfl
example : check_bc010170df86_51 true false true = false := rfl
example : check_bc010170df86_51 true true false = false := rfl

end LocalLaw.Supplement
