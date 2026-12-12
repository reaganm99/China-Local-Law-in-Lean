import Std

/- 《连云港市优化营商环境条例》
连云港市人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市优化营商环境条例»

/- 原文
第二十八条　推进电子证照、电子印章、电子签名、电子档案和“苏服码”在政务服务审批、行政执法、社会化服务等方面的应用。
市、县（区）人民政府及其有关部门核发的电子证照类资料应当向电子证照库实时全面归集，法律、法规另有规定的除外。
电子证照与纸质证照、电子档案与纸质档案具有同等法律效力，法律、行政法规另有规定的除外。
推进电子印章在政务服务等领域的应用，鼓励市场主体和社会组织在经济和社会活动中使用电子印章。
-/

/- 电子证照实时全面归集。本市市、县（区）政府或其有关部门核发的电子证照类资料，原则上实时全面归集，法律、法规另有规定的除外。 -/
def CollectionRequired (cityIssuer districtOrCountyIssuer relatedDepartmentIssuer
    electronicCredentialMaterial legalException : Bool) : Bool :=
  (cityIssuer || districtOrCountyIssuer || relatedDepartmentIssuer) &&
    electronicCredentialMaterial && !legalException

theorem collection_iff_qualifying_issuer_without_exception
    (cityIssuer districtOrCountyIssuer relatedDepartmentIssuer
      electronicCredentialMaterial legalException : Bool) :
    CollectionRequired cityIssuer districtOrCountyIssuer relatedDepartmentIssuer
        electronicCredentialMaterial legalException = true ↔
      (cityIssuer = true ∨ districtOrCountyIssuer = true ∨ relatedDepartmentIssuer = true) ∧
        electronicCredentialMaterial = true ∧ legalException = false := by
  simp [CollectionRequired, Bool.and_eq_true, Bool.or_eq_true, and_assoc, or_assoc]

example : CollectionRequired false true false true false = true := by decide
example : CollectionRequired true false false true true = false := by decide

/- 原文
第三十二条　在中国（江苏）自由贸易试验区连云港片区、省级以上开发园区和其他有条件的区域，市、县（区）人民政府或者相关管理机构应当按照应评尽评的原则，开展土地勘测、矿产压覆、地质灾害、水土保持、文物保护、洪水影响、地震安全、气候可行性以及环境评价等区域评估并承担评估费用。已经完成区域评估的，不再对区域内的市场主体提出单独评估要求，法律、法规另有规定的除外。
-/

/- 区域评估完成后的单独评估要求。区域评估完成后，区域内市场主体免于被要求单独评估，法律、法规另有规定的除外。 -/
def IndividualAssessmentExempt (regionalAssessmentComplete subjectInArea
    legalException : Bool) : Bool :=
  regionalAssessmentComplete && subjectInArea && !legalException

theorem individual_assessment_exemption_iff
    (regionalAssessmentComplete subjectInArea legalException : Bool) :
    IndividualAssessmentExempt regionalAssessmentComplete subjectInArea legalException = true ↔
      regionalAssessmentComplete = true ∧ subjectInArea = true ∧ legalException = false := by
  simp [IndividualAssessmentExempt, Bool.and_eq_true, and_assoc]

example : IndividualAssessmentExempt true true false = true := by decide
example : IndividualAssessmentExempt true false false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市优化营商环境条例»
