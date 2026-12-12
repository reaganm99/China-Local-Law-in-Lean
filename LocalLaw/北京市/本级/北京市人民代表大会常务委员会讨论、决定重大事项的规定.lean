import Std

/-
《北京市人民代表大会常务委员会讨论、决定重大事项的规定》 · 2017年12月1日通过
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
-/

namespace LocalLaw.«北京市».«重大事项程序»

/- 原文
第六条　市人大常委会主任会议、市人民政府、市人民代表大会各专门委员会以及市人大常委会组成人员5人以上联名，可以提出需要由市人大常委会作出决议、决定的重大事项的议案。

市人大常委会主任会议、市人民政府、市高级人民法院、市人民检察院、市人民代表大会各专门委员会可以向市人大常委会提出有关重大事项的报告。
-/

-- 仅判断第六条列举的提出主体，议案须为需要常委会作出决议、决定的重大事项。
inductive Submitter where
  | chairsMeeting | government | specialCommittee | members (count : Nat)
  | highCourt | procuratorate

@[reducible]
def maySubmitMotion : Submitter → Prop
  | .chairsMeeting | .government | .specialCommittee => True
  | .members count => 5 ≤ count
  | .highCourt | .procuratorate => False

@[reducible]
def maySubmitReport : Submitter → Prop
  | .members _ => False
  | _ => True

theorem courtsAndProcuratorateMayReport :
    maySubmitReport .highCourt ∧ maySubmitReport .procuratorate ∧
    ¬ maySubmitMotion .highCourt ∧ ¬ maySubmitMotion .procuratorate := by decide

example : maySubmitMotion (.members 5) := by decide
example : ¬ maySubmitMotion (.members 4) := by decide
example : ¬ maySubmitReport (.members 5) := by decide

/- 原文
第九条　提请市人大常委会讨论、决定的重大事项议案或者报告，应当真实、准确，包括以下主要内容：

（一）该重大事项的基本情况和需要解决的问题；

（二）该重大事项的法律、法规和政策依据；

（三）该重大事项的决策方案及必要性、可行性说明；
（四）与该重大事项有关的其他资料。

列为市人大常委会会议议题的重大事项，应当在会议举行的二十日前向市人大常委会报送议案或者报告。
-/

-- 限于已列为常委会会议议题的重大事项，仅审查报送期限。
@[reducible]
def submittedInTime (daysBeforeMeeting : Nat) : Prop := 20 ≤ daysBeforeMeeting

theorem submissionAtTwentyDayBoundary :
    submittedInTime 20 ∧ ¬ submittedInTime 19 := by decide

example : submittedInTime 25 := by decide
example : ¬ submittedInTime 0 := by decide

/- 原文
第十一条　市人大常委会主任会议决定提请市人大常委会讨论、决定的重大事项议题，市人大常委会应当在三个月内予以讨论、决定；对于情况紧急的重大事项，市人大常委会应当及时讨论、决定。
-/

-- 限于主任会议决定提请常委会讨论、决定的议题。
-- withinThreeMonths 按日期计算，urgentTimeliness 由个案判断。
@[reducible]
def handlingMeetsDeadline (urgent withinThreeMonths urgentTimeliness : Bool) : Prop :=
  if urgent then urgentTimeliness = true else withinThreeMonths = true

theorem urgentMatterRequiresPromptHandling (withinThreeMonths urgentTimeliness : Bool) :
    handlingMeetsDeadline true withinThreeMonths urgentTimeliness ↔
      urgentTimeliness = true := by
  rfl

example : handlingMeetsDeadline false true false := by decide
example : ¬ handlingMeetsDeadline false false true := by decide
example : ¬ handlingMeetsDeadline true true false := by decide

/- 原文
第十六条　对于讨论中的重要分歧意见，或者涉及重大体制和重大政策调整的决议、决定草案，应当通过市人大常委会党组及时向中共北京市委报告。
-/

-- adjustmentDraft 表示属于原文“涉及重大体制和重大政策调整”的决议、决定草案。
@[reducible]
def mustReportViaPartyGroup (importantDisagreement adjustmentDraft : Bool) : Prop :=
  importantDisagreement = true ∨ adjustmentDraft = true

theorem eitherTriggerRequiresPartyReport :
    mustReportViaPartyGroup true false ∧ mustReportViaPartyGroup false true := by decide

example : mustReportViaPartyGroup true true := by decide
example : ¬ mustReportViaPartyGroup false false := by decide

/- 原文
第十八条　市人大常委会作出的决议、决定或者提出的审议意见，有关国家机关应当执行、办理，并在规定的时间内向市人大常委会报告执行、办理情况。不能在规定时间内报告的，经市人大常委会主任会议同意，可以分阶段报告。
-/

-- 仅判断有关国家机关适用分阶段报告安排的条件。
@[reducible]
def mayReportInStages (unableToReportOnTime chairsMeetingConsent : Bool) : Prop :=
  unableToReportOnTime = true ∧ chairsMeetingConsent = true

theorem stagedReportNeedsConsentWhenDeadlineCannotBeMet (consent : Bool) :
    mayReportInStages true consent ↔ consent = true := by
  simp [mayReportInStages]

example : mayReportInStages true true := by decide
example : ¬ mayReportInStages true false := by decide
example : ¬ mayReportInStages false true := by decide

end LocalLaw.«北京市».«重大事项程序»
