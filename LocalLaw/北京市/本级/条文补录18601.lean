import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第九条（节选）　乡、民族乡、镇人民代表大会每届任期五年。
地方会议名义任期
-/
-- 仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。
def check_e99c62bae113_9 (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_e99c62bae113_9 (c : Bool) (n : Nat) :
    check_e99c62bae113_9 c n = true ↔ c = true ∧ n = 5 := by simp [check_e99c62bae113_9]
example : check_e99c62bae113_9 true 5 = true := rfl
example : check_e99c62bae113_9 true 4 = false := rfl
example : check_e99c62bae113_9 false 5 = false := rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十五条（节选）　乡、民族乡、镇人民代表大会代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_e99c62bae113_45 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_e99c62bae113_45 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_e99c62bae113_45 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_e99c62bae113_45, and_assoc]
example : check_e99c62bae113_45 true true true = true := rfl
example : check_e99c62bae113_45 false true true = false := rfl
example : check_e99c62bae113_45 true false true = false := rfl
example : check_e99c62bae113_45 true true false = false := rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第四十六条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_69b9fa6a7fff_46 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_69b9fa6a7fff_46 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_69b9fa6a7fff_46 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_69b9fa6a7fff_46, and_assoc]
example : check_69b9fa6a7fff_46 true true true = true := rfl
example : check_69b9fa6a7fff_46 false true true = false := rfl
example : check_69b9fa6a7fff_46 true false true = false := rfl
example : check_69b9fa6a7fff_46 true true false = false := rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第五十九条（节选）　市人民代表大会代表在市人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_0c0e9e376f6f_59 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_0c0e9e376f6f_59 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_0c0e9e376f6f_59 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_0c0e9e376f6f_59, and_assoc]
example : check_0c0e9e376f6f_59 true true true = true := rfl
example : check_0c0e9e376f6f_59 false true true = false := rfl
example : check_0c0e9e376f6f_59 true false true = false := rfl
example : check_0c0e9e376f6f_59 true true false = false := rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第五十九条（节选）　市人民代表大会常务委员会的法规解释同法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_8d2ac0144783_59 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_8d2ac0144783_59 (authorized matchingLaw sameRank : Bool) :
    check_8d2ac0144783_59 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_8d2ac0144783_59, and_assoc]
example : check_8d2ac0144783_59 true true true = true := rfl
example : check_8d2ac0144783_59 false true true = false := rfl
example : check_8d2ac0144783_59 true false true = false := rfl
example : check_8d2ac0144783_59 true true false = false := rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第六十三条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_8d2ac0144783_63 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_8d2ac0144783_63 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_8d2ac0144783_63 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_8d2ac0144783_63, and_assoc]
example : check_8d2ac0144783_63 true true true = true := rfl
example : check_8d2ac0144783_63 false true true = false := rfl
example : check_8d2ac0144783_63 true false true = false := rfl
example : check_8d2ac0144783_63 true true false = false := rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第三十五条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_c2c574d595ee_35 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_c2c574d595ee_35 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_c2c574d595ee_35 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_c2c574d595ee_35, and_assoc]
example : check_c2c574d595ee_35 true true true = true := rfl
example : check_c2c574d595ee_35 false true true = false := rfl
example : check_c2c574d595ee_35 true false true = false := rfl
example : check_c2c574d595ee_35 true true false = false := rfl

end LocalLaw.Supplement
