import Std

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
浙江省人民代表大会常务委员会 · 索引公布日 2023-07-28，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
-/

namespace LocalLaw.«浙江省».«本级».«浙江省各级人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第十条　有关重大事项的议案，一般应当在人民代表大会常务委员会会议举行的三十日前提出；有关重大事项的报告，应当在常务委员会会议举行的二十日前提出，因特殊情况需要临时报告的除外。
常务委员会一般应当在收到议案或者报告之日起三个月内进行审议。
-/

/- 重大事项报告提出期限。报告须提前二十日提出，因特殊情况需要临时报告的除外。 -/
def reportMeetsDeadline (daysBeforeMeeting : Nat) (specialTemporaryReport : Bool) : Prop :=
  20 ≤ daysBeforeMeeting ∨ specialTemporaryReport = true

theorem lateReportNeedsSpecialCircumstances (days : Nat) (special : Bool)
    (late : days < 20) (meets : reportMeetsDeadline days special) : special = true := by
  exact meets.resolve_left (Nat.not_le_of_lt late)

example : reportMeetsDeadline 20 false := by unfold reportMeetsDeadline; decide
example : ¬ reportMeetsDeadline 19 false := by unfold reportMeetsDeadline; decide
example : reportMeetsDeadline 0 true := by unfold reportMeetsDeadline; decide

/- 原文
第十四条　人民代表大会常务委员会会议审议有关重大事项的议案或者报告时，提案人或者报告机关负责人应当到会作出说明，回答询问。
列入人民代表大会常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，应当书面说明理由，经常务委员会主任会议同意，并向常务委员会报告，对该重大事项议案的审议即行终止。
-/

/- 议案撤回后的审议终止。已列入议程、交付表决前，提案人要求撤回并书面说明理由，经主任会议同意且向常委会报告后终止审议。 -/
def endsReviewOnWithdrawal
    (onAgenda beforeVote requested writtenReasons directorsApproved reportedToCommittee : Bool) : Bool :=
  onAgenda && beforeVote && requested && writtenReasons && directorsApproved && reportedToCommittee

theorem withdrawalRequiresDirectorsApproval (reported : Bool) :
    endsReviewOnWithdrawal true true true true false reported = false := by rfl

example : endsReviewOnWithdrawal true true true true true true = true := by decide
example : endsReviewOnWithdrawal true true true true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省各级人民代表大会常务委员会讨论决定重大事项的规定»
