import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六十七条（节选）　代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_f58f26040028_67 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_f58f26040028_67 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_f58f26040028_67 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_f58f26040028_67, and_assoc]
example : check_f58f26040028_67 true true true = true := rfl
example : check_f58f26040028_67 false true true = false := rfl
example : check_f58f26040028_67 true false true = false := rfl
example : check_f58f26040028_67 true true false = false := rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第八十四条（节选）　省人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_8f72b9c1c125_84 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_8f72b9c1c125_84 (authorized matchingLaw sameRank : Bool) :
    check_8f72b9c1c125_84 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_8f72b9c1c125_84, and_assoc]
example : check_8f72b9c1c125_84 true true true = true := rfl
example : check_8f72b9c1c125_84 false true true = false := rfl
example : check_8f72b9c1c125_84 true false true = false := rfl
example : check_8f72b9c1c125_84 true true false = false := rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三十一条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_f1c7849e8b92_31 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_f1c7849e8b92_31 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_f1c7849e8b92_31 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_f1c7849e8b92_31, and_assoc]
example : check_f1c7849e8b92_31 true true true = true := rfl
example : check_f1c7849e8b92_31 false true true = false := rfl
example : check_f1c7849e8b92_31 true false true = false := rfl
example : check_f1c7849e8b92_31 true true false = false := rfl

end LocalLaw.Supplement
