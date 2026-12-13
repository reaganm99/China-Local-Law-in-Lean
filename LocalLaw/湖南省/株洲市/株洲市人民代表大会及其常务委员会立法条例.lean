import Std

/- 《株洲市人民代表大会及其常务委员会立法条例》
株洲市人民代表大会 · 索引公布日 2024-12-16，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市人民代表大会及其常务委员会立法条例»

/- 原文
第十四条　法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
-/

/- 统一审议后的报告印发。报告与修改稿经主席团会议审议通过后印发，报告须说明重要的不同意见。 -/
def materialsReadyForDistribution
    (reportSubmitted revisionSubmitted importantDissent dissentExplained presidiumApproved : Bool) : Bool :=
  reportSubmitted && revisionSubmitted && (!importantDissent || dissentExplained) && presidiumApproved

theorem importantDissentRequiresExplanation :
    materialsReadyForDistribution true true true false true = false := rfl

example : materialsReadyForDistribution true true true true true = true := rfl
example : materialsReadyForDistribution true true false false false = false := rfl

/- 原文
第三十五条　列入市人民代表大会或者常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团或者主任会议同意，并向大会或者常务委员会会议报告，对该地方性法规案的审议即行终止。
-/

/- 交付表决前撤回法规案。列入会议议程的法规案须由提案人在交付表决前请求撤回，经说明理由、有关机关同意及向相应会议报告后终止审议。 -/
def terminatesDeliberationOnWithdrawal
    (onAgenda beforeSubmissionForVote proposerRequests reasonsGiven properApproval meetingInformed : Bool) : Bool :=
  onAgenda && beforeSubmissionForVote && proposerRequests && reasonsGiven && properApproval && meetingInformed

theorem withdrawalRequiresMeetingReport :
    terminatesDeliberationOnWithdrawal true true true true true false = false := rfl

example : terminatesDeliberationOnWithdrawal true true true true true true = true := rfl
example : terminatesDeliberationOnWithdrawal true false true true true true = false := rfl

/- 原文
第三十六条　交付市人民代表大会或者常务委员会会议表决未获通过的地方性法规案，提案人修改完善后可以按照本条例规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程。
-/

/- 表决未通过后重新提出。未获表决通过的法规案，可由提案人修改完善后按规定程序重新提出，由相应机关决定是否列入议程。 -/
def mayResubmitBill
    (failedVote revisedByProposer followsProcedure : Bool) : Bool :=
  failedVote && revisedByProposer && followsProcedure

def mayPlaceResubmittedBillOnAgenda
    (failedVote revisedByProposer followsProcedure properDecision : Bool) : Bool :=
  mayResubmitBill failedVote revisedByProposer followsProcedure && properDecision

theorem resubmissionDoesNotSetAgenda (failedVote revisedByProposer followsProcedure : Bool) :
    mayPlaceResubmittedBillOnAgenda failedVote revisedByProposer followsProcedure false = false := by
  simp [mayPlaceResubmittedBillOnAgenda]

example : mayPlaceResubmittedBillOnAgenda true true true true = true := rfl
example : mayPlaceResubmittedBillOnAgenda true false true true = false := rfl

/- 原文
第四十六条　法制委员会或者有关专门委员会审查认为市人民政府制定的规章同宪法、法律、行政法规和本省、市地方性法规相抵触而市人民政府不予修改或者废止的，应当向常务委员会提出予以撤销的议案，由主任会议决定提请常务委员会会议审议决定。
-/

/- 政府规章撤销议案。有权委员会审查认为市政府规章与所列上位规范相抵触，且市政府不予修改或者废止时，应向常委会提出撤销议案。 -/
def mustProposeRevocation
    (competentCommitteeFoundConflict cityAmends cityRepeals : Bool) : Bool :=
  competentCommitteeFoundConflict && !(cityAmends || cityRepeals)

theorem correctionPrecludesRevocationProposalDuty :
    mustProposeRevocation true true false = false ∧ mustProposeRevocation true false true = false :=
  ⟨rfl, rfl⟩

example : mustProposeRevocation true false false = true := rfl
example : mustProposeRevocation false false false = false := rfl

end LocalLaw.«湖南省».«株洲市».«株洲市人民代表大会及其常务委员会立法条例»
