import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第五十一条（节选）　市人民代表大会代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_f5f90def05f0_51 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_f5f90def05f0_51 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_f5f90def05f0_51 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_f5f90def05f0_51, and_assoc]
example : check_f5f90def05f0_51 true true true = true := rfl
example : check_f5f90def05f0_51 false true true = false := rfl
example : check_f5f90def05f0_51 true false true = false := rfl
example : check_f5f90def05f0_51 true true false = false := rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十条（节选）　交付市人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_e18200e5f990_60 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_e18200e5f990_60 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_e18200e5f990_60 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_e18200e5f990_60, and_assoc]
example : check_e18200e5f990_60 true true true = true := rfl
example : check_e18200e5f990_60 false true true = false := rfl
example : check_e18200e5f990_60 true false true = false := rfl
example : check_e18200e5f990_60 true true false = false := rfl

end LocalLaw.Supplement
