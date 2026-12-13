import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
原文节选
第十四条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_b80d1f16d747_14 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_b80d1f16d747_14 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_b80d1f16d747_14 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_b80d1f16d747_14, and_assoc]
example : check_b80d1f16d747_14 true true true = true := rfl
example : check_b80d1f16d747_14 false true true = false := rfl
example : check_b80d1f16d747_14 true false true = false := rfl
example : check_b80d1f16d747_14 true true false = false := rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第四十四条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_8e9648ee3ad4_44 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_8e9648ee3ad4_44 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_8e9648ee3ad4_44 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_8e9648ee3ad4_44, and_assoc]
example : check_8e9648ee3ad4_44 true true true = true := rfl
example : check_8e9648ee3ad4_44 false true true = false := rfl
example : check_8e9648ee3ad4_44 true false true = false := rfl
example : check_8e9648ee3ad4_44 true true false = false := rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第六十一条（节选）　质询案在作出答复前，提质询案的代表要求撤回的，经主席团同意，对该质询案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_98c09cfc92aa_61 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_98c09cfc92aa_61 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_98c09cfc92aa_61 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_98c09cfc92aa_61, and_assoc]
example : check_98c09cfc92aa_61 true true true true = true := rfl
example : check_98c09cfc92aa_61 false true true true = false := rfl
example : check_98c09cfc92aa_61 true false true true = false := rfl
example : check_98c09cfc92aa_61 true true false true = false := rfl
example : check_98c09cfc92aa_61 true true true false = false := rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第六十九条（节选）　省人民代表大会代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_98c09cfc92aa_69 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_98c09cfc92aa_69 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_98c09cfc92aa_69 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_98c09cfc92aa_69, and_assoc]
example : check_98c09cfc92aa_69 true true true = true := rfl
example : check_98c09cfc92aa_69 false true true = false := rfl
example : check_98c09cfc92aa_69 true false true = false := rfl
example : check_98c09cfc92aa_69 true true false = false := rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三十三条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_e614d2d8eabb_33 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_e614d2d8eabb_33 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_e614d2d8eabb_33 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_e614d2d8eabb_33, and_assoc]
example : check_e614d2d8eabb_33 true true true = true := rfl
example : check_e614d2d8eabb_33 false true true = false := rfl
example : check_e614d2d8eabb_33 true false true = false := rfl
example : check_e614d2d8eabb_33 true true false = false := rfl

end LocalLaw.Supplement
