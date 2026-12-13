import Std

/- 《黄冈市人民代表大会及其常务委员会立法条例》
黄冈市人民代表大会 · 索引公布日 2025-10-17，施行日 2025-10-17
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市人民代表大会及其常务委员会立法条例»

/- 原文
第四十三条　法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，由主任会议决定是否提请常务委员会会议继续审议。
-/

/- 三审后经主任会议同意暂不付表决。第三次审议后仍有重大问题需要进一步研究，且获主任会议同意，可以暂缓表决并交法制委员会和有关专门委员会进一步审议。 -/
def postThirdReviewDeferralAuthorized
    (thirdReviewCompleted significantIssueNeedsStudy directorsConsent : Bool) : Bool :=
  thirdReviewCompleted && significantIssueNeedsStudy && directorsConsent

theorem consentRequiredToDefer (thirdReviewCompleted significantIssueNeedsStudy : Bool) :
    postThirdReviewDeferralAuthorized thirdReviewCompleted significantIssueNeedsStudy false = false := by
  simp [postThirdReviewDeferralAuthorized]

example : postThirdReviewDeferralAuthorized true true true = true := by decide
example : postThirdReviewDeferralAuthorized true false true = false := by decide

/- 原文
第五十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序就同一事项重新提出议案，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 未获通过法规案就同一事项重新提出。全体会议表决未获通过，提案人认为必须制定且依条例程序就同一事项提出时，可以重新提出。原案未获市人民代表大会通过的，须提请市人民代表大会审议决定。 -/
inductive VotingBody where
  | cityAssembly | standingCommittee
  deriving DecidableEq

def reintroductionAuthorized
    (failedPlenaryVote proposerDeemsNecessary followsProcedure sameMatter : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary && followsProcedure && sameMatter

def assemblyReviewRequired (rejectionBody : VotingBody) (authorized : Bool) : Bool :=
  decide (rejectionBody = .cityAssembly) && authorized

theorem assemblyRejectionRequiresAssemblyReview :
    assemblyReviewRequired .cityAssembly (reintroductionAuthorized true true true true) = true := rfl

example : assemblyReviewRequired .cityAssembly true = true := by decide
example : assemblyReviewRequired .standingCommittee true = false := by decide
example : reintroductionAuthorized true true true false = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市人民代表大会及其常务委员会立法条例»
