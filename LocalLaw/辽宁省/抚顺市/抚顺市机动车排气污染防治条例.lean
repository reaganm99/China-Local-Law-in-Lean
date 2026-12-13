import Std

/- 《抚顺市机动车排气污染防治条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2019-07-30，施行日 2019-07-30，修正说明所列抚顺市制定机关，档案题头机关有异，按2019年修正文本建模
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ec9376d146f2
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市机动车排气污染防治条例»

/- 原文
第十四条　机动车由外地转入本市的，应当符合机动车污染物排放标准，在办理注册登记手续时，应当出具有效期内的环保检验合格证明。未提供环保检验合格证明的，公安交通管理部门不予办理机动车注册登记手续。
-/

/- 外地机动车转入的注册登记条件。转入本市的机动车应当符合排放标准，并在办理注册登记时出具有效期内的环保检验合格证明 -/
def transferRegistrationConditions (meetsEmissionStandard hasValidInspectionProof : Bool) : Bool :=
  meetsEmissionStandard && hasValidInspectionProof

theorem transferWithoutValidProofFails (meetsEmissionStandard : Bool) :
    transferRegistrationConditions meetsEmissionStandard false = false := by
  cases meetsEmissionStandard <;> rfl

example : transferRegistrationConditions true true = true := by decide
example : transferRegistrationConditions true false = false := by decide
example : transferRegistrationConditions false true = false := by decide

/- 原文
第二十条　机动车经环保检验不符合机动车污染物排放标准的，生态环境行政主管部门责令限期维修治理并进行复检。
经维修治理仍无法达到制造当时污染物排放标准的，应当按照国家机动车报废制度予以报废。
-/

/- 环保检验后的限期维修复检与报废。环保检验不达标触发限期维修治理和复检，经过维修治理后仍达不到制造当时排放标准触发报废 -/
def repairOrderComplete (failed deadlineRepairOrdered retestOrdered : Bool) : Bool :=
  !failed || (deadlineRepairOrdered && retestOrdered)

def requiresScrappingAfterRepair (repairCompleted meetsOriginalStandard : Bool) : Bool :=
  repairCompleted && !meetsOriginalStandard

theorem noScrappingTriggerBeforeRepair (meetsOriginalStandard : Bool) :
    requiresScrappingAfterRepair false meetsOriginalStandard = false := rfl

example : repairOrderComplete true true true = true := by decide
example : repairOrderComplete true true false = false := by decide
example : repairOrderComplete true false true = false := by decide
example : requiresScrappingAfterRepair true false = true := by decide
example : requiresScrappingAfterRepair true true = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市机动车排气污染防治条例»


/- 《抚顺市机动车排气污染防治条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2019-07-30，施行日 2019-07-30，修正说明所列抚顺市制定机关，档案题头机关有异，按2019年修正文本建模
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ec9376d146f2
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市机动车排气污染防治条例».Extra1

/- 原文
第一条　为防治机动车排气污染，保护和改善大气环境，保障人体健康，促进经济、环境和社会协调发展，根据《中华人民共和国大气污染防治法》和有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。防治排气污染、保护和改善大气环境、保障人体健康、促进经济环境社会协调发展为并列目的。 -/
def coversPurposes (prevention : Bool) (atmosphere : Bool) (health : Bool) (coordination : Bool) : Bool := prevention && atmosphere && health && coordination

theorem coversPurposes_criterion (prevention : Bool) (atmosphere : Bool) (health : Bool) (coordination : Bool) :
    coversPurposes prevention atmosphere health coordination = true ↔ (prevention && atmosphere && health && coordination) = true := by
  simp [coversPurposes]

example : coversPurposes true true true true = true := by decide
example : coversPurposes true true false true = false := by decide

/- 原文
第二条　本市市区内的机动车排气污染防治适用本条例。
本条例所称机动车，是指以燃油、燃气为动力能源或者辅助动力的各种车辆、非道路移动机械，铁路机车除外。
本条例所称机动车排气污染，是指机动车使用或者上路行驶向大气环境排放污染物所造成的污染。
-/

/- 地域、机动车与污染定义。市区内适用。燃油或燃气提供主动力或辅助动力的车辆和非道路移动机械属于机动车，铁路机车除外。污染须系使用或上路行驶排放所造成。 -/
def exhaustPollutionInScope (urban : Bool) (vehicleOrNonroad : Bool) (fuelOrGasPower : Bool) (rail : Bool) (use : Bool) (road : Bool) (causedAtmosphericPollution : Bool) : Bool := urban && vehicleOrNonroad && fuelOrGasPower && !rail && (use || road) && causedAtmosphericPollution

