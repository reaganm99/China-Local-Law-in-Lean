import Std

/- 《朔州市人民代表大会常务委员会议事规则》
朔州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-04
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市人民代表大会常务委员会议事规则»

/- 原文
第十九条　提请常务委员会会议审议的议案，应当在会议召开十日前将议案文本和说明提交常务委员会。
临时召集的常务委员会会议不适用前款规定。
-/

/- 普通会议议案材料提交。常务委员会会议审议的议案文本和说明应至少提前十日提交，临时召集会议不适用。 -/
def billSubmissionMeetsArticle (temporary billText explanation : Bool) (daysBefore : Nat) : Bool :=
  temporary || (billText && explanation && decide (10 ≤ daysBefore))

theorem nineDaysInsufficientForOrdinaryMeeting :
    billSubmissionMeetsArticle false true true 9 = false := rfl

example : billSubmissionMeetsArticle false true true 10 = true := rfl
example : billSubmissionMeetsArticle false true false 11 = false := rfl
example : billSubmissionMeetsArticle true true true 1 = true := rfl

/- 原文
第二十三条　列入常务委员会会议议程需要作出决议、决定的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，全体会议或者联组会议同意，可以暂不交付表决，交专门委员会进一步审议或者常务委员会有关工作机构、办事机构进一步研究，提出报告，由主任会议决定是否再次提请常务委员会会议审议。
-/

/- 议程内议案暂不交付表决。需要作出决议或决定的在议议案有重大问题需进一步研究时，由主任或主任会议提出，经全体会议或联组会议同意，可以暂不交付表决。 -/
def mayDeferBill (onAgenda decisionNeeded majorIssueNeedsStudy proposedByChair
    proposedByChairsMeeting plenaryAgrees jointGroupsAgree : Bool) : Bool :=
  onAgenda && decisionNeeded && majorIssueNeedsStudy &&
    (proposedByChair || proposedByChairsMeeting) && (plenaryAgrees || jointGroupsAgree)

theorem proposalInsufficientWithoutMeetingConsent :
    mayDeferBill true true true true false false false = false := rfl

example : mayDeferBill true true true false true false true = true := rfl
example : mayDeferBill true true false true false true false = false := rfl

end LocalLaw.«山西省».«朔州市».«朔州市人民代表大会常务委员会议事规则»


/- 《朔州市人民代表大会常务委员会议事规则》
朔州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-04
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市人民代表大会常务委员会议事规则».Extra42

/- 原文
第四十二条　交付表决的议案，有修正案的先表决修正案。
-/

/- 表决顺序。交付表决的议案有修正案时，先表决修正案。 -/
inductive VotingItem where
  | amendment | bill
  deriving DecidableEq
def billVotingOrder (hasAmendment : Bool) : List VotingItem :=
  if hasAmendment then [.amendment, .bill] else [.bill]
theorem amendmentVotesFirstIff (hasAmendment : Bool) :
    (billVotingOrder hasAmendment).head? = some .amendment ↔ hasAmendment = true := by
  cases hasAmendment <;> decide
example : (billVotingOrder true).head? = some .amendment := by decide
example : (billVotingOrder false).head? ≠ some .amendment := by decide

end LocalLaw.«山西省».«朔州市».«朔州市人民代表大会常务委员会议事规则».Extra42
