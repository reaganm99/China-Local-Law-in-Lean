import Std

/- 《德州市供热条例》
德州市人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
-/

namespace LocalLaw.«山东省».«德州市».«德州市供热条例»

/- 原文
第三十七条　任何单位和个人不得实施下列危害供热设施的行为：
（一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施；
（二）破坏或者擅自安装、拆卸、改装、干扰用热计量设施；
（三）擅自将用热设施与供热设施连接；
（四）利用供热管道或者支架悬挂物体；
（五）在规定的供热设施安全间距范围内，建设建筑物、构筑物、敷设管线或者种植深根植物；
（六）在规定的供热设施安全间距范围内，爆破、挖坑、掘土或者打桩；
（七）在规定的供热设施安全间距范围内，堆放垃圾、杂物和易燃易爆等危险物品，排放污水、腐蚀性液体或者气体；
（八）其他危害供热设施安全的行为。
-/

/- 第一至五项、第六项中的挖坑、掘土和打桩、第七至八项。区分无条件禁止的行为、须擅自实施才适用的行为和须在设施安全间距内实施才适用的行为。 -/
inductive HeatingFacilityConduct where
  | damageHeatSupplyFacility
  | alterOrRemoveHeatSupplyFacility
  | damageHeatMeter
  | installRemoveAlterOrInterfereWithHeatMeter
  | connectFacilities
  | hangObjectsOnPipesOrSupports
  | constructLayPipesOrPlantDeepRoots
  | excavateOrDrivePiles
  | storeSpecifiedMaterialsOrDischargeSpecifiedSubstances
  | otherwiseEndangerFacilitySafety

def prohibitedHeatingFacilityConduct
    (conduct : HeatingFacilityConduct) (unauthorized withinClearance : Bool) : Bool :=
  match conduct with
  | .damageHeatSupplyFacility | .damageHeatMeter | .hangObjectsOnPipesOrSupports
  | .otherwiseEndangerFacilitySafety => true
  | .alterOrRemoveHeatSupplyFacility | .installRemoveAlterOrInterfereWithHeatMeter
  | .connectFacilities => unauthorized
  | .constructLayPipesOrPlantDeepRoots | .excavateOrDrivePiles
  | .storeSpecifiedMaterialsOrDischargeSpecifiedSubstances => withinClearance

theorem constructionWithinClearanceProhibited (unauthorized : Bool) :
    prohibitedHeatingFacilityConduct .constructLayPipesOrPlantDeepRoots unauthorized true =
      true := rfl

example : prohibitedHeatingFacilityConduct .connectFacilities true false = true := rfl
example : prohibitedHeatingFacilityConduct .connectFacilities false true = false := rfl
example :
    prohibitedHeatingFacilityConduct .constructLayPipesOrPlantDeepRoots true false =
      false := rfl

end LocalLaw.«山东省».«德州市».«德州市供热条例»
