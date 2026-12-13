import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第四十八条（节选）　交付常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主任会议决定是否列入会议议程。
未通过议案重新提出
-/
-- 核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。
def check_9a18f0e06cd7_48 (failedVote proposerFindsNecessary prescribedProcedure : Bool) : Bool :=
  failedVote && proposerFindsNecessary && prescribedProcedure
theorem rule_9a18f0e06cd7_48 (failedVote proposerFindsNecessary prescribedProcedure : Bool) :
    check_9a18f0e06cd7_48 failedVote proposerFindsNecessary prescribedProcedure = true ↔ failedVote = true ∧ proposerFindsNecessary = true ∧ prescribedProcedure = true := by
  simp [check_9a18f0e06cd7_48, and_assoc]
example : check_9a18f0e06cd7_48 true true true = true := rfl
example : check_9a18f0e06cd7_48 false true true = false := rfl
example : check_9a18f0e06cd7_48 true false true = false := rfl
example : check_9a18f0e06cd7_48 true true false = false := rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第五十五条（节选）　市人民代表大会常务委员会的法规解释同法规具有同等效力。
地方解释的效力层级
-/
-- 本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。
def check_9a18f0e06cd7_55 (authorized matchingLaw sameRank : Bool) : Bool :=
  authorized && matchingLaw && sameRank
theorem rule_9a18f0e06cd7_55 (authorized matchingLaw sameRank : Bool) :
    check_9a18f0e06cd7_55 authorized matchingLaw sameRank = true ↔ authorized = true ∧ matchingLaw = true ∧ sameRank = true := by
  simp [check_9a18f0e06cd7_55, and_assoc]
example : check_9a18f0e06cd7_55 true true true = true := rfl
example : check_9a18f0e06cd7_55 false true true = false := rfl
example : check_9a18f0e06cd7_55 true false true = false := rfl
example : check_9a18f0e06cd7_55 true true false = false := rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二十条（节选）　列入市人大常委会会议议程的任免议案或者任免报告，在交付表决前，提名机关要求撤回的，经主任会议同意，对该任免议案或者任免报告的审议即行终止。
撤回后终止审议或质询
-/
-- 只核对本条所列阶段内的撤回请求与有权主体同意。
def check_06b594e3f5ab_20 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) : Bool :=
  beforeCutoff && properMover && withdrawalRequested && authorizedAssent
theorem rule_06b594e3f5ab_20 (beforeCutoff properMover withdrawalRequested authorizedAssent : Bool) :
    check_06b594e3f5ab_20 beforeCutoff properMover withdrawalRequested authorizedAssent = true ↔ beforeCutoff = true ∧ properMover = true ∧ withdrawalRequested = true ∧ authorizedAssent = true := by
  simp [check_06b594e3f5ab_20, and_assoc]
example : check_06b594e3f5ab_20 true true true true = true := rfl
example : check_06b594e3f5ab_20 false true true true = false := rfl
example : check_06b594e3f5ab_20 true false true true = false := rfl
example : check_06b594e3f5ab_20 true true false true = false := rfl
example : check_06b594e3f5ab_20 true true true false = false := rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第六十条（节选）　市人民代表大会代表在市人民代表大会各种会议上的发言和表决，不受法律追究。
代表发言表决范围
-/
-- 仅指相应代表或组成人员在指定会议上的发言或表决。
def check_89354d4785b3_60 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) : Bool :=
  eligibleMember && inSpecifiedMeeting && speechOrVote
theorem rule_89354d4785b3_60 (eligibleMember inSpecifiedMeeting speechOrVote : Bool) :
    check_89354d4785b3_60 eligibleMember inSpecifiedMeeting speechOrVote = true ↔ eligibleMember = true ∧ inSpecifiedMeeting = true ∧ speechOrVote = true := by
  simp [check_89354d4785b3_60, and_assoc]
example : check_89354d4785b3_60 true true true = true := rfl
example : check_89354d4785b3_60 false true true = false := rfl
example : check_89354d4785b3_60 true false true = false := rfl
example : check_89354d4785b3_60 true true false = false := rfl

end LocalLaw.Supplement
