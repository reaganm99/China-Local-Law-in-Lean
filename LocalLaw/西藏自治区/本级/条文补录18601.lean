import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第五十四条（节选）　自治区人民代表大会代表在自治区人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_e0f536742ce6_54 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_e0f536742ce6_54 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_e0f536742ce6_54 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_e0f536742ce6_54, and_assoc]
example : check_e0f536742ce6_54 true true true = true := rfl
example : check_e0f536742ce6_54 false true true = false := rfl
example : check_e0f536742ce6_54 true false true = false := rfl
example : check_e0f536742ce6_54 true true false = false := rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十八条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_0dd80e945d31_18 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_0dd80e945d31_18 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_0dd80e945d31_18 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_0dd80e945d31_18, and_assoc]
example : check_0dd80e945d31_18 true true true = true := rfl
example : check_0dd80e945d31_18 false true true = false := rfl
example : check_0dd80e945d31_18 true false true = false := rfl
example : check_0dd80e945d31_18 true true false = false := rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第五十条（节选）　自治区人民代表大会常务委员会会议表决未获得通过的法规案，提案人认为必须制定该法规的，可以按照法定程序重新提出，由主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_53969ad9ee78_50 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_53969ad9ee78_50 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_53969ad9ee78_50 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_53969ad9ee78_50, and_assoc]
example : check_53969ad9ee78_50 true true true = true := rfl
example : check_53969ad9ee78_50 false true true = false := rfl
example : check_53969ad9ee78_50 true false true = false := rfl
example : check_53969ad9ee78_50 true true false = false := rfl

end LocalLaw.Supplement
