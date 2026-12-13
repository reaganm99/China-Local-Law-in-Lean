import Std

/- 《上海市大气污染防治条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-12-20，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
-/

namespace LocalLaw.«上海市».«本级».«上海市大气污染防治条例»

/- 原文
第二条　条例适用于本市行政区域内大气污染防治。
-/

/- 适用地域与事项。适用范围为本市行政区域内的大气污染防治。 -/
def airPollutionRegulationApplies (inCity airPollutionPrevention : Bool) : Bool :=
  inCity && airPollutionPrevention

theorem article2OutsideCityExcluded (prevention : Bool) :
    airPollutionRegulationApplies false prevention = false := rfl

example : airPollutionRegulationApplies true true = true := rfl
example : airPollutionRegulationApplies true false = false := rfl

/- 原文
第十条　本市鼓励开展大气污染防治方面的科学技术研究以及国际、区域合作和交流，鼓励清洁能源的开发利用，推广先进的清洁能源技术和大气污染防治技术。
-/

/- 鼓励与推广事项。鼓励大气污染防治科研、国际和区域合作交流及清洁能源开发利用。推广先进清洁能源技术和大气污染防治技术。 -/
inductive AirPreventionActivity where
  | research | internationalExchange | regionalExchange | cleanEnergyUse
  | advancedCleanEnergyTechnology | airPollutionControlTechnology

inductive AirPreventionPolicy where
  | encourage | promote
  deriving DecidableEq

def airPreventionPolicy : AirPreventionActivity → AirPreventionPolicy
  | .research | .internationalExchange | .regionalExchange | .cleanEnergyUse => .encourage
  | .advancedCleanEnergyTechnology | .airPollutionControlTechnology => .promote

theorem article10CooperationAndTechnology :
    airPreventionPolicy .regionalExchange = .encourage ∧
    airPreventionPolicy .advancedCleanEnergyTechnology = .promote := ⟨rfl, rfl⟩

example : airPreventionPolicy .cleanEnergyUse = .encourage := rfl
example : airPreventionPolicy .airPollutionControlTechnology ≠ .encourage := by decide

/- 原文
第六十四条　本市根据实际需要逐步扩大烟花爆竹的禁止燃放区域，严格限制燃放时间。
-/

/- 燃放管制的行政要求。根据实际需要逐步扩大禁放区域，并严格限制燃放时间。 -/
inductive FireworksRegulationMeasure where
  | gradualAreaExpansion | strictTimeLimits
  deriving DecidableEq

def fireworksRegulationMeasures (expansionNeeded : Bool) : List FireworksRegulationMeasure :=
  if expansionNeeded then [.gradualAreaExpansion, .strictTimeLimits] else [.strictTimeLimits]

theorem article64TimeRestrictionStillApplies (needed : Bool) :
    FireworksRegulationMeasure.strictTimeLimits ∈ fireworksRegulationMeasures needed := by
  cases needed <;> simp [fireworksRegulationMeasures]

example : FireworksRegulationMeasure.gradualAreaExpansion ∈ fireworksRegulationMeasures true := by decide
example : FireworksRegulationMeasure.gradualAreaExpansion ∉ fireworksRegulationMeasures false := by decide

end LocalLaw.«上海市».«本级».«上海市大气污染防治条例»
