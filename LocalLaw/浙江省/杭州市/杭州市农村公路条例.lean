import Std

/- 《杭州市农村公路条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-01-02，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市农村公路条例»

/- 原文
第四十六条　对农村公路以外的，实际承担交通运输公共服务功能的农村道路（包含林道、机耕道等），区、县（市）人民政府可以参照本条例，制定相应的建设、养护及资金管理办法。
-/

/- 参照制定办法的道路条件。区、县（市）人民政府可以对农村公路以外、实际承担交通运输公共服务功能的农村道路参照本条例制定相应办法 -/
def roadEligibleForReference (ruralRoad ruralHighway providesTransportPublicService : Bool) : Bool :=
  ruralRoad && !ruralHighway && providesTransportPublicService

theorem ruralHighwayExcludedFromReference (providesService : Bool) :
    roadEligibleForReference true true providesService = false := by
  rfl

example : roadEligibleForReference true false true = true := by decide
example : roadEligibleForReference true false false = false := by decide

/- 原文
第四十七条　本条例下列用语的含义：
（一）县道，是指除国道、省道以外的县际间公路，以及连接县级人民政府所在地与乡镇人民政府和主要商品、农产品生产、集散地的公路；
（二）乡道，是指除县道及县道以上等级公路以外的乡际间公路，以及连接乡镇人民政府所在地与建制村的公路；
（三）村道，是指除乡道及乡道以上等级公路以外的连接建制村与建制村、建制村与自然村、自然村与自然村、建制村与外部的公路，不包括村内街巷和农田间的机耕道；
（四）附属设施，是指为了保护农村公路和保障农村公路安全畅通所设置的农村公路安全防护、排水、养护、管理、运营服务、交通安全等设施、设备以及专用建筑物、构筑物等。
-/

/- 第三项村道的定义。连接方式符合列举范围且不属于乡道及以上等级，方可归入村道，村内街巷和农田间机耕道除外 -/
def villageRoad (qualifyingConnection townshipOrHigher villageLane farmTrack : Bool) : Bool :=
  !townshipOrHigher && !villageLane && !farmTrack && qualifyingConnection

theorem farmTrackExcludedFromVillageRoad (qualifyingConnection townshipOrHigher villageLane : Bool) :
    villageRoad qualifyingConnection townshipOrHigher villageLane true = false := by
  cases townshipOrHigher <;> cases villageLane <;> rfl

example : villageRoad true false false false = true := by decide
example : villageRoad true false true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市农村公路条例»
