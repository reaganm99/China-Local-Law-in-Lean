import Std

/- 《昆明市社会医疗保险条例》
昆明市人民代表大会常务委员会 · 索引公布日 2022-04-14，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市社会医疗保险条例»

/- 原文
第十条　本市医疗保险统筹区内职工基本医疗保险和城乡居民基本医疗保险的参保人员按照规定参加职工大额医疗费用补助和城乡居民大病保险，对参保人员发生的高额医疗费用，按照规定标准予以保障。
-/

/- 补助和大病险的适用对象。统筹区内职工和城乡居民基本医保参保人依规定进入相应高额费用保障 -/
def highMedicalCostProtection (withinCoordinationArea employeePlan employeeHighCostSupport residentPlan residentSeriousIllnessInsurance meetsEligibilityRules : Bool) : Bool :=
  withinCoordinationArea && ((employeePlan && employeeHighCostSupport) || (residentPlan && residentSeriousIllnessInsurance)) && meetsEligibilityRules

theorem highMedicalCostProtectionBoundary :
    highMedicalCostProtection true true true true true true = true ∧ highMedicalCostProtection true true true true true false = false := by decide

example : highMedicalCostProtection true true true true true true = true := by decide
example : highMedicalCostProtection true true true true true false = false := by decide

/- 原文
第十一条　职工大额医疗费用补助费由用人单位和职工按照规定缴纳，灵活就业人员由个人按照规定自行缴纳。
城乡居民大病保险费从城乡居民基本医疗保险基金划拨，居民个人不缴费。
-/

/- 城乡居民大病保险资金来源。城乡居民大病保险费由基本医保基金划拨而非居民个人缴费 -/
def residentSeriousIllnessNoPersonalContribution (residentSeriousIllnessInsurance basicInsuranceFundAllocation residentPersonalContribution : Bool) : Bool :=
  residentSeriousIllnessInsurance && basicInsuranceFundAllocation && !residentPersonalContribution

theorem residentSeriousIllnessNoPersonalContributionBoundary :
    residentSeriousIllnessNoPersonalContribution true true false = true ∧ residentSeriousIllnessNoPersonalContribution true true true = false := by decide

example : residentSeriousIllnessNoPersonalContribution true true false = true := by decide
example : residentSeriousIllnessNoPersonalContribution true true true = false := by decide

/- 原文
第十二条　昆明市职工基本医疗保险费和职工大额医疗费用补助缴费基数和费率、城乡居民基本医疗保险的个人缴费标准和政府补助标准，依据经济社会发展水平、社会医疗保险基金运行等情况按照有关规定适时作相应调整。
-/

/- 缴费基数费率与补助标准调整依据。条列缴费和补助标准根据经济社会发展及医保基金运行等依法适时调整 -/
def medicalPremiumAdjustmentBasis (coveredPremiumOrSubsidyStandard economicSocialAssessment fundOperationsAssessment statutoryAdjustment : Bool) : Bool :=
  coveredPremiumOrSubsidyStandard && economicSocialAssessment && fundOperationsAssessment && statutoryAdjustment

theorem medicalPremiumAdjustmentBasisBoundary :
    medicalPremiumAdjustmentBasis true true true true = true ∧ medicalPremiumAdjustmentBasis true true true false = false := by decide

example : medicalPremiumAdjustmentBasis true true true true = true := by decide
example : medicalPremiumAdjustmentBasis true true true false = false := by decide

/- 原文
第十五条　参保人可以按照规定转换不同险种，并享受相应医疗保险待遇，但是转换前已经缴纳的基本医疗保险费不予退还。
-/

/- 险种转换前缴费不退还。参保人按规定转换险种后，转换前已缴基本医保费不退 -/
def preConversionPremiumRefundProhibited (insuredPerson switchedInsurance basicPremiumPaidBeforeSwitch : Bool) : Bool :=
  insuredPerson && switchedInsurance && basicPremiumPaidBeforeSwitch

theorem preConversionPremiumRefundProhibitedBoundary :
    preConversionPremiumRefundProhibited true true true = true ∧ preConversionPremiumRefundProhibited true true false = false := by decide

example : preConversionPremiumRefundProhibited true true true = true := by decide
example : preConversionPremiumRefundProhibited true true false = false := by decide

/- 原文
第二十一条　社会医疗保险基金由用人单位和参保人员缴纳的医疗保险费、政府补助资金、社会捐助资金、滞纳金、利息以及其他资金构成。
-/

/- 社会医疗保险基金构成。基金包括保险缴费、政府补助、社会捐助、滞纳金、利息及其他资金 -/
def medicalFundSources (socialMedicalInsuranceFund premium governmentSubsidy donation lateFee interest otherFunding : Bool) : Bool :=
  socialMedicalInsuranceFund && (premium || governmentSubsidy || donation || lateFee || interest || otherFunding)

theorem medicalFundSourcesBoundary :
    medicalFundSources true true true true true true true = true ∧ medicalFundSources false true true true true true true = false := by decide

example : medicalFundSources true true true true true true true = true := by decide
example : medicalFundSources false true true true true true true = false := by decide

/- 原文
第四十六条　生育保险按照国家和省、市有关规定与职工基本医疗保险合并实施。
-/

/- 生育保险合并实施。依据国家省市有关规定将生育保险与职工基本医保合并实施 -/
def maternityInsuranceIntegration (maternityInsurance employeeBasicMedicalInsurance combinedImplementationUnderRules : Bool) : Bool :=
  maternityInsurance && employeeBasicMedicalInsurance && combinedImplementationUnderRules

theorem maternityInsuranceIntegrationBoundary :
    maternityInsuranceIntegration true true true = true ∧ maternityInsuranceIntegration true true false = false := by decide

example : maternityInsuranceIntegration true true true = true := by decide
example : maternityInsuranceIntegration true true false = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市社会医疗保险条例»
