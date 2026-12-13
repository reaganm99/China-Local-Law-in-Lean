import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第五十六条（节选）　交付省人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照法律、法规规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_a8dc95d80edd_56 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_a8dc95d80edd_56 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_a8dc95d80edd_56 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_a8dc95d80edd_56, and_assoc]
example : check_a8dc95d80edd_56 true true true = true := rfl
example : check_a8dc95d80edd_56 false true true = false := rfl
example : check_a8dc95d80edd_56 true false true = false := rfl
example : check_a8dc95d80edd_56 true true false = false := rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四十六条（节选）　常务委员会组成人员在常务委员会会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_4a0f2003a56d_46 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_4a0f2003a56d_46 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_4a0f2003a56d_46 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_4a0f2003a56d_46, and_assoc]
example : check_4a0f2003a56d_46 true true true = true := rfl
example : check_4a0f2003a56d_46 false true true = false := rfl
example : check_4a0f2003a56d_46 true false true = false := rfl
example : check_4a0f2003a56d_46 true true false = false := rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第五十条（节选）　交付表决的议案，有修正案的，先表决修正案。
修正案优先表决
-/
-- 对交付表决且有修正案的议案，核对两次表决的先后次序。
def check_4a0f2003a56d_50 (submitted hasAmendment amendmentVotedFirst : Bool) : Bool :=
  submitted && hasAmendment && amendmentVotedFirst
theorem rule_4a0f2003a56d_50 (submitted hasAmendment amendmentVotedFirst : Bool) :
    check_4a0f2003a56d_50 submitted hasAmendment amendmentVotedFirst = true ↔ submitted = true ∧ hasAmendment = true ∧ amendmentVotedFirst = true := by
  simp [check_4a0f2003a56d_50, and_assoc]
example : check_4a0f2003a56d_50 true true true = true := rfl
example : check_4a0f2003a56d_50 false true true = false := rfl
example : check_4a0f2003a56d_50 true false true = false := rfl
example : check_4a0f2003a56d_50 true true false = false := rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第六十一条（节选）　省人民代表大会代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_5c39907991c8_61 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_5c39907991c8_61 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_5c39907991c8_61 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_5c39907991c8_61, and_assoc]
example : check_5c39907991c8_61 true true true = true := rfl
example : check_5c39907991c8_61 false true true = false := rfl
example : check_5c39907991c8_61 true false true = false := rfl
example : check_5c39907991c8_61 true true false = false := rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二十九条（节选）　代表在人民代表大会及其常务委员会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_79188b42c64e_29 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_79188b42c64e_29 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_79188b42c64e_29 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_79188b42c64e_29, and_assoc]
example : check_79188b42c64e_29 true true true = true := rfl
example : check_79188b42c64e_29 false true true = false := rfl
example : check_79188b42c64e_29 true false true = false := rfl
example : check_79188b42c64e_29 true true false = false := rfl

end LocalLaw.Supplement
