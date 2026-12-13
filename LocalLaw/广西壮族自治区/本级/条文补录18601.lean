import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第八条（节选）　乡、民族乡、镇人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_d4a1151fe19d_8 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_d4a1151fe19d_8 (c : Bool) (n : Nat) :
    check_d4a1151fe19d_8 c n = true ↔ c = true ∧ n = 5 := by simp [check_d4a1151fe19d_8]
example : check_d4a1151fe19d_8 true 5 = true := rfl
example : check_d4a1151fe19d_8 true 4 = false := rfl
example : check_d4a1151fe19d_8 false 5 = false := rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第十九条（节选）　列入自治区人民代表大会会议议程的代表议案，在交付大会表决前，提案人要求撤回的，经大会主席团同意，会议对该代表议案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_e269e9779c04_19 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_e269e9779c04_19 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_e269e9779c04_19 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_e269e9779c04_19, and_assoc]
example : check_e269e9779c04_19 true true true true = true := rfl
example : check_e269e9779c04_19 false true true true = false := rfl
example : check_e269e9779c04_19 true false true true = false := rfl
example : check_e269e9779c04_19 true true false true = false := rfl
example : check_e269e9779c04_19 true true true false = false := rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十八条（节选）　列入常委会会议议程的质询案，在受质询机关作出答复前，提质询案的常委会组成人员要求撤回的，经主任会议同意，并向常委会全体会议报告，对该质询案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_20a0ab9dc7a3_48 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_20a0ab9dc7a3_48 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_20a0ab9dc7a3_48 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_20a0ab9dc7a3_48, and_assoc]
example : check_20a0ab9dc7a3_48 true true true true = true := rfl
example : check_20a0ab9dc7a3_48 false true true true = false := rfl
example : check_20a0ab9dc7a3_48 true false true true = false := rfl
example : check_20a0ab9dc7a3_48 true true false true = false := rfl
example : check_20a0ab9dc7a3_48 true true true false = false := rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十九条（节选）　常委会组成人员在常委会会议上的发言和表决不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_20a0ab9dc7a3_49 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_20a0ab9dc7a3_49 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_20a0ab9dc7a3_49 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_20a0ab9dc7a3_49, and_assoc]
example : check_20a0ab9dc7a3_49 true true true = true := rfl
example : check_20a0ab9dc7a3_49 false true true = false := rfl
example : check_20a0ab9dc7a3_49 true false true = false := rfl
example : check_20a0ab9dc7a3_49 true true false = false := rfl

end LocalLaw.Supplement