theorem exhaustPollutionInScope_criterion (urban : Bool) (vehicleOrNonroad : Bool) (fuelOrGasPower : Bool) (rail : Bool) (use : Bool) (road : Bool) (causedAtmosphericPollution : Bool) :
    exhaustPollutionInScope urban vehicleOrNonroad fuelOrGasPower rail use road causedAtmosphericPollution = true ↔ (urban && vehicleOrNonroad && fuelOrGasPower && !rail && (use || road) && causedAtmosphericPollution) = true := by
  simp [exhaustPollutionInScope]

example : exhaustPollutionInScope true true true false false true true = true := by decide
example : exhaustPollutionInScope true true true true false true true = false := by decide

/- 原文
第三条　市生态环境行政主管部门负责对全市机动车排气污染防治工作实施统一监督管理。
公安、交通、市场监督管理等部门应当按照各自职责，对机动车排气污染防治实施监督管理。
-/

/- 监管职责。市生态环境主管部门统一监管，公安交通市场监督管理等部门按各自职责监管。 -/
def hasSupervisoryDuty (municipalEcology : Bool) (relevantDepartment : Bool) (withinDuties : Bool) : Bool := municipalEcology || (relevantDepartment && withinDuties)

theorem hasSupervisoryDuty_criterion (municipalEcology : Bool) (relevantDepartment : Bool) (withinDuties : Bool) :
    hasSupervisoryDuty municipalEcology relevantDepartment withinDuties = true ↔ (municipalEcology || (relevantDepartment && withinDuties)) = true := by
  simp [hasSupervisoryDuty]

example : hasSupervisoryDuty false true true = true := by decide
example : hasSupervisoryDuty false true false = false := by decide

/- 原文
第四条　市人民政府应当将机动车排气污染防治纳入环境保护规划、综合交通规划和环境保护目标责任内容，统筹机动车定期检验工作，鼓励具备资质的社会机构参与机动车检验，协调机动车排气污染防治工作，优先发展公共交通，推广使用低污染环保车型及清洁车用能源，减少机动车排气污染。
-/

/- 市政府职责。市政府须纳入三类规划责任内容、统筹定检、鼓励有资质机构参与、协调防治、优先公交并推广低污染车型与清洁车用能源。 -/
def fulfillsPlanningDuties (environmentPlan : Bool) (transportPlan : Bool) (environmentTargets : Bool) (coordinateInspections : Bool) (qualifiedParticipation : Bool) (coordinatePrevention : Bool) (prioritizeTransit : Bool) (promoteVehicles : Bool) (promoteEnergy : Bool) : Bool := environmentPlan && transportPlan && environmentTargets && coordinateInspections && qualifiedParticipation && coordinatePrevention && prioritizeTransit && promoteVehicles && promoteEnergy

theorem fulfillsPlanningDuties_criterion (environmentPlan : Bool) (transportPlan : Bool) (environmentTargets : Bool) (coordinateInspections : Bool) (qualifiedParticipation : Bool) (coordinatePrevention : Bool) (prioritizeTransit : Bool) (promoteVehicles : Bool) (promoteEnergy : Bool) :
    fulfillsPlanningDuties environmentPlan transportPlan environmentTargets coordinateInspections qualifiedParticipation coordinatePrevention prioritizeTransit promoteVehicles promoteEnergy = true ↔ (environmentPlan && transportPlan && environmentTargets && coordinateInspections && qualifiedParticipation && coordinatePrevention && prioritizeTransit && promoteVehicles && promoteEnergy) = true := by
  simp [fulfillsPlanningDuties]

example : fulfillsPlanningDuties true true true true true true true true true = true := by decide
example : fulfillsPlanningDuties true true false true true true true true true = false := by decide

/- 原文
第五条　任何单位和个人均有权对机动车排气污染行为进行投诉和举报。
对机动车排气污染防治做出显著成绩的单位和个人，由市人民政府给予表彰或者奖励。
预防与控制
-/

/- 投诉举报和表彰奖励。单位、个人均可就排气污染行为投诉举报；单位或个人取得显著防治成绩，由市政府表彰或奖励。 -/
def eligibleForRecognition (unitOrIndividual : Bool) (significantContribution : Bool) : Bool := unitOrIndividual && significantContribution

theorem eligibleForRecognition_criterion (unitOrIndividual : Bool) (significantContribution : Bool) :
    eligibleForRecognition unitOrIndividual significantContribution = true ↔ (unitOrIndividual && significantContribution) = true := by
  simp [eligibleForRecognition]

example : eligibleForRecognition true true = true := by decide
example : eligibleForRecognition true false = false := by decide

def mayReportExhaustPollution (unitOrIndividual : Bool) (exhaustPollutionConduct : Bool) : Bool := unitOrIndividual && exhaustPollutionConduct

example : mayReportExhaustPollution true true = true := by decide
example : mayReportExhaustPollution true false = false := by decide

/- 原文
第六条　机动车向大气排放污染物不得超过国家和省规定的污染物排放标准。
-/

/- 机动车大气污染物排放。对大气排放须同时满足国家、省污染物排放标准。 -/
def compliesWithEmissionCeilings (withinNational : Bool) (withinProvincial : Bool) : Bool := withinNational && withinProvincial

