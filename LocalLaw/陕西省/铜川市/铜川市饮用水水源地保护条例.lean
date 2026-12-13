import Std

/- 《铜川市饮用水水源地保护条例》
铜川市人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
-/

namespace LocalLaw.«陕西省».«铜川市».«铜川市饮用水水源地保护条例»

/- 原文
第十七条　经国务院或者省级人民政府批准设立的各类开发区依照市人民政府授权，在本区域内履行饮用水水源地保护职责。
-/

/- 开发区在本区域内履行饮用水水源地保护职责的条件。国务院或者省级人民政府批准设立的开发区，依市人民政府授权在本区域内履行保护职责。 -/
def developmentZoneSourceWaterDuties
    (stateCouncilApproved provincialGovernmentApproved municipalAuthorized withinZone : Bool) : Bool :=
  (stateCouncilApproved || provincialGovernmentApproved) && municipalAuthorized && withinZone

theorem sourceWaterDutiesRequireMunicipalAuthorization
    (stateCouncilApproved provincialGovernmentApproved withinZone : Bool) :
    developmentZoneSourceWaterDuties stateCouncilApproved provincialGovernmentApproved false withinZone =
      false := by
  simp [developmentZoneSourceWaterDuties]

example : developmentZoneSourceWaterDuties true false true true = true := by decide
example : developmentZoneSourceWaterDuties false true true true = true := by decide
example : developmentZoneSourceWaterDuties true false false true = false := by decide
example : developmentZoneSourceWaterDuties true false true false = false := by decide
example : developmentZoneSourceWaterDuties false false true true = false := by decide

end LocalLaw.«陕西省».«铜川市».«铜川市饮用水水源地保护条例»
