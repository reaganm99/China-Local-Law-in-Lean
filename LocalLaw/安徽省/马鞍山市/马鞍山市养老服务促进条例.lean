import Std

/- 《马鞍山市养老服务促进条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2021-12-27，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市养老服务促进条例»

/- 原文
第二十七条　政府投资举办的养老机构应当坚持公益属性，在保障特困人员集中供养需求的前提下，优先为经济困难的失能老年人、计划生育特殊家庭老年人等政府养老扶助对象提供免费或者低收费托养服务，剩余床位可以向社会开放，收益全部用于公益性养老服务。
-/

/- 政府投资举办的养老机构开放剩余床位后的收益用途。在保障特困人员集中供养需求的前提下，优先提供免费或者低收费托养服务后剩余的床位可以向社会开放。模型仅检查已经开放这类剩余床位时的公益用途要求。 -/
def Art27RevenueCompliant (governmentRun surplusBedsOpened allRevenueForPublicWelfare : Bool) : Bool :=
  !(governmentRun && surplusBedsOpened) || allRevenueForPublicWelfare

theorem publicBedRevenueForPublicWelfare (useForPublicWelfare : Bool)
    (h : Art27RevenueCompliant true true useForPublicWelfare = true) :
    useForPublicWelfare = true := by
  simpa [Art27RevenueCompliant] using h

example : Art27RevenueCompliant true true true = true := by decide
example : Art27RevenueCompliant true true false = false := by decide
example : Art27RevenueCompliant true false false = true := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市养老服务促进条例»
