import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第四十条（节选）　乡、民族乡、镇人民代表大会代表在本级人民代表大会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_9b97a36c3f65_40 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_9b97a36c3f65_40 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_9b97a36c3f65_40 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_9b97a36c3f65_40, and_assoc]
example : check_9b97a36c3f65_40 true true true = true := rfl
example : check_9b97a36c3f65_40 false true true = false := rfl
example : check_9b97a36c3f65_40 true false true = false := rfl
example : check_9b97a36c3f65_40 true true false = false := rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第二十六条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_07c7abefa00e_26 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_07c7abefa00e_26 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_07c7abefa00e_26 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_07c7abefa00e_26, and_assoc]
example : check_07c7abefa00e_26 true true true = true := rfl
example : check_07c7abefa00e_26 false true true = false := rfl
example : check_07c7abefa00e_26 true false true = false := rfl
example : check_07c7abefa00e_26 true true false = false := rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四十五条（节选）　质询案在被质询机关未作出答复前，提质询案的常务委员会组成人员要求撤回的，经主任会议同意，该质询案即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_e2000a668a9f_45 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_e2000a668a9f_45 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_e2000a668a9f_45 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_e2000a668a9f_45, and_assoc]
example : check_e2000a668a9f_45 true true true true = true := rfl
example : check_e2000a668a9f_45 false true true true = false := rfl
example : check_e2000a668a9f_45 true false true true = false := rfl
example : check_e2000a668a9f_45 true true false true = false := rfl
example : check_e2000a668a9f_45 true true true false = false := rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六十条（节选）　代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_b84ce2eb02a2_60 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_b84ce2eb02a2_60 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_b84ce2eb02a2_60 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_b84ce2eb02a2_60, and_assoc]
example : check_b84ce2eb02a2_60 true true true = true := rfl
example : check_b84ce2eb02a2_60 false true true = false := rfl
example : check_b84ce2eb02a2_60 true false true = false := rfl
example : check_b84ce2eb02a2_60 true true false = false := rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第十一条（节选）　列入会议议程的代表议案，在交付大会表决前，提议案的过半数代表要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_19b73bc83fbb_11 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_19b73bc83fbb_11 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_19b73bc83fbb_11 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_19b73bc83fbb_11, and_assoc]
example : check_19b73bc83fbb_11 true true true true = true := rfl
example : check_19b73bc83fbb_11 false true true true = false := rfl
example : check_19b73bc83fbb_11 true false true true = false := rfl
example : check_19b73bc83fbb_11 true true false true = false := rfl
example : check_19b73bc83fbb_11 true true true false = false := rfl

end LocalLaw.Supplement
