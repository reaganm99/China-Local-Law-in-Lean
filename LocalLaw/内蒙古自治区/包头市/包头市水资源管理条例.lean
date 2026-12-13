import Std

/- 《包头市水资源管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市水资源管理条例»

/- 原文
第十二条　市人民政府健全用水权初始分配制度，建立水权交易机制，推进用水权市场化交易。
-/

/- 用水权制度建设。制度任务涵盖健全初始分配制度、建立交易机制并推进市场化交易 -/
def coversWaterRightsTasks
    (improvesInitialAllocation establishesTradingMechanism advancesMarketTrading : Bool) :
    Bool :=
  improvesInitialAllocation && establishesTradingMechanism && advancesMarketTrading

theorem initialAllocationRequiredForCoverage :
    coversWaterRightsTasks false true true = false := by
  decide

example : coversWaterRightsTasks true true true = true := by decide
example : coversWaterRightsTasks true false true = false := by decide

/- 原文
第二十七条　推动创新节水服务模式，引导公共机构、公共建筑、高耗水工业、高耗水服务业、农业灌溉、供水管网漏损控制等领域实行合同节水管理。
-/

/- 合同节水管理列举领域。将六个明确列举的领域纳入合同节水管理引导范围，列举为开放式 -/
inductive WaterSavingSector
  | publicInstitution | publicBuilding | waterIntensiveIndustry
  | waterIntensiveService | agriculturalIrrigation | networkLeakControl
  | other
  deriving DecidableEq

def namedForContractManagement (sector : WaterSavingSector) : Bool :=
  ([.publicInstitution, .publicBuilding, .waterIntensiveIndustry,
    .waterIntensiveService, .agriculturalIrrigation, .networkLeakControl] :
    List WaterSavingSector).contains sector

theorem guidanceNamesIrrigationAndLeakControl :
    namedForContractManagement .agriculturalIrrigation = true ∧
    namedForContractManagement .networkLeakControl = true := by
  decide

example : namedForContractManagement .publicBuilding = true := by decide
example : namedForContractManagement .other = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市水资源管理条例»
