import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二十七条（节选）　乡、镇人民代表大会代表在人民代表大会会议上的发言和表决不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_645dd113abd4_27 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_645dd113abd4_27 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_645dd113abd4_27 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_645dd113abd4_27, and_assoc]
example : check_645dd113abd4_27 true true true = true := rfl
example : check_645dd113abd4_27 false true true = false := rfl
example : check_645dd113abd4_27 true false true = false := rfl
example : check_645dd113abd4_27 true true false = false := rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第六十四条（节选）　地方性法规解释同地方性法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_98337048664b_64 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_98337048664b_64 (authorized matchingLaw sameRank : Bool) :
    check_98337048664b_64 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_98337048664b_64, and_assoc]
example : check_98337048664b_64 true true true = true := rfl
example : check_98337048664b_64 false true true = false := rfl
example : check_98337048664b_64 true false true = false := rfl
example : check_98337048664b_64 true true false = false := rfl

end LocalLaw.Supplement