theorem compliesWithEmissionCeilings_criterion (withinNational : Bool) (withinProvincial : Bool) :
    compliesWithEmissionCeilings withinNational withinProvincial = true ↔ (withinNational && withinProvincial) = true := by
  simp [compliesWithEmissionCeilings]

example : compliesWithEmissionCeilings true true = true := by decide
example : compliesWithEmissionCeilings true false = false := by decide

/- 原文
第七条　禁止生产、销售不符合机动车污染物排放标准的机动车。
-/

/- 生产销售禁令。生产或销售不符合机动车排放标准的机动车均被禁止。 -/
def prohibitedVehicleSupply (produce : Bool) (sell : Bool) (meetsStandard : Bool) : Bool := (produce || sell) && !meetsStandard

theorem prohibitedVehicleSupply_criterion (produce : Bool) (sell : Bool) (meetsStandard : Bool) :
    prohibitedVehicleSupply produce sell meetsStandard = true ↔ ((produce || sell) && !meetsStandard) = true := by
  simp [prohibitedVehicleSupply]

example : prohibitedVehicleSupply false true false = true := by decide
example : prohibitedVehicleSupply true false true = false := by decide

/- 原文
第八条　禁止不符合污染物排放标准的机动车进入二手车市场进行交易。
-/

/- 二手车交易。不符合排放标准的机动车不得进入二手车市场进行交易。 -/
def prohibitedSecondhandTrade (entersUsedMarket : Bool) (forTrade : Bool) (meetsStandard : Bool) : Bool := entersUsedMarket && forTrade && !meetsStandard

theorem prohibitedSecondhandTrade_criterion (entersUsedMarket : Bool) (forTrade : Bool) (meetsStandard : Bool) :
    prohibitedSecondhandTrade entersUsedMarket forTrade meetsStandard = true ↔ (entersUsedMarket && forTrade && !meetsStandard) = true := by
  simp [prohibitedSecondhandTrade]

example : prohibitedSecondhandTrade true true false = true := by decide
example : prohibitedSecondhandTrade true false false = false := by decide

/- 原文
第九条　报废机动车回收企业拆解报废机动车，应当采取有效措施，防治污染。
禁止报废机动车使用或者上路行驶。
-/

/- 拆解污染与报废车使用。报废机动车回收企业拆解时必须采取有效防污措施；报废机动车不得使用或者上路。 -/
def violatesScrapRule (recycler : Bool) (dismantles : Bool) (effectivePrevention : Bool) (scrapped : Bool) (use : Bool) (road : Bool) : Bool := (recycler && dismantles && scrapped && !effectivePrevention) || (scrapped && (use || road))

theorem violatesScrapRule_criterion (recycler : Bool) (dismantles : Bool) (effectivePrevention : Bool) (scrapped : Bool) (use : Bool) (road : Bool) :
    violatesScrapRule recycler dismantles effectivePrevention scrapped use road = true ↔ ((recycler && dismantles && scrapped && !effectivePrevention) || (scrapped && (use || road))) = true := by
  simp [violatesScrapRule]

example : violatesScrapRule false false true true false true = true := by decide
example : violatesScrapRule true true true true false false = false := by decide

/- 原文
第十条　禁止生产、销售不符合国家标准的车用燃油。
-/

/- 车用燃油。禁止生产或销售不符合国家标准的车用燃油。 -/
def prohibitedFuelSupply (vehicleFuel : Bool) (produce : Bool) (sell : Bool) (meetsNational : Bool) : Bool := vehicleFuel && (produce || sell) && !meetsNational

theorem prohibitedFuelSupply_criterion (vehicleFuel : Bool) (produce : Bool) (sell : Bool) (meetsNational : Bool) :
    prohibitedFuelSupply vehicleFuel produce sell meetsNational = true ↔ (vehicleFuel && (produce || sell) && !meetsNational) = true := by
  simp [prohibitedFuelSupply]

example : prohibitedFuelSupply true true false false = true := by decide
example : prohibitedFuelSupply false true false false = false := by decide

/- 原文
第十一条　机动车所有人或者使用人应当定期维护和保养机动车，不得拆除、闲置在用机动车排气污染控制装置。
-/

/- 维护保养与控制装置。所有人或者使用人须定期维护保养，不得拆除或闲置在用机动车排气污染控制装置。 -/
def violatesMaintenanceDuty (ownerOrUser : Bool) (regularMaintenance : Bool) (inUse : Bool) (removesControl : Bool) (idlesControl : Bool) : Bool := ownerOrUser && (!regularMaintenance || (inUse && (removesControl || idlesControl)))

theorem violatesMaintenanceDuty_criterion (ownerOrUser : Bool) (regularMaintenance : Bool) (inUse : Bool) (removesControl : Bool) (idlesControl : Bool) :
    violatesMaintenanceDuty ownerOrUser regularMaintenance inUse removesControl idlesControl = true ↔ (ownerOrUser && (!regularMaintenance || (inUse && (removesControl || idlesControl)))) = true := by
  simp [violatesMaintenanceDuty]

