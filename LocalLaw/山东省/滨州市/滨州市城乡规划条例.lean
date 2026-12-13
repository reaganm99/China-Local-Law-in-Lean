import Std

/- 《滨州市城乡规划条例》
滨州市人民代表大会常务委员会 · 索引公布日 2017-10-09，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市城乡规划条例»

/- 原文
第二十七条　在项目建设周期内，建设单位或者个人按照规定配建的绿地、停车场（库）、管线、消防、防空等配套基础设施和公共服务设施，应当与主体工程同时规划设计、同时竣工验收、同时交付使用。
-/

/- 限项目建设周期内按规定配建的设施；以三个布尔值记录与主体工程同期情况。。规划设计、竣工验收及交付使用三个阶段均须同期。 -/
def meetsTiming (plannedTogether acceptedTogether deliveredTogether : Bool) : Bool :=
  plannedTogether && acceptedTogether && deliveredTogether

theorem separateDeliveryFails (planned accepted : Bool) :
    meetsTiming planned accepted false = false := by
  cases planned <;> cases accepted <;> rfl

example : meetsTiming true true true = true := rfl
example : meetsTiming true false true = false := rfl

/- 原文
第四十三条　本条例所称建设项目不包括设施农用地上的生产设施和附属设施建设等。
-/

/- 限原文明示的设施农用地上生产设施及附属设施建设。。在设施农用地上的这两类设施建设落入本条明示的排除范围。 -/
inductive ConstructionKind where
  | productionFacility
  | ancillaryFacility
  | other

def expresslyExcluded (onFacilityFarmland : Bool) (kind : ConstructionKind) : Bool :=
  match kind with
  | .productionFacility | .ancillaryFacility => onFacilityFarmland
  | .other => false

theorem facilityFarmlandConstructionExcluded :
    expresslyExcluded true .productionFacility = true ∧
    expresslyExcluded true .ancillaryFacility = true := by
  exact ⟨rfl, rfl⟩

example : expresslyExcluded true .ancillaryFacility = true := rfl
example : expresslyExcluded false .productionFacility = false := rfl

end LocalLaw.«山东省».«滨州市».«滨州市城乡规划条例»
