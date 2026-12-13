import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第五十七条（节选）　代表在市人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_e0cec71978f7_57 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_e0cec71978f7_57 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_e0cec71978f7_57 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_e0cec71978f7_57, and_assoc]
example : check_e0cec71978f7_57 true true true = true := rfl
example : check_e0cec71978f7_57 false true true = false := rfl
example : check_e0cec71978f7_57 true false true = false := rfl
example : check_e0cec71978f7_57 true true false = false := rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第四十八条（节选）　经常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本章规定的程序重新提出。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_6a70113aa015_48 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_6a70113aa015_48 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_6a70113aa015_48 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_6a70113aa015_48, and_assoc]
example : check_6a70113aa015_48 true true true = true := rfl
example : check_6a70113aa015_48 false true true = false := rfl
example : check_6a70113aa015_48 true false true = false := rfl
example : check_6a70113aa015_48 true true false = false := rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五十三条（节选）　常务委员会的地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_6a70113aa015_53 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_6a70113aa015_53 (authorized matchingLaw sameRank : Bool) :
    check_6a70113aa015_53 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_6a70113aa015_53, and_assoc]
example : check_6a70113aa015_53 true true true = true := rfl
example : check_6a70113aa015_53 false true true = false := rfl
example : check_6a70113aa015_53 true false true = false := rfl
example : check_6a70113aa015_53 true true false = false := rfl

end LocalLaw.Supplement
