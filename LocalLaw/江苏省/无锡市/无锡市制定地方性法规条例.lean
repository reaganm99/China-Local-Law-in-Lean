import Std

/- 《无锡市制定地方性法规条例》
无锡市人民代表大会 · 索引公布日 2024-04-03，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市制定地方性法规条例»

/- 原文
第三十九条　涉及全市经济社会发展大局、与人民群众利益密切相关或者属于创制性的法规草案，经主任会议决定，可以在常务委员会会议审议通过前，对法规草案的主要制度设计、出台时机、施行效果以及实施后可能遇到的问题等进行评估。
-/

/- 通过前评估的许可条件。草案满足三类情形中的至少一种，经主任会议决定后，可在常委会审议通过前开展评估。 -/
def prePassageAssessmentAllowed (citywideDevelopment closelyAffectsPublic originalLegislation
    directorsDecided beforePassage : Bool) : Bool :=
  (citywideDevelopment || closelyAffectsPublic || originalLegislation) &&
    directorsDecided && beforePassage

theorem assessmentNeedsQualifyingDraft (directorsDecided beforePassage : Bool) :
    prePassageAssessmentAllowed false false false directorsDecided beforePassage = false := by
  rfl

example : prePassageAssessmentAllowed false false true true true = true := by decide
example : prePassageAssessmentAllowed true false false false true = false := by decide
example : prePassageAssessmentAllowed false true false true false = false := by decide

/- 原文
第四十七条　列入市人民代表大会或者常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团或者主任会议同意，并向大会或者常务委员会报告，对该法规案的审议即行终止。
-/

/- 法规案撤回与终止审议。按列入议程的会议区分同意机关和报告对象，并要求在交付表决前由提案人请求撤回并书面说明理由。 -/
inductive WithdrawalAgenda where
  | congress
  | standingCommittee

def reviewEndsOnWithdrawal (agenda : WithdrawalAgenda) (beforeVote proposerRequests
    writtenReasons presidiumAgrees directorsAgree reportedToCongress reportedToCommittee : Bool) : Bool :=
  beforeVote && proposerRequests && writtenReasons &&
    (match agenda with
    | .congress => presidiumAgrees && reportedToCongress
    | .standingCommittee => directorsAgree && reportedToCommittee)

theorem congressAgendaRequiresPresidiumApproval
    (beforeVote proposerRequests writtenReasons reportedToCongress reportedToCommittee : Bool) :
    reviewEndsOnWithdrawal .congress beforeVote proposerRequests writtenReasons false true
      reportedToCongress reportedToCommittee = false := by
  simp [reviewEndsOnWithdrawal]

example : reviewEndsOnWithdrawal .congress true true true true false true false = true := by decide
example : reviewEndsOnWithdrawal .standingCommittee true true true false true false true = true := by decide
example : reviewEndsOnWithdrawal .standingCommittee true true true false true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市制定地方性法规条例»
