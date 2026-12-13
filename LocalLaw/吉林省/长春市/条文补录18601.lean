import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第四十七条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_9873515ea450_47 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_9873515ea450_47 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_9873515ea450_47 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_9873515ea450_47, and_assoc]
example : check_9873515ea450_47 true true true = true := rfl
example : check_9873515ea450_47 false true true = false := rfl
example : check_9873515ea450_47 true false true = false := rfl
example : check_9873515ea450_47 true true false = false := rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六十八条（节选）　代表在市人民代表大会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_ba56b5dabdff_68 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_ba56b5dabdff_68 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_ba56b5dabdff_68 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_ba56b5dabdff_68, and_assoc]
example : check_ba56b5dabdff_68 true true true = true := rfl
example : check_ba56b5dabdff_68 false true true = false := rfl
example : check_ba56b5dabdff_68 true false true = false := rfl
example : check_ba56b5dabdff_68 true true false = false := rfl

end LocalLaw.Supplement
