import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第五十三条（节选）　省人民代表大会代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_af71b7de1f3a_53 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_af71b7de1f3a_53 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_af71b7de1f3a_53 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_af71b7de1f3a_53, and_assoc]
example : check_af71b7de1f3a_53 true true true = true := rfl
example : check_af71b7de1f3a_53 false true true = false := rfl
example : check_af71b7de1f3a_53 true false true = false := rfl
example : check_af71b7de1f3a_53 true true false = false := rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第五十四条（节选）　省人民代表大会或其常务委员会表决未通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_fc8a9b27dd84_54 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_fc8a9b27dd84_54 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_fc8a9b27dd84_54 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_fc8a9b27dd84_54, and_assoc]
example : check_fc8a9b27dd84_54 true true true = true := rfl
example : check_fc8a9b27dd84_54 false true true = false := rfl
example : check_fc8a9b27dd84_54 true false true = false := rfl
example : check_fc8a9b27dd84_54 true true false = false := rfl

end LocalLaw.Supplement
