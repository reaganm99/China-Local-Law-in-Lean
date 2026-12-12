import Std

/- 《无锡市体育经营活动管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市体育经营活动管理条例»

/- 原文
第八条　大型体育赛事活动组织者应当和参与者协商投保体育意外伤害保险，高危险性体育赛事活动组织者应当投保体育意外伤害保险，高危险性体育项目经营者应当投保体育意外伤害保险和场所责任保险。
鼓励其他体育经营活动经营者投保体育意外伤害保险和场所责任保险。
-/

/- 体育经营保险。大型赛事组织者须与参与者协商投保体育意外伤害险，高危险性赛事组织者须投保该险，高危险性项目经营者须投保该险及场所责任险。 -/
def sportsInsuranceDuties (largeEventOrganizer highRiskEventOrganizer
    highRiskProjectOperator : Bool) : Bool × Bool × Bool :=
  (largeEventOrganizer, highRiskEventOrganizer || highRiskProjectOperator,
    highRiskProjectOperator)

theorem highRiskProjectRequiresBothPolicies (largeEventOrganizer highRiskEventOrganizer : Bool) :
    sportsInsuranceDuties largeEventOrganizer highRiskEventOrganizer true =
      (largeEventOrganizer, true, true) := by
  cases highRiskEventOrganizer <;> rfl

example : sportsInsuranceDuties true true false = (true, true, false) := by decide
example : sportsInsuranceDuties true false false = (true, false, false) := by decide

/- 原文
第十条　经营者应当为参加体育活动的老年人、残疾人等提供必要帮助。
经营者向未成年人提供服务时，应当采取适合未成年人身心特点的管理措施，必要时要求监护人陪同或者签署知情同意书。
-/

/- 未成年人体育经营服务。向未成年人提供服务应采取适龄管理措施，必要时要求监护人陪同或者签署知情同意书。 -/
def minorSportsServiceComplies (minorService ageAppropriateManagement guardianMeasureNecessary
    guardianAccompanies guardianSignsConsent : Bool) : Bool :=
  !minorService ||
    (ageAppropriateManagement &&
      (!guardianMeasureNecessary || guardianAccompanies || guardianSignsConsent))

theorem necessaryGuardianMeasureNeedsEitherAlternative (accompanies signsConsent : Bool) :
    minorSportsServiceComplies true true true accompanies signsConsent =
      (accompanies || signsConsent) := by
  rfl

example : minorSportsServiceComplies true true true false true = true := by decide
example : minorSportsServiceComplies true true true false false = false := by decide
example : minorSportsServiceComplies true false false true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市体育经营活动管理条例»
