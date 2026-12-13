import Std

/- 《天津市绿化条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
-/

namespace LocalLaw.«天津市».«本级».«天津市绿化条例»

/- 原文
第二十七条　依托水系、道路、公园绿地、防护林带等自然资源和线性廊道，统筹规划和建设纵横贯通的绿道网络，坚持自然生态、简约多样，为公众提供便捷舒适的慢行、健身、休闲空间。
-/

/- 绿道网络的资源依托及公众用途。依托自然资源或线性廊道统筹规划和建设贯通绿道，为公众提供慢行健身休闲空间 -/
def greenwayNetworkPlanning (naturalResource linearCorridor coordinatedNetworkPlanning publicRecreationalService : Bool) : Bool :=
  (naturalResource || linearCorridor) && coordinatedNetworkPlanning && publicRecreationalService

theorem greenwayNetworkPlanningBoundary :
    greenwayNetworkPlanning true true true true = true ∧ greenwayNetworkPlanning true true true false = false := by decide

example : greenwayNetworkPlanning true true true true = true := by decide
example : greenwayNetworkPlanning true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市绿化条例»
