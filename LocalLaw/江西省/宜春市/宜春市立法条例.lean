import Std

/- 《宜春市立法条例》
宜春市人民代表大会 · 索引公布日 2018-04-03，施行日 2018-04-03
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市立法条例»

/- 原文
第四十条　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，对该法规案的审议即行终止。
-/

/- 列入市人大常委会会议审议的法规案。重大问题较大分歧而搁置满两年，或暂不付表决且两年未再次列入议程，由主任会议报告，审议即行终止。 -/
def terminationRequired (underReview majorDisagreement voteDeferred relisted : Bool)
    (shelvedYears elapsedYears : Nat) : Bool :=
  underReview && ((majorDisagreement && decide (2 ≤ shelvedYears)) ||
    (voteDeferred && decide (2 ≤ elapsedYears) && !relisted))

theorem ShelvedForTwoYearsTriggersTermination :
    terminationRequired true true false false 2 0 = true := by decide

example : terminationRequired true false true false 0 2 = true := by decide
example : terminationRequired true true false false 1 0 = false := by decide
example : terminationRequired true false true true 0 2 = false := by decide

/- 原文
第四十四条　省人民代表大会常务委员会不予批准的法规，根据本市实际情况必须制定该法规的，依据本条例规定的程序重新提出、审议通过后，再报请省人民代表大会常务委员会批准。
-/

/- 省人大常委会不予批准后仍须制定的法规。本市实际情况要求制定的，依条例程序重新提出并审议通过，再报省人大常委会批准。 -/
def resubmissionRequired (provincialApprovalDenied locallyNecessary
    procedurallyReintroduced adoptedOnReview : Bool) : Bool :=
  provincialApprovalDenied && locallyNecessary && procedurallyReintroduced && adoptedOnReview

theorem ReadoptionEnablesResubmission :
    resubmissionRequired true true true true = true := by decide

example : resubmissionRequired true true true true = true := by decide
example : resubmissionRequired true true true false = false := by decide
example : resubmissionRequired true false true true = false := by decide

/- 原文
第五十二条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 市人大或市人大常委会全体会议表决未通过的法规案。提案人认为必须制定时，可以依法重新提出，列入议程由主席团或主任会议决定。市人大未通过的，须提请市人大审议决定。 -/
inductive FailedVoteBody where
  | assembly
  | standingCommittee

def mayReintroduce (failedPlenaryVote proposerDeemsNecessary followsProcedure : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary && followsProcedure

def assemblyReviewRequired (body : FailedVoteBody) (reintroduced : Bool) : Bool :=
  match body with
  | .assembly => reintroduced
  | .standingCommittee => false

def mayEnterAgenda (reintroduced agendaAuthorityAgrees : Bool) : Bool :=
  reintroduced && agendaAuthorityAgrees

theorem AssemblyRejectionReturnsToAssembly :
    assemblyReviewRequired .assembly (mayReintroduce true true true) = true := by decide

example : mayEnterAgenda (mayReintroduce true true true) true = true := by decide
example : mayEnterAgenda (mayReintroduce true true true) false = false := by decide
example : mayReintroduce true false true = false := by decide

end LocalLaw.«江西省».«宜春市».«宜春市立法条例»
