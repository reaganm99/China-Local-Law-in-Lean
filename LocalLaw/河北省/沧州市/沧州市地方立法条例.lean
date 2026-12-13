import Std

/- 《沧州市地方立法条例》
沧州市人民代表大会 · 索引公布日 2024-12-03，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市地方立法条例»

/- 原文
第十七条　市人民政府提请市人民代表大会及其常务委员会会议审议的法规案，应当经市人民政府常务会议或者全体会议讨论通过，并由市长签署。
-/

/- 市人民政府提请审议的法规案。法规案须经市政府常务会议或全体会议讨论通过，并由市长签署。 -/
def governmentBillSubmissionReady (executiveMeetingApproved plenaryApproved mayorSigned : Bool) : Bool :=
  (executiveMeetingApproved || plenaryApproved) && mayorSigned

theorem unsignedGovernmentBill_fails (executiveMeetingApproved plenaryApproved : Bool) :
    governmentBillSubmissionReady executiveMeetingApproved plenaryApproved false = false := by
  cases executiveMeetingApproved <;> cases plenaryApproved <;> rfl

example : governmentBillSubmissionReady false true true = true := by decide
example : governmentBillSubmissionReady true false false = false := by decide

/- 原文
第三十三条　列入常务委员会会议议程的法规案经两次常务委员会会议审议后，需要对有关重大问题进一步研究论证的，经主任会议决定，可以经三次常务委员会会议审议后再交付表决，其审议程序按照第二次审议程序办理。
-/

/- 列入常务委员会会议议程的法规案增加一次审议。已审议两次、重大问题需进一步研究论证且经主任会议决定时，可完成三次审议后再交付表决。 -/
def thirdReadingPermitted (onAgenda : Bool) (completedReadings : Nat)
    (majorIssueNeedsStudy directorsMeetingDecision : Bool) : Bool :=
  onAgenda && (completedReadings == 2) && majorIssueNeedsStudy && directorsMeetingDecision

theorem thirdReadingAtTwoReviews (directorsMeetingDecision : Bool) :
    thirdReadingPermitted true 2 true directorsMeetingDecision = directorsMeetingDecision := rfl

example : thirdReadingPermitted true 2 true true = true := by decide
example : thirdReadingPermitted true 2 true false = false := by decide
example : thirdReadingPermitted true 1 true true = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市地方立法条例»
