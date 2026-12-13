import Std

/- 《忻州市人民代表大会常务委员会议事规则》
忻州市人民代表大会常务委员会 · 索引公布日 2024-01-29，施行日 2024-01-29
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市人民代表大会常务委员会议事规则»

/- 原文
第二十二条　提请常务委员会会议审议的议案，应当在会议召开十日前提交常务委员会。本市地方性法规对相关议案提交时间另有规定的，从其规定。
临时召集的常务委员会会议不适用前款规定。
向常务委员会提出议案，应当同时提出议案文本和说明。
-/

/- 议案提交的一般期限及材料。临时召集不适用一般期限，当地法规规定其他期限时依其规定，另保留议案文本和说明同时提交的要求 -/
def submissionMeetsArticle22 (temporaryMeeting : Bool) (specialDeadlineMet : Option Bool)
    (daysBefore : Nat) (textWithExplanation : Bool) : Bool :=
  textWithExplanation &&
    (temporaryMeeting || specialDeadlineMet.getD (decide (10 ≤ daysBefore)))

theorem nineDaysFailsOrdinarySubmission :
    submissionMeetsArticle22 false none 9 true = false := by decide

example : submissionMeetsArticle22 false none 10 true = true := by decide
example : submissionMeetsArticle22 false (some true) 9 true = true := by decide
example : submissionMeetsArticle22 true none 0 true = true := by decide
example : submissionMeetsArticle22 true none 0 false = false := by decide

/- 原文
第三十一条　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，可以暂不付表决，交有关专门委员会进一步审议，提出报告。
-/

/- 暂不付表决的条件。限拟交全体会议表决且有重大问题待研究的议案，还须由主任或主任会议提出并获联组会议或全体会议同意 -/
def mayDeferVote (plannedPlenaryVote majorIssueNeedsStudy directorProposes
    directorsMeetingProposes jointMeetingAgrees plenaryAgrees : Bool) : Bool :=
  plannedPlenaryVote && majorIssueNeedsStudy &&
    (directorProposes || directorsMeetingProposes) &&
    (jointMeetingAgrees || plenaryAgrees)

theorem deferralNeedsMeetingConsent (planned issue director directorsMeeting : Bool) :
    mayDeferVote planned issue director directorsMeeting false false = false := by
  simp [mayDeferVote]

example : mayDeferVote true true false true true false = true := by decide
example : mayDeferVote true true true false false false = false := by decide
example : mayDeferVote true true false false true false = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市人民代表大会常务委员会议事规则»
