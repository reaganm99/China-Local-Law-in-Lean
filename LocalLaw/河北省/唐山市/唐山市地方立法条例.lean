import Std

/- 《唐山市地方立法条例》
唐山市人民代表大会 · 索引公布日 2025-06-03，施行日 2025-06-03
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市地方立法条例»

/- 原文
第二十七条　列入市人大会议议程的法规议案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规议案的审议即行终止。
-/

/- 市人大议程内法规议案撤回。议案列入市人大会议议程后，在交付表决前由提案人提出撤回，说明理由，经主席团同意并向大会报告的，终止审议。 -/
def deliberationTerminatesOnWithdrawal
    (onAgenda beforeVote proposedWithdrawal reasonsExplained
      presidiumConsented reportedToAssembly : Bool) : Bool :=
  onAgenda && beforeVote && proposedWithdrawal && reasonsExplained &&
    presidiumConsented && reportedToAssembly

theorem permissionAloneDoesNotTerminateDeliberation
    (onAgenda beforeVote proposedWithdrawal reasonsExplained : Bool) :
    deliberationTerminatesOnWithdrawal
      onAgenda beforeVote proposedWithdrawal reasonsExplained true false = false := by
  simp [deliberationTerminatesOnWithdrawal]

example : deliberationTerminatesOnWithdrawal true true true true true true = true := by decide
example : deliberationTerminatesOnWithdrawal true false true true true true = false := by decide

/- 原文
第三十八条　列入常委会会议议程的法规议案经两次常委会会议审议后，需要对有关重大问题进一步研究论证的，经主任会议决定，可以经三次常委会会议审议后再交付表决，其审议程序按照第二次审议程序办理。
-/

/- 常委会法规议案的第三次审议。列入常委会会议议程的法规议案经两次会议审议，对重大问题需进一步研究论证且经主任会议决定时，可先作第三次审议再交付表决，第三次审议按第二次审议程序办理。 -/
def thirdReadingAvailable
    (onAgenda majorIssueNeedsFurtherStudy directorMeetingDecided : Bool)
    (completedReadings : Nat) : Bool :=
  onAgenda && decide (completedReadings = 2) &&
    majorIssueNeedsFurtherStudy && directorMeetingDecided

def usesSecondReadingProcedureForThirdReading
    (onAgenda majorIssueNeedsFurtherStudy directorMeetingDecided : Bool)
    (completedReadings : Nat) : Bool :=
  thirdReadingAvailable onAgenda majorIssueNeedsFurtherStudy
    directorMeetingDecided completedReadings

theorem thirdReadingRequiresDirectorMeetingDecision (onAgenda needsStudy : Bool) :
    thirdReadingAvailable onAgenda needsStudy false 2 = false := by
  simp [thirdReadingAvailable]

example : usesSecondReadingProcedureForThirdReading true true true 2 = true := by decide
example : thirdReadingAvailable true true true 1 = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市地方立法条例»
