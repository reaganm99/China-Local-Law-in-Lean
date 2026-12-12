import Std

/- 《广西壮族自治区财政监督条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2007-07-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区财政监督条例»

/- 原文
第十四条　实施财政检查，检查人员不得少于二人，并应当向监督对象出示行政执法证件。
-/

/- 财政检查人员数量与证件。实施财政检查至少需要两名检查人员，并应向监督对象出示行政执法证件。 -/
def article14InspectionCompliant (inspectors : Nat) (credentialsShown : Bool) : Prop :=
  2 ≤ inspectors ∧ credentialsShown = true

theorem threeInspectorsStillNeedCredentials (credentialsShown : Bool) :
    article14InspectionCompliant 3 credentialsShown ↔ credentialsShown = true := by
  unfold article14InspectionCompliant
  exact ⟨And.right, fun shown => ⟨by decide, shown⟩⟩

example : article14InspectionCompliant 2 true := by
  unfold article14InspectionCompliant
  decide
example : ¬ article14InspectionCompliant 1 true := by
  unfold article14InspectionCompliant
  decide

/- 原文
第十八条　检查组应当在检查结束后二十日内向派出或者委托的财政部门提交检查报告。检查报告提交前应当征求监督对象的意见。监督对象收到检查报告后应当在五个工作日内提出书面意见或者说明，在规定期限内没有提出书面意见或者说明的，视为无异议。
财政部门收到检查组提交的检查报告后，应当依照法定权限作出书面检查结论或者处理决定并送达监督对象。
-/

/- 财政检查报告提交程序。检查组须在检查结束后二十日内向派出或者委托的财政部门提交报告，并于提交前征求监督对象意见。 -/
def article18ReportSubmissionCompliant (elapsedDays : Nat)
    (sentToAssigningDepartment consultedBeforeSubmission : Bool) : Prop :=
  elapsedDays ≤ 20 ∧ sentToAssigningDepartment = true ∧ consultedBeforeSubmission = true

theorem consultedReportMustMeetDeadline (elapsedDays : Nat)
    (compliant : article18ReportSubmissionCompliant elapsedDays true true) :
    elapsedDays ≤ 20 :=
  compliant.1

example : article18ReportSubmissionCompliant 20 true true := by
  unfold article18ReportSubmissionCompliant
  decide
example : ¬ article18ReportSubmissionCompliant 21 true true := by
  unfold article18ReportSubmissionCompliant
  decide
example : ¬ article18ReportSubmissionCompliant 20 true false := by
  unfold article18ReportSubmissionCompliant
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区财政监督条例»
