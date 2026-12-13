import Std

/- 《山西省外来投资促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
-/

namespace LocalLaw.«山西省».«本级».«山西省外来投资促进条例»

/- 原文
第二十条　供水、供电、供热、供气、排水与污水处理、通信、邮政等公共服务机构，应当向外来投资者提供安全、方便、快捷、稳定和价格合理的公共服务。
-/

/- 外来投资者公共服务标准。公共服务机构向外来投资者提供服务时应同时满足安全、方便、快捷、稳定及价格合理五项要求。 -/
def investmentPublicServiceCompliant
    (safe convenient prompt stable reasonablyPriced : Bool) : Bool :=
  safe && convenient && prompt && stable && reasonablyPriced

theorem unreasonablePriceFailsServiceDuty (safe convenient prompt stable : Bool) :
    investmentPublicServiceCompliant safe convenient prompt stable false = false := by
  simp [investmentPublicServiceCompliant]

example : investmentPublicServiceCompliant true true true true true = true := rfl
example : investmentPublicServiceCompliant true true true true false = false := rfl
example : investmentPublicServiceCompliant true false true true true = false := rfl

end LocalLaw.«山西省».«本级».«山西省外来投资促进条例»
