import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第八条（节选）　乡镇人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_3763467d367c_8 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_3763467d367c_8 (c : Bool) (n : Nat) :
    check_3763467d367c_8 c n = true ↔ c = true ∧ n = 5 := by simp [check_3763467d367c_8]
example : check_3763467d367c_8 true 5 = true := rfl
example : check_3763467d367c_8 true 4 = false := rfl
example : check_3763467d367c_8 false 5 = false := rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三十九条（节选）　乡镇人民代表大会代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_3763467d367c_39 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_3763467d367c_39 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_3763467d367c_39 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_3763467d367c_39, and_assoc]
example : check_3763467d367c_39 true true true = true := rfl
example : check_3763467d367c_39 false true true = false := rfl
example : check_3763467d367c_39 true false true = false := rfl
example : check_3763467d367c_39 true true false = false := rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十七条（节选）　质询案未作出答复前，提案人要求撤回的，经主任会议同意，该质询案即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_03894ebd38e9_37 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_03894ebd38e9_37 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_03894ebd38e9_37 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_03894ebd38e9_37, and_assoc]
example : check_03894ebd38e9_37 true true true true = true := rfl
example : check_03894ebd38e9_37 false true true true = false := rfl
example : check_03894ebd38e9_37 true false true true = false := rfl
example : check_03894ebd38e9_37 true true false true = false := rfl
example : check_03894ebd38e9_37 true true true false = false := rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十八条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_03894ebd38e9_38 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_03894ebd38e9_38 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_03894ebd38e9_38 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_03894ebd38e9_38, and_assoc]
example : check_03894ebd38e9_38 true true true = true := rfl
example : check_03894ebd38e9_38 false true true = false := rfl
example : check_03894ebd38e9_38 true false true = false := rfl
example : check_03894ebd38e9_38 true true false = false := rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十二条（节选）　交付省人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该法规的，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_f96c7ddec92d_72 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_f96c7ddec92d_72 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_f96c7ddec92d_72 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_f96c7ddec92d_72, and_assoc]
example : check_f96c7ddec92d_72 true true true = true := rfl
example : check_f96c7ddec92d_72 false true true = false := rfl
example : check_f96c7ddec92d_72 true false true = false := rfl
example : check_f96c7ddec92d_72 true true false = false := rfl

end LocalLaw.Supplement
