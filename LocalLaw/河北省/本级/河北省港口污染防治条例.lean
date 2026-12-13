import Std

/- 《河北省港口污染防治条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
-/

namespace LocalLaw.«河北省».«本级».«河北省港口污染防治条例»

/- 原文
第十七条　新建、改建、扩建的码头工程应当依法同步设计、建设岸电设施，已建码头应当依法逐步实施岸电设施改造，但油气化工码头除外。码头岸电设施的供电能力应当与靠泊船舶的用电需求相适应。
港口经营人应当加强码头岸电设施的管理、使用、维护保养，发生故障及时修复，使其保持良好状态。
-/

/- 已建码头的岸电设施改造。已建码头依法逐步实施岸电设施改造，已建油气化工码头适用本款例外。 -/
def gradualShorePowerRetrofitRequired (existing oilGasChemical : Bool) : Bool :=
  existing && !oilGasChemical

theorem existingOilGasChemicalTerminalRetrofitException :
    gradualShorePowerRetrofitRequired true true = false := by decide

example : gradualShorePowerRetrofitRequired true false = true := by decide
example : gradualShorePowerRetrofitRequired false false = false := by decide

/- 原文
第三十八条　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。具备岸电供应能力的港口经营人、岸电供电企业应当按照国家规定为具备岸电使用条件的船舶提供岸电。
-/

/- 岸电使用与供应。具备使用条件的靠港船舶原则上依法使用岸电，使用清洁低碳能源的除外。港口经营人或岸电供电企业具备供应能力时，依法向具备使用条件的船舶供应。 -/
def shorePowerUseRequired (inPort eligible usesCleanLowCarbonEnergy : Bool) : Bool :=
  inPort && eligible && !usesCleanLowCarbonEnergy

def shorePowerSupplyRequired (providerCapable vesselEligible : Bool) : Bool :=
  providerCapable && vesselEligible

theorem cleanEnergyVesselExceptionAndProviderDuty :
    shorePowerUseRequired true true true = false ∧
      shorePowerSupplyRequired true true = true := by decide

example : shorePowerUseRequired true true false = true := by decide
example : shorePowerSupplyRequired true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省港口污染防治条例»
