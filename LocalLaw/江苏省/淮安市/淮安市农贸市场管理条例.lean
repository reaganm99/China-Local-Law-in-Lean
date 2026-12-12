import Std

/- 《淮安市农贸市场管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2022-06-07，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市农贸市场管理条例»

/- 原文
第九条　市、县人民政府编制国土空间规划时，应当为农贸市场及其配套设施建设预留空间，在实施新城区建设和旧城区改造时，应当将农贸市场及其配套设施作为公共服务设施统筹规划建设。
-/

/- 市、县人民政府的农贸市场规划职责。编制国土空间规划时预留农贸市场及配套设施建设空间，实施新城区建设和旧城区改造时统筹规划建设。 -/
def mustReserveMarketSpace (cityOrCountyGovernment preparesSpatialPlan : Bool) : Bool :=
  cityOrCountyGovernment && preparesSpatialPlan

def marketSpaceReservationComplete (marketSpace supportingFacilitySpace : Bool) : Bool :=
  marketSpace && supportingFacilitySpace

def mustPlanMarketAsPublicFacility (buildsNewUrbanArea renewsOldUrbanArea : Bool) : Bool :=
  buildsNewUrbanArea || renewsOldUrbanArea

theorem planningAndRenewalTriggerBothDuties (buildsNewArea : Bool) :
    mustReserveMarketSpace true true = true ∧
      mustPlanMarketAsPublicFacility buildsNewArea true = true := by
  cases buildsNewArea <;> decide

example : marketSpaceReservationComplete true true = true := by decide
example : mustReserveMarketSpace true false = false := by decide
example : marketSpaceReservationComplete true false = false := by decide
example : marketSpaceReservationComplete false true = false := by decide
example : mustPlanMarketAsPublicFacility true false = true := by decide
example : mustPlanMarketAsPublicFacility false false = false := by decide

/- 原文
第十条　编制农贸市场专项规划应当统筹考虑人口密度、服务半径、消费需求、疫情防控等因素，按照统一规划、合理布局、方便群众、利于交易的原则，合理规划不同规模的农贸市场。
-/

/- 专项规划的行政编制职责中三项布局因素。编制农贸市场专项规划应统筹考虑人口密度、服务半径及消费需求等因素。 -/
def satisfiesMarketLayoutFactors (populationDensity serviceRadius consumerDemand : Bool) :
    Bool :=
  populationDensity && serviceRadius && consumerDemand

theorem omittingServiceRadiusFailsLayoutFactors (density demand : Bool) :
    satisfiesMarketLayoutFactors density false demand = false := by
  cases density <;> cases demand <;> rfl

example : satisfiesMarketLayoutFactors true true true = true := by decide
example : satisfiesMarketLayoutFactors true true false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市农贸市场管理条例»
