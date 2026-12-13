import Std

/- 《辽阳市历史文化名城保护条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2021-12-06
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市历史文化名城保护条例»

/- 原文
第二十条　在历史文化名城、历史文化名镇、历史文化名村保护范围内，禁止以下活动：
（一）开山、开矿、采石等破坏传统格局和历史风貌的活动；
（二）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（三）占用保护规划确定保留的道路、河湖水系、园林绿地等。
-/

/- 第三项占用保护规划确定保留的用地。在历史文化名城、名镇或名村保护范围内，禁止占用保护规划确定保留的道路、河湖水系、园林绿地等。 -/
def prohibitedReservedSiteOccupation (withinProtectedArea reservedByPlan occupied : Bool) :
    Bool :=
  withinProtectedArea && reservedByPlan && occupied

theorem reservedSiteOccupationProhibited (withinProtectedArea reservedByPlan : Bool) :
    prohibitedReservedSiteOccupation withinProtectedArea reservedByPlan true = true ↔
      withinProtectedArea = true ∧ reservedByPlan = true := by
  simp [prohibitedReservedSiteOccupation]

example : prohibitedReservedSiteOccupation true true true = true := by decide
example : prohibitedReservedSiteOccupation true false true = false := by decide
example : prohibitedReservedSiteOccupation false true true = false := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市历史文化名城保护条例»
