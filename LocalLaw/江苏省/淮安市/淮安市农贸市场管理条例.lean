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


/- 《淮安市农贸市场管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2022-06-07，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市农贸市场管理条例».Extra7

/- 原文
第七条　农贸市场发生重大传染病疫情等突发事件时，所在地县（区）人民政府应当统筹协调应急处置工作，市场监督管理、卫生健康、生态环境、应急管理等部门应当协同配合，依法履行应急处置职责。
-/

/- 农贸市场突发事件的行政协调与协同职责。以已认定发生市场突发事件为输入，所在地县区政府负责统筹协调，相关部门负责依法协同处置。 -/
inductive EmergencyActor where
  | localCountyOrDistrict | marketRegulation | health | environment | emergencyManagement
inductive EmergencyRole where
  | coordinate | cooperate
  deriving DecidableEq
def marketEmergencyRole (occurred : Bool) (actor : EmergencyActor) : Option EmergencyRole :=
  if occurred then
    match actor with
    | .localCountyOrDistrict => some .coordinate
    | _ => some .cooperate
  else none
theorem marketRegulatorCooperatesInEmergency :
    marketEmergencyRole true .marketRegulation = some .cooperate := rfl
example : marketEmergencyRole true .localCountyOrDistrict = some .coordinate := rfl
example : marketEmergencyRole false .environment ≠ some .cooperate := by decide

/- 原文
第十一条　商务部门制定农贸市场建设规范时，应当对下列事项作出规定：
（一）明确食品检测、消防安全、垃圾收集、污水油烟处理、水电气通信、安防监控、无障碍设施、停车场、公共厕所等设备设施的建设标准。
（二）划定场内鲜、活、生、熟、干、湿等功能交易区的布局。
（三）按照规定从事活禽交易的，设立与其他经营区域分离的独立经营区域，设置达到动物防疫条件的设施；活禽存栏、宰杀、销售区相对分离，设置消毒、通风、排水、废弃物处理等设施。
（四）设立经营鲜活水产、冰鲜水产、腌制食品的相对独立区域，设置防止污水、蓄水外溢与积水沉积的设施。
（五）设立相对独立的熟食制品经营区域，设置防尘、防蝇、防鼠、防虫等设施。
（六）法律、法规规定的其他事项。
-/

/- 农贸市场建设规范中的公共设施、交易区布局和分区事项。检查无障碍设施、停车场、公厕建设标准及功能交易区布局，鲜活水产等区域与熟食制品区域相对独立。 -/
def marketStandardSelectedCoverage
    (accessible parking toilets functionalLayout aquaticAndPickledArea preparedFoodArea : Bool) : Bool :=
  accessible && parking && toilets && functionalLayout && aquaticAndPickledArea && preparedFoodArea
theorem preparedFoodSeparationRequired (a p t f q : Bool) :
    marketStandardSelectedCoverage a p t f q false = false := by
  simp [marketStandardSelectedCoverage]
example : marketStandardSelectedCoverage true true true true true true = true := rfl
example : marketStandardSelectedCoverage true true true false true true = false := rfl

end LocalLaw.«江苏省».«淮安市».«淮安市农贸市场管理条例».Extra7
