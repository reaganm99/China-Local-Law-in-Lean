import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十九条（节选）　列入常务委员会会议议程的议案、议案修正案，在交付表决前，提案人要求撤回的，经主任会议同意，并向常务委员会报告，会议对该议案、议案修正案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_b244498400a5_29 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_b244498400a5_29 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_b244498400a5_29 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_b244498400a5_29, and_assoc]
example : check_b244498400a5_29 true true true true = true := rfl
example : check_b244498400a5_29 false true true true = false := rfl
example : check_b244498400a5_29 true false true true = false := rfl
example : check_b244498400a5_29 true true false true = false := rfl
example : check_b244498400a5_29 true true true false = false := rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四十六条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_b244498400a5_46 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_b244498400a5_46 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_b244498400a5_46 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_b244498400a5_46, and_assoc]
example : check_b244498400a5_46 true true true = true := rfl
example : check_b244498400a5_46 false true true = false := rfl
example : check_b244498400a5_46 true false true = false := rfl
example : check_b244498400a5_46 true true false = false := rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四十九条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_b244498400a5_49 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_b244498400a5_49 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_b244498400a5_49 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_b244498400a5_49, and_assoc]
example : check_b244498400a5_49 true true true = true := rfl
example : check_b244498400a5_49 false true true = false := rfl
example : check_b244498400a5_49 true false true = false := rfl
example : check_b244498400a5_49 true true false = false := rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二十九条（节选）　列入会议议程的议案、议案修正案，在交付表决前，提案人要求撤回的，经主席团同意，会议对该议案、议案修正案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_716516e12e56_29 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_716516e12e56_29 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_716516e12e56_29 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_716516e12e56_29, and_assoc]
example : check_716516e12e56_29 true true true true = true := rfl
example : check_716516e12e56_29 false true true true = false := rfl
example : check_716516e12e56_29 true false true true = false := rfl
example : check_716516e12e56_29 true true false true = false := rfl
example : check_716516e12e56_29 true true true false = false := rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五十六条（节选）　代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_716516e12e56_56 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_716516e12e56_56 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_716516e12e56_56 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_716516e12e56_56, and_assoc]
example : check_716516e12e56_56 true true true = true := rfl
example : check_716516e12e56_56 false true true = false := rfl
example : check_716516e12e56_56 true false true = false := rfl
example : check_716516e12e56_56 true true false = false := rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第三十八条（节选）　交付省人民代表大会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定程序重新提出，由主席团决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_a9ef6a47ad76_38 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_a9ef6a47ad76_38 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_a9ef6a47ad76_38 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_a9ef6a47ad76_38, and_assoc]
example : check_a9ef6a47ad76_38 true true true = true := rfl
example : check_a9ef6a47ad76_38 false true true = false := rfl
example : check_a9ef6a47ad76_38 true false true = false := rfl
example : check_a9ef6a47ad76_38 true true false = false := rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六十六条（节选）　交付省人民代表大会常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该法规的，可以按照法定程序重新提出，由主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_a9ef6a47ad76_66 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_a9ef6a47ad76_66 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_a9ef6a47ad76_66 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_a9ef6a47ad76_66, and_assoc]
example : check_a9ef6a47ad76_66 true true true = true := rfl
example : check_a9ef6a47ad76_66 false true true = false := rfl
example : check_a9ef6a47ad76_66 true false true = false := rfl
example : check_a9ef6a47ad76_66 true true false = false := rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第九十五条（节选）　省人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_a9ef6a47ad76_95 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_a9ef6a47ad76_95 (authorized matchingLaw sameRank : Bool) :
    check_a9ef6a47ad76_95 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_a9ef6a47ad76_95, and_assoc]
example : check_a9ef6a47ad76_95 true true true = true := rfl
example : check_a9ef6a47ad76_95 false true true = false := rfl
example : check_a9ef6a47ad76_95 true false true = false := rfl
example : check_a9ef6a47ad76_95 true true false = false := rfl

end LocalLaw.Supplement
