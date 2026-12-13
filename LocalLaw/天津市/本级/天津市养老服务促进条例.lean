import Std

/- 《天津市养老服务促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
-/

namespace LocalLaw.«天津市».«本级».«天津市养老服务促进条例»

/- 原文
第四十五条　养老服务机构用电、用水、用气、用热，按照居民生活类价格执行。
-/

/- 养老机构适用居民生活价格。养老服务机构水电气热按居民生活类价格 -/
def elderCareUtilityPriceClassification (elderCareInstitution electricity water gas heat : Bool) : Bool :=
  elderCareInstitution && (electricity || water || gas || heat)

theorem elderCareUtilityPriceClassificationBoundary :
    elderCareUtilityPriceClassification true true true true true = true ∧ elderCareUtilityPriceClassification false true true true true = false := by decide

example : elderCareUtilityPriceClassification true true true true true = true := by decide
example : elderCareUtilityPriceClassification false true true true true = false := by decide

/- 原文
第四十九条　经济困难需要生活照料的老年人，由本人或者其家属申请，经民政部门组织评估并审核后给予居家养老服务补贴、护理补贴。
-/

/- 居家和护理补贴的评估资格。经济困难且需照料老人由本人或家属申请，经民政部门评估审核可获补贴 -/
def elderHomeCareSubsidyEligibility (elderlyApplicant financialHardship needsCare selfApplied familyApplied civilAffairsAssessmentAndApproval : Bool) : Bool :=
  elderlyApplicant && financialHardship && needsCare && (selfApplied || familyApplied) && civilAffairsAssessmentAndApproval

theorem elderHomeCareSubsidyEligibilityBoundary :
    elderHomeCareSubsidyEligibility true true true true true true = true ∧ elderHomeCareSubsidyEligibility true true true true true false = false := by decide

example : elderHomeCareSubsidyEligibility true true true true true true = true := by decide
example : elderHomeCareSubsidyEligibility true true true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市养老服务促进条例»
