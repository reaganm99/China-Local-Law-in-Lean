import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第二十八条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_a6ad4f9b4303_28 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_a6ad4f9b4303_28 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_a6ad4f9b4303_28 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_a6ad4f9b4303_28, and_assoc]
example : check_a6ad4f9b4303_28 true true true = true := rfl
example : check_a6ad4f9b4303_28 false true true = false := rfl
example : check_a6ad4f9b4303_28 true false true = false := rfl
example : check_a6ad4f9b4303_28 true true false = false := rfl

end LocalLaw.Supplement
