import Std

/- 《苏州市长江防洪工程管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市长江防洪工程管理条例»

/- 原文
第六条　市人民政府水行政主管部门是本市行政区域内防洪工程的主管机关，对防洪工程实施统一管理和监督。
沿江各县级市人民政府水行政主管部门按照分级管理的权限及上级主管部门的统一规划和技术要求，负责本行政区域内防洪工程的管理，开展水下地形观测，监测河势变化趋势，采取防范措施排除险情，维护堤防安全和河势稳定。
-/

/- 水行政主管部门职责分工。市级部门统一管理监督，沿江县级市部门管理本行政区域内防洪工程并观测水下地形和监测河势 -/
inductive Article6Authority where
  | municipalWaterDepartment
  | riversideCountyCityWaterDepartment
  | other
  deriving DecidableEq

def article6UnifiedManagementAndSupervision (authority : Article6Authority)
    (withinSuzhou : Bool) : Bool :=
  match authority with
  | .municipalWaterDepartment => withinSuzhou
  | _ => false

def article6UnderwaterObservationAndRiverMonitoring
    (authority : Article6Authority) (withinOwnJurisdiction : Bool) : Bool :=
  match authority with
  | .riversideCountyCityWaterDepartment => withinOwnJurisdiction
  | _ => false

theorem countyObservationRequiresLocalJurisdiction (authority : Article6Authority)
    (withinOwnJurisdiction : Bool)
    (assigned : article6UnderwaterObservationAndRiverMonitoring authority withinOwnJurisdiction = true) :
    authority = .riversideCountyCityWaterDepartment ∧ withinOwnJurisdiction = true := by
  cases authority <;> simp_all [article6UnderwaterObservationAndRiverMonitoring]

example : article6UnderwaterObservationAndRiverMonitoring
    .riversideCountyCityWaterDepartment true = true := rfl
example : article6UnderwaterObservationAndRiverMonitoring
    .riversideCountyCityWaterDepartment false = false := rfl

/- 原文
第十四条　政府投资的防洪工程的建设、管理、维修和养护等所需经费，按照事权和财权相统一的原则，实行分级负担，并纳入各级政府财政年度预算安排。
单位自建的防洪工程，应当按照长江防洪标准和工程管理要求自行维修养护和除险加固。
-/

/- 政府投资项目所需经费。政府投资的工程建设、管理、维修和养护经费实行分级负担，并纳入各级政府财政年度预算安排 -/
def article14GovernmentFundingSatisfied (governmentInvested coveredExpense
    tieredByResponsibilitiesAndFinancialAuthority includedInAnnualBudgets : Bool) : Bool :=
  !(governmentInvested && coveredExpense) ||
    (tieredByResponsibilitiesAndFinancialAuthority && includedInAnnualBudgets)

theorem floodFundingRequiresAnnualBudget (tieredByResponsibilitiesAndFinancialAuthority : Bool) :
    article14GovernmentFundingSatisfied true true tieredByResponsibilitiesAndFinancialAuthority false =
      false := by
  simp [article14GovernmentFundingSatisfied]

example : article14GovernmentFundingSatisfied true true true true = true := rfl
example : article14GovernmentFundingSatisfied true true false true = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市长江防洪工程管理条例»