example : violatesMaintenanceDuty true true true false true = true := by decide
example : violatesMaintenanceDuty true true false true false = false := by decide

/- 原文
第十二条　对在用机动车实行机动车环保检验管理制度。
未进行机动车环保检验或者检验不合格的机动车，不得使用或者上路行驶。公安交通管理部门不予办理机动车安全技术定期检验手续。
-/

/- 在用机动车环保检验。未检或不合格者不得使用或上路，公安交通管理部门不予办理安全技术定检手续。 -/
def blocksUseAndSafetyInspection (environmentalTest : Bool) (passed : Bool) : Bool := !environmentalTest || !passed

theorem blocksUseAndSafetyInspection_criterion (environmentalTest : Bool) (passed : Bool) :
    blocksUseAndSafetyInspection environmentalTest passed = true ↔ (!environmentalTest || !passed) = true := by
  simp [blocksUseAndSafetyInspection]

example : blocksUseAndSafetyInspection false false = true := by decide
example : blocksUseAndSafetyInspection true true = false := by decide

/- 原文
第十三条　初次注册登记的机动车应当是列入国家发布的环保达标车型名录的机动车。列入该名录的，机动车环保检测机构免于机动车环保检验。未列入该名录的，公安交通管理部门不予办理机动车注册登记手续。
-/

/- 初次注册登记及免检。初次登记时，列入国家发布环保达标车型名录的免于环保检验，未列入的公安交通管理部门不办理机动车注册登记。 -/
def blocksInitialRegistration (initialRegistration : Bool) (nationallyListed : Bool) : Bool := initialRegistration && !nationallyListed

theorem blocksInitialRegistration_criterion (initialRegistration : Bool) (nationallyListed : Bool) :
    blocksInitialRegistration initialRegistration nationallyListed = true ↔ (initialRegistration && !nationallyListed) = true := by
  simp [blocksInitialRegistration]

example : blocksInitialRegistration true false = true := by decide
example : blocksInitialRegistration true true = false := by decide

def exemptFromInitialEnvironmentalTest (initialRegistration : Bool) (nationallyListed : Bool) : Bool := initialRegistration && nationallyListed

example : exemptFromInitialEnvironmentalTest true true = true := by decide
example : exemptFromInitialEnvironmentalTest true false = false := by decide

/- 原文
第十五条　市人民政府可以根据大气环境质量状况、道路交通情况和不同类别机动车排气污染程度，对机动车采取限制通行区域、通行时间等交通管理措施。
-/

/- 市政府交通管理裁量。市政府可以依据环境质量、道路交通状况与各类别机动车污染程度采取通行区域、时间等管制。 -/
def withinTrafficMeasureDiscretion (municipalGovernment : Bool) (considersAir : Bool) (considersRoads : Bool) (considersVehicleCategories : Bool) (trafficMeasure : Bool) : Bool := municipalGovernment && considersAir && considersRoads && considersVehicleCategories && trafficMeasure

theorem withinTrafficMeasureDiscretion_criterion (municipalGovernment : Bool) (considersAir : Bool) (considersRoads : Bool) (considersVehicleCategories : Bool) (trafficMeasure : Bool) :
    withinTrafficMeasureDiscretion municipalGovernment considersAir considersRoads considersVehicleCategories trafficMeasure = true ↔ (municipalGovernment && considersAir && considersRoads && considersVehicleCategories && trafficMeasure) = true := by
  simp [withinTrafficMeasureDiscretion]

example : withinTrafficMeasureDiscretion true true true true true = true := by decide
example : withinTrafficMeasureDiscretion true true false true true = false := by decide

/- 原文
第十六条　市生态环境行政主管部门应当会同公安、交通等部门建立机动车排气污染防治信息共享平台，定期向社会公布机动车排气污染检验情况。
检验与治理
-/

/- 信息共享和检验公布。市生态环境主管部门应会同公安、交通等部门建立共享平台并定期向社会公布检验情况。 -/
def fulfillsDisclosureDuty (interdepartmentalPlatform : Bool) (regularPublicResults : Bool) : Bool := interdepartmentalPlatform && regularPublicResults

theorem fulfillsDisclosureDuty_criterion (interdepartmentalPlatform : Bool) (regularPublicResults : Bool) :
    fulfillsDisclosureDuty interdepartmentalPlatform regularPublicResults = true ↔ (interdepartmentalPlatform && regularPublicResults) = true := by
  simp [fulfillsDisclosureDuty]

example : fulfillsDisclosureDuty true true = true := by decide
example : fulfillsDisclosureDuty true false = false := by decide

/- 原文
第十七条　机动车环保检验分为环保定期检验、抽检和复检。
机动车环保检验执行国家和省颁布的排放标准和检验方法。
-/

