import Std

/- 《西安市黑河引水系统保护条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-07-05，施行日 2024-07-05
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
-/

namespace LocalLaw.«陕西省».«西安市».«西安市黑河引水系统保护条例»

/- 原文
第十二条　水库大坝保护区域内，禁止从事爆破、打井、采石、采矿、挖砂、取土、修建墓地等危害大坝安全的活动。
-/

/- 大坝保护区的危害活动禁令。水库大坝保护区域内禁止危害大坝安全的活动 -/
def damProtectedZoneHazardProhibited (insideDamProtectionArea activityThreatensDamSafety : Bool) : Bool :=
  insideDamProtectionArea && activityThreatensDamSafety

theorem damProtectedZoneHazardProhibitedBoundary :
    damProtectedZoneHazardProhibited true true = true ∧ damProtectedZoneHazardProhibited true false = false := by decide

example : damProtectedZoneHazardProhibited true true = true := by decide
example : damProtectedZoneHazardProhibited true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市黑河引水系统保护条例»
