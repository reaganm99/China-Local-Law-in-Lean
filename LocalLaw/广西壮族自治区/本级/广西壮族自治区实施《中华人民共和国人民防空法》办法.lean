import Std

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国人民防空法》办法»

/- 原文
第二十一条　申请减免防空地下室易地建设费，符合本办法第二十条规定的减免情形之一的，建设单位可以向人民防空主管部门提出书面申请，经财政部门审核后，由人民防空主管部门按照法定批准权限办理，并报上一级主管部门备案。
-/

/- 易地建设费减免的书面申请和行政办理。满足法定减免情形之一的建设单位可书面申请。行政办理需经财政审核、遵循批准权限并报上级备案。 -/
def feeReliefProcessed (eligible written financeReviewed withinAuthority filedAbove : Bool) : Prop :=
  eligible = true ∧ written = true ∧ financeReviewed = true ∧
    withinAuthority = true ∧ filedAbove = true

theorem feeReliefProcessingRequiresReviewAndFiling
    (eligible written financeReviewed withinAuthority filedAbove : Bool)
    (h : feeReliefProcessed eligible written financeReviewed withinAuthority filedAbove) :
    financeReviewed = true ∧ withinAuthority = true ∧ filedAbove = true :=
  h.2.2

example : feeReliefProcessed true true true true true := by unfold feeReliefProcessed; decide
example : ¬ feeReliefProcessed true true false true true := by unfold feeReliefProcessed; decide
example : ¬ feeReliefProcessed true true true true false := by unfold feeReliefProcessed; decide

/- 原文
第三十条　人民防空工程的管理者和使用者或者人民防空工程所依附土地的隶属关系变更时，有关单位或者个人应当办理工程档案移交手续，明确维护责任，并将相关情况报人民防空工程所在地县级人民政府人民防空主管部门备案。
-/

/- 关系变更时的档案移交及备案。管理者、使用者发生变更或者所依附土地的隶属关系变更时，有关单位或个人办理档案移交，明确责任并向属地县级主管部门备案。 -/
def transferAdministrationCompliant
    (managementOrUseChanged landAffiliationChanged filesTransferred responsibilitySpecified localCountyFiled : Bool) :
    Prop :=
  (managementOrUseChanged = true ∨ landAffiliationChanged = true) →
    filesTransferred = true ∧ responsibilitySpecified = true ∧ localCountyFiled = true

theorem landAffiliationChangeRequiresTransferAndFiling
    (managementOrUseChanged landAffiliationChanged filesTransferred responsibilitySpecified localCountyFiled : Bool)
    (changed : landAffiliationChanged = true)
    (h : transferAdministrationCompliant managementOrUseChanged landAffiliationChanged
      filesTransferred responsibilitySpecified localCountyFiled) :
    filesTransferred = true ∧ responsibilitySpecified = true ∧ localCountyFiled = true :=
  h (Or.inr changed)

example : transferAdministrationCompliant false true true true true := by
  unfold transferAdministrationCompliant
  decide
example : ¬ transferAdministrationCompliant true false true true false := by
  unfold transferAdministrationCompliant
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国人民防空法》办法»