/- 环保检验分类、标准与方法。环保检验分定检、抽检、复检，并执行国家和省颁布的排放标准及检验方法。 -/
def validInspectionBasis (periodic : Bool) (spot : Bool) (retest : Bool) (nationalStandards : Bool) (provincialStandards : Bool) (nationalMethods : Bool) (provincialMethods : Bool) : Bool := (periodic || spot || retest) && nationalStandards && provincialStandards && nationalMethods && provincialMethods

theorem validInspectionBasis_criterion (periodic : Bool) (spot : Bool) (retest : Bool) (nationalStandards : Bool) (provincialStandards : Bool) (nationalMethods : Bool) (provincialMethods : Bool) :
    validInspectionBasis periodic spot retest nationalStandards provincialStandards nationalMethods provincialMethods = true ↔ ((periodic || spot || retest) && nationalStandards && provincialStandards && nationalMethods && provincialMethods) = true := by
  simp [validInspectionBasis]

example : validInspectionBasis false true false true true true true = true := by decide
example : validInspectionBasis false true false true true true false = false := by decide

/- 原文
第十八条　生态环境行政主管部门会同公安交通管理部门可以对在道路上行驶的排放明显可见污染物的机动车实施抽检。但不得妨碍道路交通安全。
生态环境行政主管部门可以在机动车停放地对机动车的污染物排放状况进行抽检。
机动车驾驶人应当配合机动车污染物排放检查工作。
-/

/- 道路与停放地抽检。生态环境主管部门会同公安交通管理部门可抽检道路上行驶且排放明显可见污染物的机动车，不得妨碍道路交通安全；可在停放地抽检，驾驶人须配合排放检查。 -/
def spotCheckPermitted (environmentAgency : Bool) (road : Bool) (moving : Bool) (visible : Bool) (jointTrafficPolice : Bool) (impedesSafety : Bool) (parkingLocation : Bool) : Bool := environmentAgency && ((road && moving && visible && jointTrafficPolice && !impedesSafety) || parkingLocation)

theorem spotCheckPermitted_criterion (environmentAgency : Bool) (road : Bool) (moving : Bool) (visible : Bool) (jointTrafficPolice : Bool) (impedesSafety : Bool) (parkingLocation : Bool) :
    spotCheckPermitted environmentAgency road moving visible jointTrafficPolice impedesSafety parkingLocation = true ↔ (environmentAgency && ((road && moving && visible && jointTrafficPolice && !impedesSafety) || parkingLocation)) = true := by
  simp [spotCheckPermitted]

example : spotCheckPermitted true true true true true false false = true := by decide
example : spotCheckPermitted true true true true true true false = false := by decide

def mustCooperateWithEmissionInspection (driver : Bool) (emissionInspection : Bool) : Bool := driver && emissionInspection

example : mustCooperateWithEmissionInspection true true = true := by decide
example : mustCooperateWithEmissionInspection false true = false := by decide

/- 原文
第十九条　生态环境行政主管部门对机动车污染物排放进行抽检，应当当场出具抽检报告。
-/

/- 当场出具报告。生态环境主管部门抽检机动车污染物排放时，应当当场出具抽检报告。 -/
def violatesReportDuty (environmentAgency : Bool) (emissionSpotCheck : Bool) (reportOnSite : Bool) : Bool := environmentAgency && emissionSpotCheck && !reportOnSite

theorem violatesReportDuty_criterion (environmentAgency : Bool) (emissionSpotCheck : Bool) (reportOnSite : Bool) :
    violatesReportDuty environmentAgency emissionSpotCheck reportOnSite = true ↔ (environmentAgency && emissionSpotCheck && !reportOnSite) = true := by
  simp [violatesReportDuty]

example : violatesReportDuty true true false = true := by decide
example : violatesReportDuty true false false = false := by decide

/- 原文
第二十一条　从事机动车环保检验机构应当符合国家和省生态环境行政主管部门有关机动车环保检验机构管理的规定，并且通过省级市场监督管理部门的计量认证。
机动车环保检验机构不得在检验中弄虚作假。
-/

/- 环保检验机构的资格与诚信。机构须符合国家和省生态环境管理规定、通过省级市场监督管理部门计量认证，且不得作假。 -/
def inspectionInstitutionComplies (nationalRules : Bool) (provincialRules : Bool) (provincialCertification : Bool) (honest : Bool) : Bool := nationalRules && provincialRules && provincialCertification && honest

theorem inspectionInstitutionComplies_criterion (nationalRules : Bool) (provincialRules : Bool) (provincialCertification : Bool) (honest : Bool) :
    inspectionInstitutionComplies nationalRules provincialRules provincialCertification honest = true ↔ (nationalRules && provincialRules && provincialCertification && honest) = true := by
  simp [inspectionInstitutionComplies]

example : inspectionInstitutionComplies true true true true = true := by decide
example : inspectionInstitutionComplies true true false true = false := by decide

