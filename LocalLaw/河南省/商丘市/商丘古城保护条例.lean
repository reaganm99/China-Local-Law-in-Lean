import Std

/- 《商丘古城保护条例》
商丘市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
-/

namespace LocalLaw.«河南省».«商丘市».«商丘古城保护条例»

/- 原文
第二十八条　归德府古城内的消防设施、消防通道，应当按照消防技术标准和规范设置。确因古城保护需要，无法按照标准和规范设置的，由消防救援机构会同自然资源和规划主管部门制定相应的防火安全保护方案。
归德府古城内的单位和个人应当做好消防工作，按照有关法律法规和技术规范配备相应的消防器材。
禁止在归德府古城内经营或者储存易燃易爆、有毒有害物品。
-/

/- 归德府古城内特定物品经营和储存禁令。在古城内经营或者储存易燃易爆、有毒有害物品，适用禁令。 -/
def prohibitedGoodsActivity (inOldCity listedGoods sellingOrOperating storing : Bool) : Bool :=
  inOldCity && listedGoods && (sellingOrOperating || storing)

theorem listedGoodsBusinessProhibited (storing : Bool) :
    prohibitedGoodsActivity true true true storing = true := by
  simp [prohibitedGoodsActivity]

example : prohibitedGoodsActivity true true false true = true := by decide
example : prohibitedGoodsActivity false true true true = false := by decide
example : prohibitedGoodsActivity true false true true = false := by decide

/- 原文
第三十二条　归德府古城内禁止露天烧烤食品，禁止焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘或者恶臭气体的物质。
-/

/- 归德府古城内露天烧烤与焚烧禁令。古城内露天烧烤食品即受禁止。焚烧则以物质明列或者产生有毒有害烟尘、恶臭气体为条件。 -/
def prohibitedOpenAirActivity
    (inOldCity outdoorFoodGrilling burning listedMaterial harmfulSmoke foulGas : Bool) : Bool :=
  inOldCity && (outdoorFoodGrilling || (burning && (listedMaterial || harmfulSmoke || foulGas)))

theorem unlistedOdorousBurningProhibited :
    prohibitedOpenAirActivity true false true false false true = true := by decide

example : prohibitedOpenAirActivity true true false false false false = true := by decide
example : prohibitedOpenAirActivity true false true true false false = true := by decide
example : prohibitedOpenAirActivity true false true false false false = false := by decide

end LocalLaw.«河南省».«商丘市».«商丘古城保护条例»
