import Std

/- 《日喀则市城镇供水用水条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2025-07-27，施行日 2025-07-27
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市城镇供水用水条例»

/- 原文
第三条　本条例所称城镇供水，包括城镇公共供水、自建设施供水和二次供水。
城镇公共供水，是指城镇供水企业以城镇公共供水设施向用户提供用水。
自建设施供水，是指城镇用户通过自建水源、供水管道及其附属设施向用户提供用水。
二次供水，是指将城镇公共供水或者自建设施供水通过储存、加压后再向用户提供用水。
-/

/- 二次供水定义。二次供水以城镇公共供水或自建设施供水为来源，经储存和加压后再向用户供水。 -/
inductive WaterSource where
  | publicSupply
  | selfBuiltSupply
  | other

def isSecondarySupply (source : WaterSource) (stored pressurized thenSupplied : Bool) :
    Bool :=
  (match source with
    | .publicSupply | .selfBuiltSupply => true
    | .other => false) && stored && pressurized && thenSupplied

theorem secondary_supply_requires_pressurization
    (source : WaterSource) (stored thenSupplied : Bool) :
    isSecondarySupply source stored false thenSupplied = false := by
  cases source <;> cases stored <;> rfl

example : isSecondarySupply .selfBuiltSupply true true true = true := rfl
example : isSecondarySupply .publicSupply false true true = false := rfl

/- 原文
第十九条　用水单位自行建设的与城市公共供水管道连接的户外管道及其附属设施，应当经城市自来水供水企业验收合格并交其统一管理后，方可使用。
-/

/- 自建并接入公共供水管道的户外管道及附属设施使用条件。适用设施须经城市自来水供水企业验收合格，并交由该企业统一管理后方可使用。 -/
def satisfiesOutdoorFacilityUseConditions
    (acceptedBySupplier transferredToSupplierForUnifiedManagement : Bool) : Bool :=
  acceptedBySupplier && transferredToSupplierForUnifiedManagement

theorem outdoor_facility_use_requires_acceptance_and_handover (accepted handedOver : Bool)
    (eligible : satisfiesOutdoorFacilityUseConditions accepted handedOver = true) :
    accepted = true ∧ handedOver = true := by
  cases accepted <;> cases handedOver <;> simp_all [satisfiesOutdoorFacilityUseConditions]

example : satisfiesOutdoorFacilityUseConditions true true = true := rfl
example : satisfiesOutdoorFacilityUseConditions true false = false := rfl
example : satisfiesOutdoorFacilityUseConditions false true = false := rfl

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市城镇供水用水条例»
