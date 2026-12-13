import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第六十一条（节选）　代表在省人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_294b2a91c307_61 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_294b2a91c307_61 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_294b2a91c307_61 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_294b2a91c307_61, and_assoc]
example : check_294b2a91c307_61 true true true = true := rfl
example : check_294b2a91c307_61 false true true = false := rfl
example : check_294b2a91c307_61 true false true = false := rfl
example : check_294b2a91c307_61 true true false = false := rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第二十三条（节选）　交付省人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_b6c8d2f959a6_23 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_b6c8d2f959a6_23 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_b6c8d2f959a6_23 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_b6c8d2f959a6_23, and_assoc]
example : check_b6c8d2f959a6_23 true true true = true := rfl
example : check_b6c8d2f959a6_23 false true true = false := rfl
example : check_b6c8d2f959a6_23 true false true = false := rfl
example : check_b6c8d2f959a6_23 true true false = false := rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第二十八条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_082aca1a2496_28 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_082aca1a2496_28 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_082aca1a2496_28 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_082aca1a2496_28, and_assoc]
example : check_082aca1a2496_28 true true true = true := rfl
example : check_082aca1a2496_28 false true true = false := rfl
example : check_082aca1a2496_28 true false true = false := rfl
example : check_082aca1a2496_28 true true false = false := rfl

end LocalLaw.Supplement