/- 原文
第二十二条　机动车所有人、使用人有权选择有资质的环保检验单位进行机动车环保定期检验。
有关部门及其工作人员不得指定机动车环保定期检验和维修治理单位，不得要求购买、使用指定的治理机动车污染产品。
法律责任
-/

/- 定检选择及禁止指定。所有人、使用人有权选择有资质单位定检；有关部门及工作人员不得指定定检、维修治理单位，亦不得要求购买、使用指定治理产品。 -/
def violatesChoiceProtection (departmentOrStaff : Bool) (designatesInspector : Bool) (designatesRepair : Bool) (requiresPurchase : Bool) (requiresUse : Bool) : Bool := departmentOrStaff && (designatesInspector || designatesRepair || requiresPurchase || requiresUse)

theorem violatesChoiceProtection_criterion (departmentOrStaff : Bool) (designatesInspector : Bool) (designatesRepair : Bool) (requiresPurchase : Bool) (requiresUse : Bool) :
    violatesChoiceProtection departmentOrStaff designatesInspector designatesRepair requiresPurchase requiresUse = true ↔ (departmentOrStaff && (designatesInspector || designatesRepair || requiresPurchase || requiresUse)) = true := by
  simp [violatesChoiceProtection]

example : violatesChoiceProtection true false false false true = true := by decide
example : violatesChoiceProtection false true true true true = false := by decide

def mayChooseInspectionProvider (ownerOrUser : Bool) (qualifiedProvider : Bool) (periodicEnvironmentalInspection : Bool) : Bool := ownerOrUser && qualifiedProvider && periodicEnvironmentalInspection

example : mayChooseInspectionProvider true true true = true := by decide
example : mayChooseInspectionProvider true false true = false := by decide

/- 原文
第二十三条　违反本条例第七条规定，生产、销售不符合机动车污染物排放标准的机动车的，由生态环境行政主管部门责令停止违法行为，没收违法所得，并处违法所得1倍以下的罚款。
-/

/- 违反第七条的责任。生态环境主管部门责令停止、没收违法所得并处不超过违法所得一倍罚款。 -/
def vehicleSupplyPenalty (produce : Bool) (sell : Bool) (meetsStandard : Bool) : Bool := (produce || sell) && !meetsStandard

theorem vehicleSupplyPenalty_criterion (produce : Bool) (sell : Bool) (meetsStandard : Bool) :
    vehicleSupplyPenalty produce sell meetsStandard = true ↔ ((produce || sell) && !meetsStandard) = true := by
  simp [vehicleSupplyPenalty]

example : vehicleSupplyPenalty false true false = true := by decide
example : vehicleSupplyPenalty false false false = false := by decide
def vehicleSupplyPenaltyFine (amount base : Nat) : Bool :=
  decide (0 ≤ amount ∧ amount ≤ base)

theorem vehicleSupplyPenalty_fine_upper (amount base : Nat)
    (h : vehicleSupplyPenaltyFine amount base = true) : amount ≤ base := by
  simpa [vehicleSupplyPenaltyFine] using (show 0 ≤ amount ∧ amount ≤ base from of_decide_eq_true h) |>.2

example : vehicleSupplyPenaltyFine 1 1 = true := by decide
example : vehicleSupplyPenaltyFine 600000 1 = false := by decide

/- 原文
第二十四条　违反本条例第九条规定，报废机动车使用或者上路行驶的，由公安交通管理部门责令依法办理注销登记，并处2000元罚款。
-/

/- 违反第九条的责任。使用报废机动车或让其上路，由公安交通管理部门责令依法注销并处2000元罚款。 -/
def scrapUsePenalty (scrapped : Bool) (use : Bool) (road : Bool) : Bool := scrapped && (use || road)

theorem scrapUsePenalty_criterion (scrapped : Bool) (use : Bool) (road : Bool) :
    scrapUsePenalty scrapped use road = true ↔ (scrapped && (use || road)) = true := by
  simp [scrapUsePenalty]

example : scrapUsePenalty true false true = true := by decide
example : scrapUsePenalty false true true = false := by decide
def scrapUsePenaltyFine (amount _base : Nat) : Bool :=
  decide (2000 ≤ amount ∧ amount ≤ 2000)

theorem scrapUsePenalty_fine_upper (amount base : Nat)
    (h : scrapUsePenaltyFine amount base = true) : amount ≤ 2000 := by
  simpa [scrapUsePenaltyFine] using (show 2000 ≤ amount ∧ amount ≤ 2000 from of_decide_eq_true h) |>.2

example : scrapUsePenaltyFine 2000 1 = true := by decide
example : scrapUsePenaltyFine 600000 1 = false := by decide

/- 原文
第二十五条　违反本条例第十条规定，生产、销售不符合标准的机动车船和非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的，由县级以上市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额1倍以上3倍以下的罚款。
-/

