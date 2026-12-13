import Std

/- 《郑州市城市供水管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2020-08-05，施行日 2020-08-05
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城市供水管理条例»

/- 原文
第五十一条　二次供水管理单位对二次供水水质每月至少检测一次；对二次供水设施每半年至少清洗、消毒一次，并建立清洗、消毒档案。
-/

/- 二次供水检测、维护与档案义务。二次供水管理单位每月至少检测水质一次，每半年履行法定清洁维护并建档 -/
def secondaryWaterTestingInterval (secondaryWaterManager monthlyWaterQualityTesting prescribedSemiannualMaintenance maintenanceArchives : Bool) : Bool :=
  secondaryWaterManager && monthlyWaterQualityTesting && prescribedSemiannualMaintenance && maintenanceArchives

theorem secondaryWaterTestingIntervalBoundary :
    secondaryWaterTestingInterval true true true true = true ∧ secondaryWaterTestingInterval true true true false = false := by decide

example : secondaryWaterTestingInterval true true true true = true := by decide
example : secondaryWaterTestingInterval true true true false = false := by decide

/- 原文
第五十三条　二次供水设施清洗、消毒完毕，经依法认证的水质检测机构检测合格方可投入使用，检测结果应当向用户公布。
-/

/- 维护后投用及检测结果公示。完成法定维护的设施经依法认证机构检测合格方可使用，并公布检测结果 -/
def secondaryWaterPostMaintenanceActivation (secondaryWaterFacility maintenanceComplete legallyCertifiedTester waterQualityPass usersInformed : Bool) : Bool :=
  secondaryWaterFacility && maintenanceComplete && legallyCertifiedTester && waterQualityPass && usersInformed

theorem secondaryWaterPostMaintenanceActivationBoundary :
    secondaryWaterPostMaintenanceActivation true true true true true = true ∧ secondaryWaterPostMaintenanceActivation true true true true false = false := by decide

example : secondaryWaterPostMaintenanceActivation true true true true true = true := by decide
example : secondaryWaterPostMaintenanceActivation true true true true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市城市供水管理条例»
