import Std

/- 《石家庄市城市供水用水管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-02-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市供水用水管理条例»

/- 原文
第十一条　城市公共供水设施建设、更新改造应当以政府投入为主，城市公共供水设施建设和改造项目应当纳入城市建设投资计划和年度财政预算。
-/

/- 公共供水项目资金和计划。城市公共供水设施建设、更新改造以政府投入为主，相关项目纳入城市建设投资计划和年度财政预算 -/
def article11Fulfilled (publicSupply construction renovation primarilyGovernmentFunded
    inInvestmentPlan inAnnualBudget : Bool) : Bool :=
  !(publicSupply && (construction || renovation)) ||
    (primarilyGovernmentFunded && inInvestmentPlan && inAnnualBudget)

theorem article11_annual_budget_required (construction renovation : Bool)
    (covered : (construction || renovation) = true) :
    article11Fulfilled true construction renovation true true false = false := by
  simp [article11Fulfilled, covered]

example : article11Fulfilled true false true true true true = true := by decide
example : article11Fulfilled true true false true true false = false := by decide

/- 原文
第二十八条　城市供水依法实行政府定价，按照用水性质分类定价。城市供水价格应当遵循"补偿成本、合理收益、节约用水、公平负担"的原则制定。居民生活用水保本微利、其它用水合理计价。
县级以上人民政府价格行政主管部门制定或者调整城市公共供水价格时，应当实行供水单位成本公开和定价成本监审公开制度，依法组织听证，向社会公布。
-/

/- 公共供水定价程序。县级以上价格行政主管部门制定或调整城市公共供水价格时，须公开供水单位成本和定价成本监审，依法组织听证并向社会公布 -/
def article28ProcedureFulfilled (competentPriceAuthority publicSupplyPrice setting adjusting
    supplierCostsPublic pricingCostReviewPublic lawfulHearing announced : Bool) : Bool :=
  !(competentPriceAuthority && publicSupplyPrice && (setting || adjusting)) ||
    (supplierCostsPublic && pricingCostReviewPublic && lawfulHearing && announced)

theorem article28_hearing_required (setting adjusting : Bool)
    (covered : (setting || adjusting) = true) :
    article28ProcedureFulfilled true true setting adjusting true true false true = false := by
  simp [article28ProcedureFulfilled, covered]

example : article28ProcedureFulfilled true true true false true true true true = true := by decide
example : article28ProcedureFulfilled true true false true true true false true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市供水用水管理条例»


/- 《石家庄市城市供水用水管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-02-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市供水用水管理条例».Extra47

/- 原文
第四十七条　新建、改建、扩建的城市供水管道，在投入使用或者与城市公共供水管网系统连接前，应当进行清洗消毒，并经具有相应资质的水质检测机构检测合格后，方可投入使用。
-/

/- 城市供水管投用前合规条件。新改扩建管道完成投用前法定准备且有资质机构水质检测合格才投用 -/
def newWaterPipeActivationGate (newChangedOrExpandedWaterPipe requiredPreparations qualifiedTestingInstitution passedWaterQualityTest : Bool) : Bool :=
  newChangedOrExpandedWaterPipe && requiredPreparations && qualifiedTestingInstitution && passedWaterQualityTest

theorem newWaterPipeActivationGateBoundary :
    newWaterPipeActivationGate true true true true = true ∧ newWaterPipeActivationGate true true true false = false := by decide

example : newWaterPipeActivationGate true true true true = true := by decide
example : newWaterPipeActivationGate true true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市供水用水管理条例».Extra47