/- 违反第十条的责任。生产、销售条文列明的不合标准燃料、油品、还原剂或添加剂，由县级以上市场监管部门责令改正，没收原材料、产品及违法所得，并按货值一至三倍罚款。 -/
def fuelProductPenalty (listedProduct : Bool) (produce : Bool) (sell : Bool) (meetsStandard : Bool) : Bool := listedProduct && (produce || sell) && !meetsStandard

theorem fuelProductPenalty_criterion (listedProduct : Bool) (produce : Bool) (sell : Bool) (meetsStandard : Bool) :
    fuelProductPenalty listedProduct produce sell meetsStandard = true ↔ (listedProduct && (produce || sell) && !meetsStandard) = true := by
  simp [fuelProductPenalty]

example : fuelProductPenalty true false true false = true := by decide
example : fuelProductPenalty true true false true = false := by decide
def fuelProductPenaltyFine (amount base : Nat) : Bool :=
  decide (base ≤ amount ∧ amount ≤ 3 * base)

theorem fuelProductPenalty_fine_upper (amount base : Nat)
    (h : fuelProductPenaltyFine amount base = true) : amount ≤ 3 * base := by
  simpa [fuelProductPenaltyFine] using (show base ≤ amount ∧ amount ≤ 3 * base from of_decide_eq_true h) |>.2

example : fuelProductPenaltyFine 1 1 = true := by decide
example : fuelProductPenaltyFine 600000 1 = false := by decide

/- 原文
第二十六条　违反本条例第十一条规定，擅自拆除、闲置在用机动车排气污染控制装置的，由生态环境行政主管部门责令限期改正，并处2000元罚款。
-/

/- 违反第十一条的责任。擅自拆除或闲置在用机动车污染控制装置的，由生态环境主管部门限期改正并处2000元罚款。 -/
def controlDevicePenalty (unauthorized : Bool) (inUse : Bool) (removes : Bool) (idles : Bool) : Bool := unauthorized && inUse && (removes || idles)

theorem controlDevicePenalty_criterion (unauthorized : Bool) (inUse : Bool) (removes : Bool) (idles : Bool) :
    controlDevicePenalty unauthorized inUse removes idles = true ↔ (unauthorized && inUse && (removes || idles)) = true := by
  simp [controlDevicePenalty]

example : controlDevicePenalty true true false true = true := by decide
example : controlDevicePenalty false true true false = false := by decide
def controlDevicePenaltyFine (amount _base : Nat) : Bool :=
  decide (2000 ≤ amount ∧ amount ≤ 2000)

theorem controlDevicePenalty_fine_upper (amount base : Nat)
    (h : controlDevicePenaltyFine amount base = true) : amount ≤ 2000 := by
  simpa [controlDevicePenaltyFine] using (show 2000 ≤ amount ∧ amount ≤ 2000 from of_decide_eq_true h) |>.2

example : controlDevicePenaltyFine 2000 1 = true := by decide
example : controlDevicePenaltyFine 600000 1 = false := by decide

/- 原文
第二十七条　违反本条例第十二条规定，机动车未经环保检验合格使用或者上路行驶的，由生态环境行政主管部门责令限期改正，并处500元罚款。
-/

/- 违反第十二条的责任。未经环保检验合格即使用或上路的，由生态环境主管部门限期改正并处罚500元。 -/
def untestedUsePenalty (passedEnvironmentalTest : Bool) (use : Bool) (road : Bool) : Bool := !passedEnvironmentalTest && (use || road)

theorem untestedUsePenalty_criterion (passedEnvironmentalTest : Bool) (use : Bool) (road : Bool) :
    untestedUsePenalty passedEnvironmentalTest use road = true ↔ (!passedEnvironmentalTest && (use || road)) = true := by
  simp [untestedUsePenalty]

example : untestedUsePenalty false false true = true := by decide
example : untestedUsePenalty false false false = false := by decide
def untestedUsePenaltyFine (amount _base : Nat) : Bool :=
  decide (500 ≤ amount ∧ amount ≤ 500)

theorem untestedUsePenalty_fine_upper (amount base : Nat)
    (h : untestedUsePenaltyFine amount base = true) : amount ≤ 500 := by
  simpa [untestedUsePenaltyFine] using (show 500 ≤ amount ∧ amount ≤ 500 from of_decide_eq_true h) |>.2

example : untestedUsePenaltyFine 500 1 = true := by decide
example : untestedUsePenaltyFine 600000 1 = false := by decide

/- 原文
第二十八条　违反本条例规定，未取得计量认证从事机动车环保检验的，由市场监督管理部门依法予以处罚。
违反本条例规定，机动车环保检验机构伪造排放检验结果或者出具虚假排放检验报告的，由生态环境行政主管部门没收违法所得，并处10万元以上50万元以下罚款；情节严重的，由市场监督管理部门取消其检验资格。
-/

