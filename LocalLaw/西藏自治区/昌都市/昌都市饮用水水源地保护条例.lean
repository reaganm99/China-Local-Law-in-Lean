import Std

/- 《昌都市饮用水水源地保护条例》
昌都市人民代表大会常务委员会 · 索引公布日 2025-07-28，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市饮用水水源地保护条例»

/- 原文
第三条　饮用水水源地根据供水规模分为集中式饮用水水源地和分散式饮用水水源地。
集中式饮用水水源地，是指进入输水管网送到用户和具有一定供水规模的在用、备用和规划水源地。
分散式饮用水水源地，是指供水小于一定规模的在用、备用和规划水源地。
-/

/- 集中式饮用水水源地的分类条件。在用、备用和规划水源地进入输水管网送到用户且达到一定供水规模时，满足集中式分类条件。 -/
def isCentralized (deliveredByNetwork meetsScale : Bool) : Bool :=
  deliveredByNetwork && meetsScale

theorem centralizedRequiresDelivery :
    isCentralized false true = false := by decide

example : isCentralized true true = true := by decide
example : isCentralized true false = false := by decide

/- 原文
第十八条　市、县（区）人民政府水行政主管部门在分散式饮用水水源保护范围内采取必要的保护和污染防治措施：
（一）河流、湖库型水源，取水点应当尽量靠近河流中泓线、湖库中心或者距离河岸、湖边较远的地方；
（二）采用相对封闭的水井；
（三）在泉水水源附近建设引泉池，设立人畜分离的饮水模式。
-/

/- 分散式饮用水水源保护范围内的行政职责。在该保护范围内，市和县（区）人民政府水行政主管部门承担保护和污染防治职责。 -/
inductive WaterAuthorityLevel where
  | city | countyOrDistrict | other
  deriving DecidableEq

def hasDispersedProtectionDuty (level : WaterAuthorityLevel) (withinArea : Bool) : Bool :=
  withinArea && (decide (level = .city) || decide (level = .countyOrDistrict))

theorem cityWaterAuthorityInScope :
    hasDispersedProtectionDuty .city true = true := by decide

example : hasDispersedProtectionDuty .countyOrDistrict true = true := by decide
example : hasDispersedProtectionDuty .countyOrDistrict false = false := by decide

end LocalLaw.«西藏自治区».«昌都市».«昌都市饮用水水源地保护条例»
