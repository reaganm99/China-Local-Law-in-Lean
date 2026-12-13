import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第三十八条（节选）　质询案在未作答复前，提质询案的常务委员会组成人员要求撤回的，经主任会议同意，对该质询案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_aff1184042ef_38 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_aff1184042ef_38 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_aff1184042ef_38 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_aff1184042ef_38, and_assoc]
example : check_aff1184042ef_38 true true true true = true := rfl
example : check_aff1184042ef_38 false true true true = false := rfl
example : check_aff1184042ef_38 true false true true = false := rfl
example : check_aff1184042ef_38 true true false true = false := rfl
example : check_aff1184042ef_38 true true true false = false := rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第四十三条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_aff1184042ef_43 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_aff1184042ef_43 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_aff1184042ef_43 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_aff1184042ef_43, and_assoc]
example : check_aff1184042ef_43 true true true = true := rfl
example : check_aff1184042ef_43 false true true = false := rfl
example : check_aff1184042ef_43 true false true = false := rfl
example : check_aff1184042ef_43 true true false = false := rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十六条（节选）　质询案在答复前，提出质询案的代表团或者代表要求撤回的，经主席团同意，该质询案即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_86c365e18969_56 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_86c365e18969_56 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_86c365e18969_56 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_86c365e18969_56, and_assoc]
example : check_86c365e18969_56 true true true true = true := rfl
example : check_86c365e18969_56 false true true true = false := rfl
example : check_86c365e18969_56 true false true true = false := rfl
example : check_86c365e18969_56 true true false true = false := rfl
example : check_86c365e18969_56 true true true false = false := rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第六十一条（节选）　代表在自治区人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_86c365e18969_61 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_86c365e18969_61 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_86c365e18969_61 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_86c365e18969_61, and_assoc]
example : check_86c365e18969_61 true true true = true := rfl
example : check_86c365e18969_61 false true true = false := rfl
example : check_86c365e18969_61 true false true = false := rfl
example : check_86c365e18969_61 true true false = false := rfl

end LocalLaw.Supplement
