import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第七十三条（节选）　交付自治区人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规的，可以按照本条例规定的程序重新提出，由主席团或者常务委员会主任会议决定是否列入以后的会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_da16ed88b4cb_73 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_da16ed88b4cb_73 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_da16ed88b4cb_73 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_da16ed88b4cb_73, and_assoc]
example : check_da16ed88b4cb_73 true true true = true := rfl
example : check_da16ed88b4cb_73 false true true = false := rfl
example : check_da16ed88b4cb_73 true false true = false := rfl
example : check_da16ed88b4cb_73 true true false = false := rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三十三条（节选）　常务委员会组成人员在常务委员会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_3f6593e7d9cb_33 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_3f6593e7d9cb_33 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_3f6593e7d9cb_33 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_3f6593e7d9cb_33, and_assoc]
example : check_3f6593e7d9cb_33 true true true = true := rfl
example : check_3f6593e7d9cb_33 false true true = false := rfl
example : check_3f6593e7d9cb_33 true false true = false := rfl
example : check_3f6593e7d9cb_33 true true false = false := rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十六条（节选）　质询案在受质询机关作出答复以前，提质询案的常务委员会组成人员要求撤回的，经主任会议同意，对该质询案的答复即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_b034799a37f9_36 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_b034799a37f9_36 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_b034799a37f9_36 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_b034799a37f9_36, and_assoc]
example : check_b034799a37f9_36 true true true true = true := rfl
example : check_b034799a37f9_36 false true true true = false := rfl
example : check_b034799a37f9_36 true false true true = false := rfl
example : check_b034799a37f9_36 true true false true = false := rfl
example : check_b034799a37f9_36 true true true false = false := rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十九条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_b034799a37f9_39 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_b034799a37f9_39 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_b034799a37f9_39 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_b034799a37f9_39, and_assoc]
example : check_b034799a37f9_39 true true true = true := rfl
example : check_b034799a37f9_39 false true true = false := rfl
example : check_b034799a37f9_39 true false true = false := rfl
example : check_b034799a37f9_39 true true false = false := rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第四十二条（节选）　常务委员会组成人员在常务委员会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_b034799a37f9_42 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_b034799a37f9_42 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_b034799a37f9_42 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_b034799a37f9_42, and_assoc]
example : check_b034799a37f9_42 true true true = true := rfl
example : check_b034799a37f9_42 false true true = false := rfl
example : check_b034799a37f9_42 true false true = false := rfl
example : check_b034799a37f9_42 true true false = false := rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第七十五条（节选）　自治区人民代表大会代表在自治区人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_f3c0ede61e6b_75 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_f3c0ede61e6b_75 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_f3c0ede61e6b_75 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_f3c0ede61e6b_75, and_assoc]
example : check_f3c0ede61e6b_75 true true true = true := rfl
example : check_f3c0ede61e6b_75 false true true = false := rfl
example : check_f3c0ede61e6b_75 true false true = false := rfl
example : check_f3c0ede61e6b_75 true true false = false := rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第四十条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_527de15b9cc5_40 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_527de15b9cc5_40 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_527de15b9cc5_40 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_527de15b9cc5_40, and_assoc]
example : check_527de15b9cc5_40 true true true = true := rfl
example : check_527de15b9cc5_40 false true true = false := rfl
example : check_527de15b9cc5_40 true false true = false := rfl
example : check_527de15b9cc5_40 true true false = false := rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第十九条（节选）　列入常务委员会会议的议案，在交付表决前，提议案的机关或者提议案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_875b7914b391_19 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_875b7914b391_19 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_875b7914b391_19 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_875b7914b391_19, and_assoc]
example : check_875b7914b391_19 true true true true = true := rfl
example : check_875b7914b391_19 false true true true = false := rfl
example : check_875b7914b391_19 true false true true = false := rfl
example : check_875b7914b391_19 true true false true = false := rfl
example : check_875b7914b391_19 true true true false = false := rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第三十四条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_875b7914b391_34 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_875b7914b391_34 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_875b7914b391_34 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_875b7914b391_34, and_assoc]
example : check_875b7914b391_34 true true true = true := rfl
example : check_875b7914b391_34 false true true = false := rfl
example : check_875b7914b391_34 true false true = false := rfl
example : check_875b7914b391_34 true true false = false := rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十七条（节选）　质询案在受质询机关答复以前，提出质询案的代表要求撤回的，经主席团同意，该质询案即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_b0bcb7d13d80_47 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_b0bcb7d13d80_47 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_b0bcb7d13d80_47 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_b0bcb7d13d80_47, and_assoc]
example : check_b0bcb7d13d80_47 true true true true = true := rfl
example : check_b0bcb7d13d80_47 false true true true = false := rfl
example : check_b0bcb7d13d80_47 true false true true = false := rfl
example : check_b0bcb7d13d80_47 true true false true = false := rfl
example : check_b0bcb7d13d80_47 true true true false = false := rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第五十三条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_b0bcb7d13d80_53 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_b0bcb7d13d80_53 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_b0bcb7d13d80_53 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_b0bcb7d13d80_53, and_assoc]
example : check_b0bcb7d13d80_53 true true true = true := rfl
example : check_b0bcb7d13d80_53 false true true = false := rfl
example : check_b0bcb7d13d80_53 true false true = false := rfl
example : check_b0bcb7d13d80_53 true true false = false := rfl

end LocalLaw.Supplement
