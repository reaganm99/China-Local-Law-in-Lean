import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第三十一条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_45c62a798ac7_31 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_45c62a798ac7_31 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_45c62a798ac7_31 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_45c62a798ac7_31, and_assoc]
example : check_45c62a798ac7_31 true true true = true := rfl
example : check_45c62a798ac7_31 false true true = false := rfl
example : check_45c62a798ac7_31 true false true = false := rfl
example : check_45c62a798ac7_31 true true false = false := rfl

end LocalLaw.Supplement
