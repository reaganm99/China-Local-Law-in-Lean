import Std

/- 《苏州市客运出租汽车管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2026-01-29，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市客运出租汽车管理条例»

/- 原文
第十一条　巡游车车辆经营权实行无偿、有期限使用制度。
新增车辆经营权由交通运输部门根据综合交通运输发展规划、客运出租汽车市场供需状况，依法按照公开、公平、公正的原则配置。
-/

/- 第二款新增经营权配置。交通运输部门依据发展规划和供需状况配置新增经营权，并遵循公开、公平、公正原则 -/
def newTaxiAllocationMeetsListedRequirements (transportDepartment followsPlan considersDemand
    openProcess fair impartial : Bool) : Bool :=
  transportDepartment && followsPlan && considersDemand && openProcess && fair && impartial

theorem newTaxiAllocationRequiresImpartiality (impartial : Bool) :
    newTaxiAllocationMeetsListedRequirements true true true true true impartial = impartial := by
  cases impartial <;> rfl

example : newTaxiAllocationMeetsListedRequirements true true true true true true = true := rfl
example : newTaxiAllocationMeetsListedRequirements true false true true true true = false := rfl

/- 原文
第三十五条　市场监督管理部门依法查处客运出租汽车经营中的不正当竞争、消费欺诈、价格违法、广告违法以及非法改装、破坏或者使用未经检定合格的计程计价设备等违法行为。
税务部门依法查处不按照规定开具发票等违法行为。
公安机关依法查处客运出租汽车行业治安和道路交通安全等违法行为，做好驾驶员的核查和车辆管理工作。
-/

/- 第一、二款所列市场违法和开票违法的查处机关。市场监督管理部门负责不正当竞争、消费欺诈、价格违法和广告违法，税务部门负责未按规定开具发票 -/
inductive ListedTaxiCommercialViolation where
  | unfairCompetition | consumerFraud | unlawfulPricing | unlawfulAdvertising
  | noncompliantInvoicing
  deriving DecidableEq

inductive TaxiCommercialEnforcementDepartment where
  | marketRegulation | tax
  deriving DecidableEq

def listedTaxiCommercialEnforcementDepartment :
    ListedTaxiCommercialViolation → TaxiCommercialEnforcementDepartment
  | .noncompliantInvoicing => .tax
  | .unfairCompetition | .consumerFraud | .unlawfulPricing | .unlawfulAdvertising =>
      .marketRegulation

theorem taxEnforcementForInvoiceViolation (violation : ListedTaxiCommercialViolation) :
    listedTaxiCommercialEnforcementDepartment violation = .tax ↔
      violation = .noncompliantInvoicing := by
  cases violation <;> decide

example : listedTaxiCommercialEnforcementDepartment .unlawfulPricing = .marketRegulation := rfl
example : listedTaxiCommercialEnforcementDepartment .noncompliantInvoicing ≠ .marketRegulation := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市客运出租汽车管理条例»
