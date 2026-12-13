import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六十四条（节选）　市人民代表大会代表在市人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_04048ecbfdd0_64 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_04048ecbfdd0_64 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_04048ecbfdd0_64 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_04048ecbfdd0_64, and_assoc]
example : check_04048ecbfdd0_64 true true true = true := rfl
example : check_04048ecbfdd0_64 false true true = false := rfl
example : check_04048ecbfdd0_64 true false true = false := rfl
example : check_04048ecbfdd0_64 true true false = false := rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十七条（节选）　市人民代表大会常务委员会的法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_3147a4f1ca12_57 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_3147a4f1ca12_57 (authorized matchingLaw sameRank : Bool) :
    check_3147a4f1ca12_57 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_3147a4f1ca12_57, and_assoc]
example : check_3147a4f1ca12_57 true true true = true := rfl
example : check_3147a4f1ca12_57 false true true = false := rfl
example : check_3147a4f1ca12_57 true false true = false := rfl
example : check_3147a4f1ca12_57 true true false = false := rfl

end LocalLaw.Supplement
