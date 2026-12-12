import Std

/- 《江苏省专业技术人员继续教育条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
-/

namespace LocalLaw.«江苏省».«本级».«江苏省专业技术人员继续教育条例»

/- 原文
第十五条　专业技术人员脱产或者半脱产参加继续教育的，应当经所在单位同意；学习期间的工资福利待遇应当与在岗人员同等对待，但专业技术人员与本单位另有约定的除外。
-/

/- 脱产或半脱产继续教育待遇。脱产或半脱产须单位同意，期间工资福利应与在岗人员同等，另有约定时适用例外。 -/
def requiresEmployerConsent (fullTimeRelease partTimeRelease : Bool) : Bool :=
  fullTimeRelease || partTimeRelease

def requiresEqualPayAndBenefits (fullTimeRelease partTimeRelease separateAgreement : Bool) : Bool :=
  requiresEmployerConsent fullTimeRelease partTimeRelease && !separateAgreement

theorem separateAgreementPreservesConsentRequirement :
    requiresEmployerConsent false true = true ∧
    requiresEqualPayAndBenefits false true true = false := by decide

example : requiresEqualPayAndBenefits true false false = true := by decide
example : requiresEqualPayAndBenefits false false false = false := by decide

/- 原文
第二十一条　企业事业单位和其他社会组织继续教育经费在职工教育经费中列支。为开发新技术、研制新产品实施继续教育所需费用，可以在管理费用和项目资金中安排。
-/

/- 继续教育费用列支。单位继续教育费用在职工教育经费中列支，开发新技术或研制新产品所需费用可在管理费用和项目资金中安排。 -/
inductive EducationFundingSource where
  | staffEducation
  | managementExpenses
  | projectFunds

def allowsEducationFunding (forNewTechnology forNewProduct : Bool) :
    EducationFundingSource → Bool
  | .staffEducation => true
  | .managementExpenses | .projectFunds => forNewTechnology || forNewProduct

theorem newProductTrainingMayUseProjectFunds (forNewTechnology : Bool) :
    allowsEducationFunding forNewTechnology true .projectFunds = true := by
  simp [allowsEducationFunding]

example : allowsEducationFunding true false .managementExpenses = true := by decide
example : allowsEducationFunding false false .projectFunds = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省专业技术人员继续教育条例»
