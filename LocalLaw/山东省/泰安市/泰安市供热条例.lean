import Std

/- 《泰安市供热条例》
泰安市人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
-/

namespace LocalLaw.«山东省».«泰安市».«泰安市供热条例»

/- 原文
第四十五条　任何单位和个人不得实施下列危害供热设施安全的行为：
（一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施。
（二）破坏或者擅自安装、拆卸、改装、干扰用热计量设施。
（三）擅自将自有用热设施与供热管道连接。
（四）利用供热管道或者支架悬挂物体。
（五）在规定的供热设施安全间距范围内，建设建筑物、构筑物、敷设管线或者种植深根植物。
（六）在规定的供热设施安全间距范围内，爆破、挖坑、掘土或者打桩。
（七）在规定的供热设施安全间距范围内，堆放垃圾、杂物、易燃易爆等危险物品，排放污水、腐蚀性液体或者气体。
（八）其他危害供热设施安全的行为。
-/

/- 第一至第五项、第六项中挖坑掘土打桩、第七项中垃圾杂物及污水、第八项。以是否取得授权、是否处于规定的安全间距范围内等事实，表示列明行为是否落入所建模的禁止范围。第五项仅使用已归类为该项所列活动的输入，第八项以已认定为其他危害行为为输入 -/
inductive HeatingConduct where
  | damageFacility
  | alterOrRemoveFacility (authorized : Bool)
  | damageMeter
  | installRemoveAlterOrInterfereWithMeter (authorized : Bool)
  | connectOwnEquipment (authorized : Bool)
  | hangObjectFromPipeOrSupport
  | listedLandUse (withinClearance : Bool)
  | ordinaryExcavationOrPiling (withinClearance : Bool)
  | ordinaryWasteOrSewage (withinClearance : Bool)
  | otherConduct (foundToEndangerFacility : Bool)

def prohibitedHeatingConduct : HeatingConduct → Bool
  | .damageFacility => true
  | .alterOrRemoveFacility authorized => !authorized
  | .damageMeter => true
  | .installRemoveAlterOrInterfereWithMeter authorized => !authorized
  | .connectOwnEquipment authorized => !authorized
  | .hangObjectFromPipeOrSupport => true
  | .listedLandUse withinClearance => withinClearance
  | .ordinaryExcavationOrPiling withinClearance => withinClearance
  | .ordinaryWasteOrSewage withinClearance => withinClearance
  | .otherConduct foundToEndangerFacility => foundToEndangerFacility

theorem listedLandUseProhibitedIffWithinClearance (withinClearance : Bool) :
    prohibitedHeatingConduct (.listedLandUse withinClearance) = true ↔
      withinClearance = true := by
  rfl

example : prohibitedHeatingConduct (.listedLandUse true) = true := by decide
example : prohibitedHeatingConduct (.listedLandUse false) = false := by decide
example : prohibitedHeatingConduct (.connectOwnEquipment false) = true := by decide
example : prohibitedHeatingConduct (.connectOwnEquipment true) = false := by decide
example : prohibitedHeatingConduct (.ordinaryExcavationOrPiling true) = true := by decide
example : prohibitedHeatingConduct (.ordinaryWasteOrSewage false) = false := by decide

end LocalLaw.«山东省».«泰安市».«泰安市供热条例»
