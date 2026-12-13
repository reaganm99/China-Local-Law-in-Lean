import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第五条（节选）　乡、民族乡、镇人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_2469a33f4d6e_5 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_2469a33f4d6e_5 (c : Bool) (n : Nat) :
    check_2469a33f4d6e_5 c n = true ↔ c = true ∧ n = 5 := by simp [check_2469a33f4d6e_5]
example : check_2469a33f4d6e_5 true 5 = true := rfl
example : check_2469a33f4d6e_5 true 4 = false := rfl
example : check_2469a33f4d6e_5 false 5 = false := rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第四十一条（节选）　质询案在主任会议决定交受质询机关答复前，提议案人要求撤回的，经主任会议同意，质询即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_e4757f3902c2_41 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_e4757f3902c2_41 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_e4757f3902c2_41 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_e4757f3902c2_41, and_assoc]
example : check_e4757f3902c2_41 true true true true = true := rfl
example : check_e4757f3902c2_41 false true true true = false := rfl
example : check_e4757f3902c2_41 true false true true = false := rfl
example : check_e4757f3902c2_41 true true false true = false := rfl
example : check_e4757f3902c2_41 true true true false = false := rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第四十五条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_e4757f3902c2_45 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_e4757f3902c2_45 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_e4757f3902c2_45 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_e4757f3902c2_45, and_assoc]
example : check_e4757f3902c2_45 true true true = true := rfl
example : check_e4757f3902c2_45 false true true = false := rfl
example : check_e4757f3902c2_45 true false true = false := rfl
example : check_e4757f3902c2_45 true true false = false := rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第六十八条（节选）　代表在市人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_d51fe30272d4_68 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_d51fe30272d4_68 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_d51fe30272d4_68 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_d51fe30272d4_68, and_assoc]
example : check_d51fe30272d4_68 true true true = true := rfl
example : check_d51fe30272d4_68 false true true = false := rfl
example : check_d51fe30272d4_68 true false true = false := rfl
example : check_d51fe30272d4_68 true true false = false := rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第六十九条（节选）　市人民代表大会常务委员会通过的法规解释与法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_6e1533977beb_69 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_6e1533977beb_69 (authorized matchingLaw sameRank : Bool) :
    check_6e1533977beb_69 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_6e1533977beb_69, and_assoc]
example : check_6e1533977beb_69 true true true = true := rfl
example : check_6e1533977beb_69 false true true = false := rfl
example : check_6e1533977beb_69 true false true = false := rfl
example : check_6e1533977beb_69 true true false = false := rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十三条（节选）　代表在人民代表大会各种会议上的发言和表决不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_a75e051f3c19_43 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_a75e051f3c19_43 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_a75e051f3c19_43 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_a75e051f3c19_43, and_assoc]
example : check_a75e051f3c19_43 true true true = true := rfl
example : check_a75e051f3c19_43 false true true = false := rfl
example : check_a75e051f3c19_43 true false true = false := rfl
example : check_a75e051f3c19_43 true true false = false := rfl

end LocalLaw.Supplement
