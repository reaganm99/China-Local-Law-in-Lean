import Std

/- 《辽阳市人民代表大会及其常务委员会立法条例》
辽阳市人民代表大会 · 索引公布日 2025-10-22，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市人民代表大会及其常务委员会立法条例»

/- 原文
第十四条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分修改和补充，但不得同该法规的基本原则相抵触。
-/

/- 闭会期间常委会的修改补充权限。闭会期间可对市人大制定的地方性法规作部分修改和补充，且不得抵触基本原则 -/
def partialAmendmentAuthorized
    (assemblyInRecess enactedByAssembly isPartial conflictsWithBasicPrinciples : Bool) :
    Bool :=
  assemblyInRecess && enactedByAssembly && isPartial && !conflictsWithBasicPrinciples

theorem conflictBarsPartialAmendment (inRecess byAssembly partialOnly : Bool) :
    partialAmendmentAuthorized inRecess byAssembly partialOnly true = false := by
  cases inRecess <;> cases byAssembly <;> cases partialOnly <;> decide

example : partialAmendmentAuthorized true true true false = true := by decide
example : partialAmendmentAuthorized false true true false = false := by decide

/- 原文
第十八条　常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般在会议举行的十五日前将法规草案及有关资料发给代表，并可以适时组织代表研读讨论，征求代表的意见。
-/

/- 常委会决定提请市人大会议审议时的一般分发规则。以会议举行日为基准，一般至少提前十五日向代表发给草案及有关资料 -/
def ordinaryDraftDistributionMet
    (daysBeforeMeeting : Nat) (draftSent relatedMaterialsSent : Bool) : Bool :=
  decide (15 ≤ daysBeforeMeeting) && draftSent && relatedMaterialsSent

theorem fifteenDaysWithBothMaterials :
    ordinaryDraftDistributionMet 15 true true = true := by decide

example : ordinaryDraftDistributionMet 16 true true = true := by decide
example : ordinaryDraftDistributionMet 14 true true = false := by decide
example : ordinaryDraftDistributionMet 15 true false = false := by decide

/- 原文
第七十条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 重新提出与市人大审议机关要求。全体会议表决未通过且提案人认为必须制定时，可以依照法定程序重新提出。市人大未通过的，应提请市人大审议决定 -/
inductive RejectedBy where
  | assembly | standingCommittee
  deriving DecidableEq

def rejectedBillMayBeResubmitted (failedPlenaryVote proponentSeesNecessity
    statutoryProcedureFollowed : Bool) : Bool :=
  failedPlenaryVote && proponentSeesNecessity && statutoryProcedureFollowed

def assemblyReviewRequiredOnResubmission (resubmitted : Bool)
    (rejectedBy : RejectedBy) : Bool :=
  resubmitted && decide (rejectedBy = .assembly)

theorem assemblyRejectionRequiresAssemblyReview (lawfullyResubmitted : Bool) :
    assemblyReviewRequiredOnResubmission lawfullyResubmitted .assembly =
      lawfullyResubmitted := by
  cases lawfullyResubmitted <;> decide

example : assemblyReviewRequiredOnResubmission true .assembly = true := by decide
example : assemblyReviewRequiredOnResubmission false .assembly = false := by decide
example : assemblyReviewRequiredOnResubmission true .standingCommittee = false := by decide
example : rejectedBillMayBeResubmitted true true false = false := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市人民代表大会及其常务委员会立法条例»
