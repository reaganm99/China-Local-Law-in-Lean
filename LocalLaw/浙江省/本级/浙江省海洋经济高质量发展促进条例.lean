import Std

/- 《浙江省海洋经济高质量发展促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-12-23，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
-/

namespace LocalLaw.«浙江省».«本级».«浙江省海洋经济高质量发展促进条例»

/- 原文
第三十五条　省交通运输、海洋经济、商务、海事等部门和沿海设区的市、县（市、区）人民政府，应当完善绿色新型船用燃料加注站布局，优化绿色能源船舶加注监管方式，推广使用新能源船舶和港口岸电。
港口运营企业应当采用清洁化生产方式，逐步扩大港口清洁能源设备、船舶和车辆应用规模。
-/

/- 港口运营企业的清洁化生产。企业采用清洁化生产方式，并逐步扩大港口清洁能源设备、船舶和车辆应用规模 -/
def cleanPortOperations (cleanProduction expandedCleanEquipment expandedCleanVessels
    expandedCleanVehicles : Bool) : Bool :=
  cleanProduction && expandedCleanEquipment && expandedCleanVessels && expandedCleanVehicles

theorem omittingCleanEnergyVehiclesFails (cleanProduction expandedCleanEquipment
    expandedCleanVessels : Bool) :
    cleanPortOperations cleanProduction expandedCleanEquipment expandedCleanVessels false =
      false := by
  cases cleanProduction <;> cases expandedCleanEquipment <;> cases expandedCleanVessels <;> rfl

example : cleanPortOperations true true true true = true := by decide
example : cleanPortOperations true true true false = false := by decide

/- 原文
第五十二条　发展改革、水行政等部门应当保障重大海洋经济项目和产业发展合理用能、用水需求，给予海洋经济发展省级重大项目和产业发展用能、用水总量指标支持。
-/

/- 发展改革、水行政等部门对重大海洋经济项目和产业发展的保障。合理的用能、用水需求应获保障，海洋经济发展省级重大项目和产业发展应获用能、用水总量指标支持 -/
def marineResourceDutiesMet (reasonableEnergyNeed reasonableWaterNeed qualifiesForQuota
    energyNeedMet waterNeedMet energyQuotaSupported waterQuotaSupported : Bool) : Bool :=
  (!reasonableEnergyNeed || energyNeedMet) && (!reasonableWaterNeed || waterNeedMet) &&
    (!qualifiesForQuota || (energyQuotaSupported && waterQuotaSupported))

theorem energyQuotaDoesNotReplaceWaterQuota (reasonableEnergyNeed reasonableWaterNeed : Bool) :
    marineResourceDutiesMet reasonableEnergyNeed reasonableWaterNeed true true true true false =
      false := by
  cases reasonableEnergyNeed <;> cases reasonableWaterNeed <;> rfl

example : marineResourceDutiesMet true true true true true true true = true := by decide
example : marineResourceDutiesMet true true true true true true false = false := by decide
example : marineResourceDutiesMet true false false false false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省海洋经济高质量发展促进条例»
