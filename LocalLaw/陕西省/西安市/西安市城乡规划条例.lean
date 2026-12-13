import Std

/- 《西安市城乡规划条例》
西安市人民代表大会常务委员会 · 索引公布日 2017-05-09，施行日 2017-05-09
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
-/

namespace LocalLaw.«陕西省».«西安市».«西安市城乡规划条例»

/- 原文
第二十八条　地下空间的开发和利用应遵循统筹安排、综合开发、合理利用的原则，在符合城市规划、保证公共安全、留足地面避难场所的前提下，优先满足防灾减灾、人民防空、地下交通、地下管网等基础设施的需要。
-/

/- 地下空间开发利用原则。统筹安排、综合合理开发，符合城市规划、公共安全与避难空间要求，优先满足条文明列基础设施。 -/
def xianUndergroundDevelopment (undergroundDevelopmentOrUtilization coordinatedIntegratedReasonableUse followsUrbanPlanning ensuresPublicSafety adequateGroundShelterSpace prioritizesListedInfrastructure : Bool) : Bool :=
  !(undergroundDevelopmentOrUtilization) || (coordinatedIntegratedReasonableUse && followsUrbanPlanning && ensuresPublicSafety && adequateGroundShelterSpace && prioritizesListedInfrastructure)
theorem xianUndergroundDevelopmentRequired (coordinatedIntegratedReasonableUse followsUrbanPlanning ensuresPublicSafety adequateGroundShelterSpace prioritizesListedInfrastructure : Bool) :
    xianUndergroundDevelopment true coordinatedIntegratedReasonableUse followsUrbanPlanning ensuresPublicSafety adequateGroundShelterSpace prioritizesListedInfrastructure = true ↔ coordinatedIntegratedReasonableUse = true ∧ followsUrbanPlanning = true ∧ ensuresPublicSafety = true ∧ adequateGroundShelterSpace = true ∧ prioritizesListedInfrastructure = true := by
  simp [xianUndergroundDevelopment, Bool.and_eq_true, and_assoc]
example : xianUndergroundDevelopment true true true true true true = true := by decide
example : xianUndergroundDevelopment true false true true true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市城乡规划条例»
