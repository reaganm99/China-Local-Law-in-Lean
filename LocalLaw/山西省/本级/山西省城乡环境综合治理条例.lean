import Std

/- 《山西省城乡环境综合治理条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-05-15，施行日 2020-05-15
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
-/

namespace LocalLaw.«山西省».«本级».«山西省城乡环境综合治理条例»

/- 原文
第九条　城乡环境综合治理规划应当以城乡规划为依据，与土地利用总体规划、生态环境功能区规划、历史文化保护规划等相衔接，与城市生态修复、城市修补规划和城市设计相协调，划定特色风貌分区，体现文化特色。
-/

/- 城乡环境综合治理规划。规划以城乡规划为依据，与相关规划衔接，与城市修复、修补规划和城市设计协调，并划定特色风貌分区、体现文化特色。 -/
def environmentalPlanComplies
    (basedOnUrbanRuralPlan linkedToRelevantPlans coordinatedWithCityPlansAndDesign
      designatesCharacterZones reflectsCulturalFeatures : Bool) : Bool :=
  basedOnUrbanRuralPlan && linkedToRelevantPlans && coordinatedWithCityPlansAndDesign &&
    designatesCharacterZones && reflectsCulturalFeatures

theorem planningRequiresCharacterZoningAndCulture (zones culture : Bool) :
    environmentalPlanComplies true true true zones culture = true ↔
      zones = true ∧ culture = true := by
  cases zones <;> cases culture <;> decide

example : environmentalPlanComplies true true true true true = true := by decide
example : environmentalPlanComplies true true true true false = false := by decide
example : environmentalPlanComplies true false true true true = false := by decide

/- 原文
第三十七条　城乡水域水体应当保持清洁；水域堤岸应当绿化美化；桥梁、管道、闸门、亲水平台等附属设施应当整洁完好。
-/

/- 城乡水域、堤岸与附属设施。水域水体保持清洁，堤岸应绿化美化，附属设施应整洁完好。 -/
def watersideComplies (waterClean banksLandscaped facilitiesTidy facilitiesIntact : Bool) : Bool :=
  waterClean && banksLandscaped && facilitiesTidy && facilitiesIntact

theorem watersideFacilitiesNeedTidinessAndGoodRepair (tidy intact : Bool) :
    watersideComplies true true tidy intact = true ↔ tidy = true ∧ intact = true := by
  cases tidy <;> cases intact <;> decide

example : watersideComplies true true true true = true := by decide
example : watersideComplies true true false true = false := by decide
example : watersideComplies true true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省城乡环境综合治理条例»