/- 检验机构违法责任。未取得计量认证而从事检验由市场监管部门依法处罚。伪造结果或出具虚假报告由生态环境主管部门没收违法所得并处十万元至五十万元罚款，严重时市场监管部门取消检验资格。 -/
def falseInspectionPenalty (inspectionInstitution : Bool) (fabricatedResult : Bool) (falseReport : Bool) : Bool := inspectionInstitution && (fabricatedResult || falseReport)

theorem falseInspectionPenalty_criterion (inspectionInstitution : Bool) (fabricatedResult : Bool) (falseReport : Bool) :
    falseInspectionPenalty inspectionInstitution fabricatedResult falseReport = true ↔ (inspectionInstitution && (fabricatedResult || falseReport)) = true := by
  simp [falseInspectionPenalty]

example : falseInspectionPenalty true false true = true := by decide
example : falseInspectionPenalty false true true = false := by decide
def falseInspectionPenaltyFine (amount _base : Nat) : Bool :=
  decide (100000 ≤ amount ∧ amount ≤ 500000)

theorem falseInspectionPenalty_fine_upper (amount base : Nat)
    (h : falseInspectionPenaltyFine amount base = true) : amount ≤ 500000 := by
  simpa [falseInspectionPenaltyFine] using (show 100000 ≤ amount ∧ amount ≤ 500000 from of_decide_eq_true h) |>.2

example : falseInspectionPenaltyFine 100000 1 = true := by decide
example : falseInspectionPenaltyFine 600000 1 = false := by decide

def cancelsInspectionQualification (inspectionInstitution : Bool) (fabricatedResult : Bool) (falseReport : Bool) (serious : Bool) : Bool := falseInspectionPenalty inspectionInstitution fabricatedResult falseReport && serious

example : cancelsInspectionQualification true false true true = true := by decide
example : cancelsInspectionQualification true false true false = false := by decide

/- 原文
第二十九条　有关行政主管部门及其工作人员违反本条例规定的，由同级人民政府或者上级主管部门依法给予行政处分；在机动车排气污染防治监督管理工作中滥用职权、徇私舞弊、玩忽职守，构成犯罪的，依法追究刑事责任。
-/

/- 主管部门与工作人员责任。违反条例由同级政府或上级主管部门处分；在排气污染防治监管中滥权、徇私舞弊、玩忽职守且构成犯罪的依法追究刑责。 -/
def criminalAccountability (relevantDepartmentOrStaff : Bool) (withinSupervision : Bool) (abuse : Bool) (favoritism : Bool) (neglect : Bool) (constitutesCrime : Bool) : Bool := relevantDepartmentOrStaff && withinSupervision && (abuse || favoritism || neglect) && constitutesCrime

theorem criminalAccountability_criterion (relevantDepartmentOrStaff : Bool) (withinSupervision : Bool) (abuse : Bool) (favoritism : Bool) (neglect : Bool) (constitutesCrime : Bool) :
    criminalAccountability relevantDepartmentOrStaff withinSupervision abuse favoritism neglect constitutesCrime = true ↔ (relevantDepartmentOrStaff && withinSupervision && (abuse || favoritism || neglect) && constitutesCrime) = true := by
  simp [criminalAccountability]

example : criminalAccountability true true false true false true = true := by decide
example : criminalAccountability true true false true false false = false := by decide

def administrativeDisciplineApplies (relevantDepartmentOrStaff : Bool) (violatesOrdinance : Bool) : Bool := relevantDepartmentOrStaff && violatesOrdinance

example : administrativeDisciplineApplies true true = true := by decide
example : administrativeDisciplineApplies true false = false := by decide

/- 原文
第三十条　本市行政区域内建制镇的机动车排气污染防治，可以参照本条例执行。
-/

/- 建制镇参照适用。市行政区域内的建制镇可就机动车排气污染防治参照该条例执行。 -/
def mayApplyByReference (withinCity : Bool) (establishedTown : Bool) (exhaustPrevention : Bool) : Bool := withinCity && establishedTown && exhaustPrevention

theorem mayApplyByReference_criterion (withinCity : Bool) (establishedTown : Bool) (exhaustPrevention : Bool) :
    mayApplyByReference withinCity establishedTown exhaustPrevention = true ↔ (withinCity && establishedTown && exhaustPrevention) = true := by
  simp [mayApplyByReference]

example : mayApplyByReference true true true = true := by decide
example : mayApplyByReference true false true = false := by decide

/- 原文
第三十一条　本条例自2011年3月1日起施行。
-/

/- 施行日。条文原定2011年3月1日起施行，以年月日编码比较起点及前日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (day : Nat) : Bool := decide (20110301 ≤ day)

theorem effectiveFrom_start (day : Nat) : effectiveFrom day = true ↔ 20110301 ≤ day := by
  simp [effectiveFrom]

example : effectiveFrom 20110301 = true := by decide
example : effectiveFrom 20110228 = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市机动车排气污染防治条例».Extra1
