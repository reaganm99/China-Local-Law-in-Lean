import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十八条（节选）　代表在人民代表大会各种会议上的发言和表决不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_2b47bed82cb9_38 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_2b47bed82cb9_38 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_2b47bed82cb9_38 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_2b47bed82cb9_38, and_assoc]
example : check_2b47bed82cb9_38 true true true = true := rfl
example : check_2b47bed82cb9_38 false true true = false := rfl
example : check_2b47bed82cb9_38 true false true = false := rfl
example : check_2b47bed82cb9_38 true true false = false := rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四十八条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_ccd1be703674_48 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_ccd1be703674_48 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_ccd1be703674_48 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_ccd1be703674_48, and_assoc]
example : check_ccd1be703674_48 true true true = true := rfl
example : check_ccd1be703674_48 false true true = false := rfl
example : check_ccd1be703674_48 true false true = false := rfl
example : check_ccd1be703674_48 true true false = false := rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六十五条（节选）　省人民代表大会代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_9e9f764b8b56_65 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_9e9f764b8b56_65 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_9e9f764b8b56_65 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_9e9f764b8b56_65, and_assoc]
example : check_9e9f764b8b56_65 true true true = true := rfl
example : check_9e9f764b8b56_65 false true true = false := rfl
example : check_9e9f764b8b56_65 true false true = false := rfl
example : check_9e9f764b8b56_65 true true false = false := rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第七十条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_9e9f764b8b56_70 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_9e9f764b8b56_70 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_9e9f764b8b56_70 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_9e9f764b8b56_70, and_assoc]
example : check_9e9f764b8b56_70 true true true = true := rfl
example : check_9e9f764b8b56_70 false true true = false := rfl
example : check_9e9f764b8b56_70 true false true = false := rfl
example : check_9e9f764b8b56_70 true true false = false := rfl

end LocalLaw.Supplement
