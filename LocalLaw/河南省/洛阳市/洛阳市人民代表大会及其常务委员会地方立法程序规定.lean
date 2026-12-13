import Std

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
洛阳市人民代表大会 · 索引公布日 2001-04-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市人民代表大会及其常务委员会地方立法程序规定»

/- 原文
第二条　本规定所称地方性法规，是指市人民代表大会及其常务委员会依照法定权限和程序通过并报经省人民代表大会常务委员会批准后公布施行、在本行政区域内具有[[法律]{.underline}](http://www.govyi.com/gongwenxiezuo/gongjianfa/Index.shtml)效力的条例、规定、办法等规范性文件。
-/

/- 地方性法规认定。市人大或其常委会依权限和程序通过，省人大常委会批准后公布施行，并在本行政区域内具法律效力的条例、规定、办法等规范性文件。批准与公布施行的时间先后以输入表示。 -/
def qualifiesAsLocalRegulation (normative cityEnacted lawful provincialApproved
    promulgatedAfterApproval localLegalEffect : Bool) : Bool :=
  normative && cityEnacted && lawful && provincialApproved &&
    promulgatedAfterApproval && localLegalEffect

theorem definitionRequiresProvincialApproval :
    qualifiesAsLocalRegulation true true true false true true = false := by decide

example : qualifiesAsLocalRegulation true true true true true true = true := by decide
example : qualifiesAsLocalRegulation true true true true false true = false := by decide

/- 原文
第十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本规定重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 未获通过法规案的重新提出与审议。提案人认为必须制定时，可依规定重新提出。原未获市人大通过的提请市人大审议决定，由主席团决定是否列入议程。原未获常委会通过的由主任会议决定是否列入议程。 -/
inductive VotingBody where
  | assembly | standingCommittee
  deriving DecidableEq

inductive AgendaAuthority where
  | presidium | directorsMeeting
  deriving DecidableEq

def resubmissionRoute (body : VotingBody) (failed deemedNecessary compliant : Bool) :
    Option (AgendaAuthority × VotingBody) :=
  if failed && deemedNecessary && compliant then
    match body with
    | .assembly => some (.presidium, .assembly)
    | .standingCommittee => some (.directorsMeeting, .standingCommittee)
  else none

theorem assemblyRejectionReturnsToAssembly :
    resubmissionRoute .assembly true true true = some (.presidium, .assembly) := by decide

example : resubmissionRoute .standingCommittee true true true =
    some (.directorsMeeting, .standingCommittee) := by decide
example : resubmissionRoute .assembly true false true = none := by decide

/- 原文
第三十二条　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议修改情况的报告；由分组会议对法制委员会提出的地方性法规草案修改稿进一步审议。
-/

/- 常委会第二次审议。全体会议听取法制委员会关于草案审议修改情况的报告，分组会议进一步审议法制委员会提出的修改稿。 -/
def secondReadingSteps (plenaryHearsLegalCommitteeReport
    groupReviewsLegalCommitteeRevision : Bool) : Bool :=
  plenaryHearsLegalCommitteeReport && groupReviewsLegalCommitteeRevision

theorem secondReadingNeedsGroupReview :
    secondReadingSteps true false = false := by decide

example : secondReadingSteps true true = true := by decide
example : secondReadingSteps false true = false := by decide

/- 原文
第三十七条　地方性法规案经常务委员会两次会议审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，由法制委员会进一步审议。
-/

/- 暂不表决及进一步审议。经常委会两次会议审议仍有重大问题需进一步研究，经主任会议同意，可暂不付表决，并交法制委员会进一步审议。 -/
def mayDeferForLegalCommitteeReview (reviews : Nat) (majorIssue consent : Bool) : Bool :=
  decide (2 ≤ reviews) && majorIssue && consent

theorem deferralRequiresTwoReviews :
    mayDeferForLegalCommitteeReview 1 true true = false := by decide

example : mayDeferForLegalCommitteeReview 2 true true = true := by decide
example : mayDeferForLegalCommitteeReview 2 true false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市人民代表大会及其常务委员会地方立法程序规定»
