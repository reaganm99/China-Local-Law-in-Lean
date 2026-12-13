import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二十四条（节选）　乡镇人民代表大会代表在本级人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_f76d631a3164_24 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_f76d631a3164_24 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_f76d631a3164_24 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_f76d631a3164_24, and_assoc]
example : check_f76d631a3164_24 true true true = true := rfl
example : check_f76d631a3164_24 false true true = false := rfl
example : check_f76d631a3164_24 true false true = false := rfl
example : check_f76d631a3164_24 true true false = false := rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三十一条（节选）　列入常务委员会会议的质询案，在未作出答复前，提质询案的常务委员会组成人员要求撤回的，经常务委员会主任会议同意，质询即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_0328901fc30f_31 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_0328901fc30f_31 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_0328901fc30f_31 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_0328901fc30f_31, and_assoc]
example : check_0328901fc30f_31 true true true true = true := rfl
example : check_0328901fc30f_31 false true true true = false := rfl
example : check_0328901fc30f_31 true false true true = false := rfl
example : check_0328901fc30f_31 true true false true = false := rfl
example : check_0328901fc30f_31 true true true false = false := rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三十三条（节选）　常务委员会组成人员在常务委员会各种会议上的发言和表决不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_0328901fc30f_33 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_0328901fc30f_33 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_0328901fc30f_33 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_0328901fc30f_33, and_assoc]
example : check_0328901fc30f_33 true true true = true := rfl
example : check_0328901fc30f_33 false true true = false := rfl
example : check_0328901fc30f_33 true false true = false := rfl
example : check_0328901fc30f_33 true true false = false := rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三十六条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_0328901fc30f_36 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_0328901fc30f_36 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_0328901fc30f_36 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_0328901fc30f_36, and_assoc]
example : check_0328901fc30f_36 true true true = true := rfl
example : check_0328901fc30f_36 false true true = false := rfl
example : check_0328901fc30f_36 true false true = false := rfl
example : check_0328901fc30f_36 true true false = false := rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第六十六条（节选）　省人民代表大会代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_54d1c01650ec_66 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_54d1c01650ec_66 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_54d1c01650ec_66 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_54d1c01650ec_66, and_assoc]
example : check_54d1c01650ec_66 true true true = true := rfl
example : check_54d1c01650ec_66 false true true = false := rfl
example : check_54d1c01650ec_66 true false true = false := rfl
example : check_54d1c01650ec_66 true true false = false := rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十八条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_23bea56af515_38 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_23bea56af515_38 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_23bea56af515_38 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_23bea56af515_38, and_assoc]
example : check_23bea56af515_38 true true true = true := rfl
example : check_23bea56af515_38 false true true = false := rfl
example : check_23bea56af515_38 true false true = false := rfl
example : check_23bea56af515_38 true true false = false := rfl

end LocalLaw.Supplement
