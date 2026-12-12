import Std

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»

/- 原文
第十九条　专项工作报告由人民政府、监察委员会、人民法院或者人民检察院的负责人向本级人民代表大会常务委员会报告；人民政府负责人因故不能到会报告的，也可以委托有关部门主要负责人报告。有关部门主要负责人作报告前，专项工作报告应当经人民政府负责人审定。
-/

/- 专项工作报告的报告人。法定机关负责人可以作报告；政府负责人因故不能到会时，可委托有关部门主要负责人作已由政府负责人审定的报告。 -/
inductive SpecialReportPresenter where
  | supervisedAuthorityHead
  | relevantDepartmentPrincipal
  | other

def specialReportPresenterAllowed (presenter : SpecialReportPresenter)
    (governmentHeadUnavailable delegated approvedReport : Bool) : Prop :=
  match presenter with
  | .supervisedAuthorityHead => True
  | .relevantDepartmentPrincipal =>
    governmentHeadUnavailable = true ∧ delegated = true ∧ approvedReport = true
  | .other => False

theorem delegatedPresenterNeedsApproval (unavailable delegated : Bool) :
    ¬ specialReportPresenterAllowed .relevantDepartmentPrincipal unavailable delegated false := by
  simp [specialReportPresenterAllowed]

example : specialReportPresenterAllowed .relevantDepartmentPrincipal true true true := by
  unfold specialReportPresenterAllowed
  decide

example : ¬ specialReportPresenterAllowed .relevantDepartmentPrincipal false true true := by
  unfold specialReportPresenterAllowed
  decide

/- 原文
第二十四条　县级以上人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准，并报告本年度上一阶段预算的执行情况。
常务委员会会议举行的三十日前，人民政府应当将本级决算草案提交本级人民代表大会有关专门委员会进行初步审查，或者送交本级人民代表大会常务委员会有关工作机构征求意见。
-/

/- 县级以上政府提请审查批准本级决算草案。每年六月至九月提请审查批准上一年度本级决算草案并报告本年度上一阶段预算执行情况；会议举行三十日前走初步审查或者征求意见程序。 -/
def accountsSubmissionCompliant (submissionMonth daysBeforeMeeting : Nat)
    (priorYearLocalDraft currentBudgetExecutionReported committeePreReview
      workingBodyConsultation : Bool) : Prop :=
  6 ≤ submissionMonth ∧ submissionMonth ≤ 9 ∧
    priorYearLocalDraft = true ∧ currentBudgetExecutionReported = true ∧
    30 ≤ daysBeforeMeeting ∧ (committeePreReview = true ∨ workingBodyConsultation = true)

theorem twentyNineDaysInsufficient (month : Nat) (draft report review consultation : Bool) :
    ¬ accountsSubmissionCompliant month 29 draft report review consultation := by
  simp [accountsSubmissionCompliant]

example : accountsSubmissionCompliant 6 30 true true false true := by
  unfold accountsSubmissionCompliant
  decide

example : ¬ accountsSubmissionCompliant 10 35 true true true false := by
  unfold accountsSubmissionCompliant
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»
