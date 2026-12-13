import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三条（节选）　乡镇人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_c2c6ff74b783_3 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_c2c6ff74b783_3 (c : Bool) (n : Nat) :
    check_c2c6ff74b783_3 c n = true ↔ c = true ∧ n = 5 := by simp [check_c2c6ff74b783_3]
example : check_c2c6ff74b783_3 true 5 = true := rfl
example : check_c2c6ff74b783_3 true 4 = false := rfl
example : check_c2c6ff74b783_3 false 5 = false := rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第六十六条（节选）　法规解释同法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_f6f074ff7291_66 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_f6f074ff7291_66 (authorized matchingLaw sameRank : Bool) :
    check_f6f074ff7291_66 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_f6f074ff7291_66, and_assoc]
example : check_f6f074ff7291_66 true true true = true := rfl
example : check_f6f074ff7291_66 false true true = false := rfl
example : check_f6f074ff7291_66 true false true = false := rfl
example : check_f6f074ff7291_66 true true false = false := rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十二条（节选）　交付省人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_f6f074ff7291_82 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_f6f074ff7291_82 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_f6f074ff7291_82 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_f6f074ff7291_82, and_assoc]
example : check_f6f074ff7291_82 true true true = true := rfl
example : check_f6f074ff7291_82 false true true = false := rfl
example : check_f6f074ff7291_82 true false true = false := rfl
example : check_f6f074ff7291_82 true true false = false := rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二十七条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_2ae63ddb6c9a_27 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_2ae63ddb6c9a_27 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_2ae63ddb6c9a_27 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_2ae63ddb6c9a_27, and_assoc]
example : check_2ae63ddb6c9a_27 true true true = true := rfl
example : check_2ae63ddb6c9a_27 false true true = false := rfl
example : check_2ae63ddb6c9a_27 true false true = false := rfl
example : check_2ae63ddb6c9a_27 true true false = false := rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十九条（节选）　质询案在受质询机关答复前，提质询案人要求撤回的，经主席团同意，对该质询案的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_718df954bca4_69 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_718df954bca4_69 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_718df954bca4_69 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_718df954bca4_69, and_assoc]
example : check_718df954bca4_69 true true true true = true := rfl
example : check_718df954bca4_69 false true true true = false := rfl
example : check_718df954bca4_69 true false true true = false := rfl
example : check_718df954bca4_69 true true false true = false := rfl
example : check_718df954bca4_69 true true true false = false := rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第七十五条（节选）　代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_718df954bca4_75 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_718df954bca4_75 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_718df954bca4_75 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_718df954bca4_75, and_assoc]
example : check_718df954bca4_75 true true true = true := rfl
example : check_718df954bca4_75 false true true = false := rfl
example : check_718df954bca4_75 true false true = false := rfl
example : check_718df954bca4_75 true true false = false := rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二十六条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_18ed021294cb_26 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_18ed021294cb_26 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_18ed021294cb_26 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_18ed021294cb_26, and_assoc]
example : check_18ed021294cb_26 true true true = true := rfl
example : check_18ed021294cb_26 false true true = false := rfl
example : check_18ed021294cb_26 true false true = false := rfl
example : check_18ed021294cb_26 true true false = false := rfl

end LocalLaw.Supplement
