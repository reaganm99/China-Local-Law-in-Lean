import Std

/- 《鞍山市气象灾害防御条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2025-01-10，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市气象灾害防御条例»

/- 原文
第十八条　市、县（市）气象主管机构及其所属的气象台站应当提升短时临近灾害性天气的预报预警能力，应用人工智能、大数据、数值预报等技术，分区制作动态实时灾害性天气警报和气象灾害预警信号，提高灾害性天气预报、警报的准确率和时效性。
-/

/- 气象预报预警职责。市、县及县级市气象主管机构和所属气象台站须提升短时临近预报预警能力，应用技术分区制作动态实时警报与预警信号，并提高预报和警报的准确率、时效性 -/
inductive WeatherBody where
  | cityAuthority | countyAuthority | countyLevelCityAuthority
  | stationAffiliatedWithCity | stationAffiliatedWithCounty
  | stationAffiliatedWithCountyLevelCity | other

def isResponsibleBody : WeatherBody → Bool
  | .other => false
  | _ => true

structure WarningMeasures where
  improvesNowcastingAndWarning : Bool
  appliesForecastingTechnology : Bool
  makesDynamicRealTimeRegionalWeatherAlerts : Bool
  makesDynamicRealTimeRegionalDisasterSignals : Bool
  improvesForecastAndAlertAccuracy : Bool
  improvesForecastAndAlertTimeliness : Bool

def fulfillsWarningDuty (body : WeatherBody) (measures : WarningMeasures) : Bool :=
  !isResponsibleBody body ||
    (measures.improvesNowcastingAndWarning &&
     measures.appliesForecastingTechnology &&
     measures.makesDynamicRealTimeRegionalWeatherAlerts &&
     measures.makesDynamicRealTimeRegionalDisasterSignals &&
     measures.improvesForecastAndAlertAccuracy &&
     measures.improvesForecastAndAlertTimeliness)

theorem missingRegionalSignalsLeavesDutyUnfulfilled (body : WeatherBody)
    (measures : WarningMeasures) (responsible : isResponsibleBody body = true)
    (missing : measures.makesDynamicRealTimeRegionalDisasterSignals = false) :
    fulfillsWarningDuty body measures = false := by
  simp [fulfillsWarningDuty, responsible, missing]

example : fulfillsWarningDuty .stationAffiliatedWithCountyLevelCity
    ⟨true, true, true, true, true, true⟩ = true := rfl
example : fulfillsWarningDuty .countyAuthority
    ⟨true, true, true, false, true, true⟩ = false := rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市气象灾害防御条例»
