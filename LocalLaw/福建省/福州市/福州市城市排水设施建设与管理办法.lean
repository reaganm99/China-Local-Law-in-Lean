import Std

/- 《福州市城市排水设施建设与管理办法》
福州市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
-/

namespace LocalLaw.«福建省».«福州市».«福州市城市排水设施建设与管理办法»

/- 原文
第二十二条　城市排水设施管护单位，应当按照有关标准、规范和操作规程对城市排水设施进行维护，定期进行清淤疏浚，确保城市排水设施完好、畅通、安全运行。
-/

/- 城市排水管护单位维护责任。按有关规范维护并定期清淤，保障设施完好畅通安全运行 -/
def urbanDrainageMaintenanceDuty (municipalDrainageCustodian followsMaintenanceStandards periodicMaintenance operatingConditionMaintained : Bool) : Bool :=
  municipalDrainageCustodian && followsMaintenanceStandards && periodicMaintenance && operatingConditionMaintained

theorem urbanDrainageMaintenanceDutyBoundary :
    urbanDrainageMaintenanceDuty true true true true = true ∧ urbanDrainageMaintenanceDuty true true true false = false := by decide

example : urbanDrainageMaintenanceDuty true true true true = true := by decide
example : urbanDrainageMaintenanceDuty true true true false = false := by decide

end LocalLaw.«福建省».«福州市».«福州市城市排水设施建设与管理办法»
