import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第六十一条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该法规的，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_f499fe853f4c_61 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_f499fe853f4c_61 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_f499fe853f4c_61 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_f499fe853f4c_61, and_assoc]
example : check_f499fe853f4c_61 true true true = true := rfl
example : check_f499fe853f4c_61 false true true = false := rfl
example : check_f499fe853f4c_61 true false true = false := rfl
example : check_f499fe853f4c_61 true true false = false := rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第三十五条（节选）　质询案未作出答复前，提案人要求撤回的，经主任会议同意，该质询案即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_5c7e6830570b_35 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_5c7e6830570b_35 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_5c7e6830570b_35 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_5c7e6830570b_35, and_assoc]
example : check_5c7e6830570b_35 true true true true = true := rfl
example : check_5c7e6830570b_35 false true true true = false := rfl
example : check_5c7e6830570b_35 true false true true = false := rfl
example : check_5c7e6830570b_35 true true false true = false := rfl
example : check_5c7e6830570b_35 true true true false = false := rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第三十六条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_5c7e6830570b_36 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_5c7e6830570b_36 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_5c7e6830570b_36 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_5c7e6830570b_36, and_assoc]
example : check_5c7e6830570b_36 true true true = true := rfl
example : check_5c7e6830570b_36 false true true = false := rfl
example : check_5c7e6830570b_36 true false true = false := rfl
example : check_5c7e6830570b_36 true true false = false := rfl

end LocalLaw.Supplement
