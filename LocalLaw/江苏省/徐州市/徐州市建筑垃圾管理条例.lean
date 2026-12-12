import Std

/- 《徐州市建筑垃圾管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市建筑垃圾管理条例»

/- 原文
第十条　关闭、闲置或者拆除建筑垃圾处置设施、场所的，应当按照封场绿化、复垦或者平整方案，采取必要措施，防止环境污染。
-/

/- 第十条设施场所关闭、闲置或拆除时的防污染措施。分别把关闭、闲置和拆除作为触发事实，措施须遵照适用的封场绿化、复垦或者平整方案 -/
def pollutionMeasuresRequired (closed idle dismantled : Bool) : Bool :=
  closed || idle || dismantled

theorem idleFacilityRequiresPollutionMeasures (closed dismantled : Bool) :
    pollutionMeasuresRequired closed true dismantled = true := by
  cases closed <;> rfl

example : pollutionMeasuresRequired false false true = true := rfl
example : pollutionMeasuresRequired false false false = false := rfl

/- 原文
第二十一条　建筑垃圾应当按照相关标准以及下列要求分类利用：
（一）工程渣土，用于工程回填、矿坑修复、堆山造景、低洼填平等；
（二）工程泥浆，经沉淀、晾晒、脱水干化等固化处理后用于工程回填，或者交由建筑垃圾综合利用企业利用；
（三）工程垃圾、拆除垃圾和装修垃圾交由建筑垃圾综合利用企业利用。
依照前款规定无法利用的，应当交由建筑垃圾处置设施、场所处置。
-/

/- 第二十一条第二项及第二款。可按规定利用的工程泥浆，固化后可用于工程回填，也可交综合利用企业；无法依规定利用的，交处置设施场所 -/
inductive SlurryRoute where
  | backfill
  | utilizationEnterprise
  | disposalFacility
  deriving DecidableEq

def slurryRouteAllowed (usable solidified : Bool) (route : SlurryRoute) : Bool :=
  match route with
  | .backfill => usable && solidified
  | .utilizationEnterprise => usable
  | .disposalFacility => !usable

theorem untreatedUsableSlurryRoute (route : SlurryRoute) :
    slurryRouteAllowed true false route = true ↔ route = .utilizationEnterprise := by
  cases route <;> decide

example : slurryRouteAllowed true true .backfill = true := rfl
example : slurryRouteAllowed true false .backfill = false := rfl
example : slurryRouteAllowed false false .disposalFacility = true := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市建筑垃圾管理条例»
