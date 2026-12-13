import Std

/- 《玉溪市城市更新条例》
玉溪市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
-/

namespace LocalLaw.«云南省».«玉溪市».«玉溪市城市更新条例»

/- 原文
第三条　本市城市更新坚持党的领导，坚持以人民为中心，坚持历史文化保护和传承，坚持“留改拆”并举。遵循规划引领、民生优先，政府统筹、市场运作，因地制宜、量力而行，节约集约、绿色低碳，多元参与、共建共享的原则。
-/

/- 城市更新原则。核验党的领导、人民中心、历史文化保护传承和留改拆并举。 -/
def urbanRenewalFoundations (partyLeadership peopleCentered heritageProtection retainImproveDemolish : Bool) : Bool :=
  partyLeadership && peopleCentered && heritageProtection && retainImproveDemolish

theorem urbanRenewalFoundations_rule (partyLeadership peopleCentered heritageProtection retainImproveDemolish : Bool) :
    urbanRenewalFoundations partyLeadership peopleCentered heritageProtection retainImproveDemolish = (partyLeadership && peopleCentered && heritageProtection && retainImproveDemolish) := rfl

example : urbanRenewalFoundations true true true true = true := by decide
example : urbanRenewalFoundations true true true false = false := by decide

/- 原文
第二十条　开展城市更新活动，应当遵守以下要求：
（一）优先对市政基础设施、公共服务设施、公共安全设施等进行提升和改造，推进公共充电桩等新型集约化基础设施建设，加强公共停车场（库）建设；
（二）落实既有建筑所有权人安全主体责任，消除各类安全隐患；
（三）落实海绵城市、韧性城市建设要求，提高城市防涝、防洪、防疫、防灾减灾等能力；
（四）落实供水、供电、供气、排水、通信等管线入地改造要求；
（五）执行建筑节能、绿色建筑标准，鼓励既有建筑绿色化改造；
（六）落实无障碍环境建设要求，推进适老化、适儿化改造；
（七）推动数字技术创新与集成运用，推进智慧城市建设；
（八）优化城市设计，落实城市风貌管控要求；
（九）加强城市安全风险管控、预报预警、应急处置，提高应对自然灾害、公共卫生事件和社会安全事件的能力；
（十）国家、省和市规定的其他要求。
-/

/- 城市更新公共服务与绿色建设要求。核验公共设施提升优先、建筑节能和绿色建筑标准、无障碍建设及城市风貌要求。 -/
def renewalPublicDesignRequirements (publicFacilitiesPrioritized energyAndGreenStandards accessibleEnvironment cityscapeRequirements : Bool) : Bool :=
  publicFacilitiesPrioritized && energyAndGreenStandards && accessibleEnvironment && cityscapeRequirements

theorem renewalPublicDesignRequirements_rule (publicFacilitiesPrioritized energyAndGreenStandards accessibleEnvironment cityscapeRequirements : Bool) :
    renewalPublicDesignRequirements publicFacilitiesPrioritized energyAndGreenStandards accessibleEnvironment cityscapeRequirements = (publicFacilitiesPrioritized && energyAndGreenStandards && accessibleEnvironment && cityscapeRequirements) := rfl

example : renewalPublicDesignRequirements true true true true = true := by decide
example : renewalPublicDesignRequirements true true true false = false := by decide

/- 原文
第二十四条　实施城中村、城郊结合部更新改造的，应当按照国土空间规划和城市设计等要求，结合当地城镇化发展和城市基础设施建设等实际情况，统筹考虑居民意愿、规划布局、安全隐患等因素，坚持改造和拆除相结合，合理利用城镇土地，调整用地结构，完善城镇功能，改造提升基础设施和公共服务设施，推进城乡一体化建设。
-/

/- 城中村及城郊结合部更新。遵循国土空间规划和城市设计，统筹居民意愿、规划布局和安全隐患，兼顾改造和拆除。 -/
def urbanVillageRenewalPlanning (spatialPlanAndDesign residentsWishesConsidered planningLayoutConsidered safetyHazardsConsidered renovationAndDemolitionCombined : Bool) : Bool :=
  spatialPlanAndDesign && residentsWishesConsidered && planningLayoutConsidered && safetyHazardsConsidered && renovationAndDemolitionCombined

theorem urbanVillageRenewalPlanning_rule (spatialPlanAndDesign residentsWishesConsidered planningLayoutConsidered safetyHazardsConsidered renovationAndDemolitionCombined : Bool) :
    urbanVillageRenewalPlanning spatialPlanAndDesign residentsWishesConsidered planningLayoutConsidered safetyHazardsConsidered renovationAndDemolitionCombined = (spatialPlanAndDesign && residentsWishesConsidered && planningLayoutConsidered && safetyHazardsConsidered && renovationAndDemolitionCombined) := rfl

example : urbanVillageRenewalPlanning true true true true true = true := by decide
example : urbanVillageRenewalPlanning true true true true false = false := by decide

/- 原文
第三十八条　对于违反城市更新相关规定的行为，任何组织和个人有权向市、县（市、区）人民政府及其相关部门投诉、举报，市、县（市、区）人民政府有关部门应当按照规定核实处理。
-/

/- 投诉举报核实处理。市县政府有关部门应按规定核实处理对违反城市更新规定行为的投诉举报。 -/
def renewalReportHandled (reportOfRenewalViolation verified processed : Bool) : Bool :=
  !reportOfRenewalViolation || (verified && processed)

theorem renewalReportHandled_rule (reportOfRenewalViolation verified processed : Bool) :
    renewalReportHandled reportOfRenewalViolation verified processed = (!reportOfRenewalViolation || (verified && processed)) := rfl

example : renewalReportHandled true true true = true := by decide
example : renewalReportHandled true true false = false := by decide

end LocalLaw.«云南省».«玉溪市».«玉溪市城市更新条例»
