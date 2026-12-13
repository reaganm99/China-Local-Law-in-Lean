import Std

/- 《宜宾市李庄古镇保护条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市李庄古镇保护条例»

/- 原文
第三条　李庄古镇的保护范围由《四川李庄历史文化名镇保护规划》确定，分为核心保护区、建设控制区等区域。
-/

/- 古镇保护范围。保护规划确定具体保护范围，包括核心保护区、建设控制区等区域。 -/
inductive LizhuangProtectiveZone
  | core | constructionControl | otherPlanZone
  deriving DecidableEq

def lizhuangZone (planDesignates : Bool) (category : LizhuangProtectiveZone) :
    Option LizhuangProtectiveZone :=
  if planDesignates then some category else none

theorem coreZoneRequiresDesignation : lizhuangZone false .core = none := rfl

example : lizhuangZone true .constructionControl = some .constructionControl := rfl
example : lizhuangZone false .otherPlanZone ≠ some .otherPlanZone := by decide

end LocalLaw.«四川省».«宜宾市».«宜宾市李庄古镇保护条例»
