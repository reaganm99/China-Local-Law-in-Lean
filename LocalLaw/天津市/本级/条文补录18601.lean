import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六十五条（节选）　市人民代表大会代表在市人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_afc2181346ad_65 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_afc2181346ad_65 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_afc2181346ad_65 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_afc2181346ad_65, and_assoc]
example : check_afc2181346ad_65 true true true = true := rfl
example : check_afc2181346ad_65 false true true = false := rfl
example : check_afc2181346ad_65 true false true = false := rfl
example : check_afc2181346ad_65 true true false = false := rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第四十八条（节选）　市人民代表大会常务委员会作出的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_2f5eb3d9452c_48 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_2f5eb3d9452c_48 (authorized matchingLaw sameRank : Bool) :
    check_2f5eb3d9452c_48 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_2f5eb3d9452c_48, and_assoc]
example : check_2f5eb3d9452c_48 true true true = true := rfl
example : check_2f5eb3d9452c_48 false true true = false := rfl
example : check_2f5eb3d9452c_48 true false true = false := rfl
example : check_2f5eb3d9452c_48 true true false = false := rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三十六条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_05ecc0f8c64e_36 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_05ecc0f8c64e_36 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_05ecc0f8c64e_36 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_05ecc0f8c64e_36, and_assoc]
example : check_05ecc0f8c64e_36 true true true = true := rfl
example : check_05ecc0f8c64e_36 false true true = false := rfl
example : check_05ecc0f8c64e_36 true false true = false := rfl
example : check_05ecc0f8c64e_36 true true false = false := rfl

end LocalLaw.Supplement
