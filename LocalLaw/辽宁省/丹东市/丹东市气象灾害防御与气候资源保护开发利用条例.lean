import Std

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
丹东市人民代表大会常务委员会 · 索引公布日 2024-04-08，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市气象灾害防御与气候资源保护开发利用条例»

/- 原文
第二十条　气象、农业农村等部门应当根据当地生态和气候状况，组织开展农业防灾减灾气象服务和农用天气预报，开展病虫害发生气候趋势预测分析和农业气象灾害监测预警评估，推广农业气象适用技术。
-/

/- 气象、农业农村等部门的农业防灾减灾服务和农用天气预报。分别检查组织服务、组织预报和考虑当地生态、气候状况 -/
structure AgriculturalWeatherServices where
  consideredLocalEcology : Bool
  consideredLocalClimate : Bool
  organizedDisasterReductionServices : Bool
  organizedAgriculturalForecasts : Bool

def AgriculturalWeatherServices.complete (work : AgriculturalWeatherServices) : Bool :=
  work.consideredLocalEcology && work.consideredLocalClimate &&
    work.organizedDisasterReductionServices && work.organizedAgriculturalForecasts

theorem agriculturalWeatherServicesIncludeForecast (work : AgriculturalWeatherServices)
    (h : work.complete = true) : work.organizedAgriculturalForecasts = true := by
  simp [AgriculturalWeatherServices.complete, Bool.and_eq_true] at h
  exact h.2

example : AgriculturalWeatherServices.complete ⟨true, true, true, true⟩ = true := by decide
example : AgriculturalWeatherServices.complete ⟨true, true, true, false⟩ = false := by decide

/- 原文
第三十二条　市、县（市、区）人民政府在组织城市建设时应当综合考虑城市气候影响，科学设置、调整通风廊道并纳入国土空间规划，采取防护措施，避免或者减轻大气污染物的滞留以及城市热岛效应、狭管效应、光污染等不利气候条件影响。
-/

/- 市、县（市、区）人民政府组织城市建设时的通风廊道和防护措施。检查综合考虑城市气候、科学设置调整通风廊道、纳入国土空间规划和采取防护措施 -/
structure UrbanClimateMeasures where
  consideredUrbanClimate : Bool
  arrangedCorridorsScientifically : Bool
  includedCorridorsInSpatialPlan : Bool
  tookProtectiveMeasures : Bool

def UrbanClimateMeasures.complete (work : UrbanClimateMeasures) : Bool :=
  work.consideredUrbanClimate && work.arrangedCorridorsScientifically &&
    work.includedCorridorsInSpatialPlan && work.tookProtectiveMeasures

theorem ventilationCorridorsRequirePlanningAndProtection (work : UrbanClimateMeasures)
    (h : work.complete = true) :
    work.includedCorridorsInSpatialPlan = true ∧ work.tookProtectiveMeasures = true := by
  simp [UrbanClimateMeasures.complete, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : UrbanClimateMeasures.complete ⟨true, true, true, true⟩ = true := by decide
example : UrbanClimateMeasures.complete ⟨true, true, false, true⟩ = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市气象灾害防御与气候资源保护开发利用条例»
