import Std

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
河北省人民代表大会常务委员会 · 索引公布日 2024-09-25，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第十条　有关重大事项的议案，一般应当在省人民代表大会常务委员会会议举行的三十日前提出；有关重大事项的报告，一般应当在常务委员会会议举行的二十日前提出。因特殊情况需要临时提交议案或者报告的除外。
-/

/- 重大事项议案和报告的提交时限。以距开会的天数判断普通提交时限，议案至少提前三十日、报告至少提前二十日，确需临时提交的特殊情况除外 -/
inductive Article10Submission where
  | proposal
  | report

def article10LeadTimeMet (submission : Article10Submission) (daysBeforeMeeting : Nat)
    (needsExceptionalSubmission : Bool) : Prop :=
  needsExceptionalSubmission = true ∨
    (match submission with | .proposal => 30 | .report => 20) ≤ daysBeforeMeeting

theorem article10_ordinary_proposal_lead_time_implies_report_lead_time (days : Nat)
    (h : article10LeadTimeMet .proposal days false) :
    article10LeadTimeMet .report days false := by
  rcases h with hException | hDays
  · exact Or.inl hException
  · exact Or.inr (Nat.le_trans (by decide : 20 ≤ 30) hDays)

example : article10LeadTimeMet .report 20 false := by
  unfold article10LeadTimeMet
  decide

example : ¬ article10LeadTimeMet .proposal 29 false := by
  unfold article10LeadTimeMet
  decide

example : article10LeadTimeMet .proposal 0 true := by
  unfold article10LeadTimeMet
  decide

/- 原文
第十七条　省人民代表大会常务委员会依法作出的有关重大事项的决议、决定，有关国家机关应当认真执行，并在决议、决定规定的期限内报告贯彻执行情况。没有规定报告期限的，一般在决议、决定生效后六个月内向省人民代表大会常务委员会报告。
有关重大事项经审议后，省人民代表大会常务委员会主任会议认为不需要作出决议、决定的，应当由省人民代表大会常务委员会有关工作机构将审议意见转交有关国家机关或者单位研究办理。
-/

/- 决议或决定的执行情况报告期限。规定报告期限时采用该期限，未规定时采用生效后六个月的一般期限；以截止值表示两种情形，六个月截止值由外部按实际生效日确定 -/
def article17ReportingDeadline (specifiedDeadline : Option Nat) (sixMonthDeadline : Nat) : Nat :=
  specifiedDeadline.getD sixMonthDeadline

def article17ReportTimely (specifiedDeadline : Option Nat) (sixMonthDeadline reportDate : Nat) : Prop :=
  reportDate ≤ article17ReportingDeadline specifiedDeadline sixMonthDeadline

theorem article17_explicit_deadline_governs (specifiedDeadline sixMonthDeadline reportDate : Nat) :
    article17ReportTimely (some specifiedDeadline) sixMonthDeadline reportDate ↔
      reportDate ≤ specifiedDeadline := by
  rfl

example : article17ReportTimely none 180 180 := by
  unfold article17ReportTimely article17ReportingDeadline
  decide

example : ¬ article17ReportTimely (some 90) 180 91 := by
  unfold article17ReportTimely article17ReportingDeadline
  decide

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会讨论决定重大事项的规定»
