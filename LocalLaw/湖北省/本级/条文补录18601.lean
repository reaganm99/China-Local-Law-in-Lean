import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第四条（节选）　常委会组成人员在常委会会议上的发言和表决不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_38997af1f283_4 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_38997af1f283_4 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_38997af1f283_4 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_38997af1f283_4, and_assoc]
example : check_38997af1f283_4 true true true = true := rfl
example : check_38997af1f283_4 false true true = false := rfl
example : check_38997af1f283_4 true false true = false := rfl
example : check_38997af1f283_4 true true false = false := rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十八条（节选）　质询案在未作出答复前，提案人要求撤回的，经主任会议同意，对该质询案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_38997af1f283_38 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_38997af1f283_38 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_38997af1f283_38 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_38997af1f283_38, and_assoc]
example : check_38997af1f283_38 true true true true = true := rfl
example : check_38997af1f283_38 false true true true = false := rfl
example : check_38997af1f283_38 true false true true = false := rfl
example : check_38997af1f283_38 true true false true = false := rfl
example : check_38997af1f283_38 true true true false = false := rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第四十五条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_38997af1f283_45 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_38997af1f283_45 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_38997af1f283_45 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_38997af1f283_45, and_assoc]
example : check_38997af1f283_45 true true true = true := rfl
example : check_38997af1f283_45 false true true = false := rfl
example : check_38997af1f283_45 true false true = false := rfl
example : check_38997af1f283_45 true true false = false := rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第六十五条（节选）　代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_84590a6880d3_65 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_84590a6880d3_65 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_84590a6880d3_65 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_84590a6880d3_65, and_assoc]
example : check_84590a6880d3_65 true true true = true := rfl
example : check_84590a6880d3_65 false true true = false := rfl
example : check_84590a6880d3_65 true false true = false := rfl
example : check_84590a6880d3_65 true true false = false := rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十七条（节选）　列入人大常委会会议议程的人事任免议案，在提请表决前，提请机关要求撤回的，经主任会议同意，对该任免议案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_6d0701d9bc1f_37 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_6d0701d9bc1f_37 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_6d0701d9bc1f_37 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_6d0701d9bc1f_37, and_assoc]
example : check_6d0701d9bc1f_37 true true true true = true := rfl
example : check_6d0701d9bc1f_37 false true true true = false := rfl
example : check_6d0701d9bc1f_37 true false true true = false := rfl
example : check_6d0701d9bc1f_37 true true false true = false := rfl
example : check_6d0701d9bc1f_37 true true true false = false := rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第四十条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_8ce4bcdbcd26_40 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_8ce4bcdbcd26_40 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_8ce4bcdbcd26_40 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_8ce4bcdbcd26_40, and_assoc]
example : check_8ce4bcdbcd26_40 true true true = true := rfl
example : check_8ce4bcdbcd26_40 false true true = false := rfl
example : check_8ce4bcdbcd26_40 true false true = false := rfl
example : check_8ce4bcdbcd26_40 true true false = false := rfl

end LocalLaw.Supplement
