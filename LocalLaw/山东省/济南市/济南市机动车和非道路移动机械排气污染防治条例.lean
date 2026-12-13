import Std

/- 《济南市机动车和非道路移动机械排气污染防治条例》
济南市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
-/

namespace LocalLaw.«山东省».«济南市».«济南市机动车和非道路移动机械排气污染防治条例»

/- 原文
第十六条　在物流园、产业园、工业园、大型商业购物中心、农贸批发市场等物流集散地建设集中式充电桩和快速充电桩，为物流配送新能源机动车在城市通行提供便利。
-/

/- 全文。物流集散地建设集中并快速充电设施便利新能源配送。 -/
def logisticsChargingSite16 (logisticsHub centralizedCharging rapidCharging supportsNewEnergyDistribution : Bool) : Bool := logisticsHub && centralizedCharging && rapidCharging && supportsNewEnergyDistribution
theorem logisticsChargingSite16Positive : logisticsChargingSite16 true true true true = true := rfl
example : logisticsChargingSite16 true true true true = true := rfl
example : logisticsChargingSite16 true false true true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市机动车和非道路移动机械排气污染防治条例»
