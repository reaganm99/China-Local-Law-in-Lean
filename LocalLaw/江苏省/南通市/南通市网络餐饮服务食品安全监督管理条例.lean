import Std

/- 《南通市网络餐饮服务食品安全监督管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
-/

namespace LocalLaw.«江苏省».«南通市».«南通市网络餐饮服务食品安全监督管理条例»

/- 原文
第八条　入网餐饮服务提供者的经营场所应当具备相对独立的分餐打包区域和外卖取餐区域。
-/

/- 入网餐饮服务提供者经营场所。同时具备相对独立的分餐打包区域和外卖取餐区域。 -/
def requiredAreas (packingArea pickupArea : Bool) : Bool :=
  packingArea && pickupArea

theorem missingPickupArea (packingArea : Bool) :
    requiredAreas packingArea false = false := by
  cases packingArea <;> rfl

example : requiredAreas true true = true := rfl
example : requiredAreas false true = false := rfl

/- 原文
第九条　入网餐饮服务提供者应当使用开启后无法复原的封签或者具备封签功能的食品包装物对配送的食品予以封口。未封口或者封签损坏的，配送人员有权拒绝配送，消费者有权拒绝接收。
-/

/- 入网餐饮配送的食品封口和拒绝权。使用开启后无法复原的封签或具备封签功能的包装物封口。未封口或封签损坏时，配送人员可拒绝配送，消费者可拒绝接收。 -/
def packagingMeetsSealingRequirement (sealed tamperEvidentSeal sealingPackage : Bool) : Bool :=
  sealed && (tamperEvidentSeal || sealingPackage)

def foodDeliveryRefusalRights (sealed damagedSeal : Bool) : Bool × Bool :=
  let canRefuse := !sealed || damagedSeal
  (canRefuse, canRefuse)

theorem damagedSealAllowsBothRefusals (sealed : Bool) :
    foodDeliveryRefusalRights sealed true = (true, true) := by
  cases sealed <;> rfl

example : foodDeliveryRefusalRights false false = (true, true) := rfl
example : foodDeliveryRefusalRights true false = (false, false) := rfl
example : packagingMeetsSealingRequirement true false true = true := rfl
example : packagingMeetsSealingRequirement false true false = false := rfl

end LocalLaw.«江苏省».«南通市».«南通市网络餐饮服务食品安全监督管理条例»
