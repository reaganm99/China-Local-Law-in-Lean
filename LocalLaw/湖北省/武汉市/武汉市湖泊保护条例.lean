import Std

/- 《武汉市湖泊保护条例》
武汉市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市湖泊保护条例»

/- 原文
第十七条　禁止在湖泊规划控制范围内从事采石、爆破等侵害湖泊的活动。
-/

/- 湖泊规划控制范围内一般侵害禁令。在湖泊规划控制范围内禁止侵害湖泊的活动 -/
def lakeHarmInPlanningZoneProhibited (insideLakePlanningControlZone activityHarmsLake : Bool) : Bool :=
  insideLakePlanningControlZone && activityHarmsLake

theorem lakeHarmInPlanningZoneProhibitedBoundary :
    lakeHarmInPlanningZoneProhibited true true = true ∧ lakeHarmInPlanningZoneProhibited true false = false := by decide

example : lakeHarmInPlanningZoneProhibited true true = true := by decide
example : lakeHarmInPlanningZoneProhibited true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市湖泊保护条例»
