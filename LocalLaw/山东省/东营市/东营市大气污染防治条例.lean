import Std

/- 《东营市大气污染防治条例》
东营市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
-/

namespace LocalLaw.«山东省».«东营市».«东营市大气污染防治条例»

/- 原文
第四十二条　禁止生产、销售或者燃放不符合质量标准的烟花爆竹。任何单位和个人不得在市、县（区）人民政府禁止的时段和区域内燃放烟花爆竹。
-/

/- 烟花爆竹质量标准及地方禁放范围。生产、销售、燃放不符合质量标准的烟花爆竹均受禁止。燃放行为还受市、县（区）人民政府划定的禁止时段和区域约束 -/
inductive FireworkActivity where
  | production
  | sale
  | discharge

def fireworkActivityProhibited (activity : FireworkActivity)
    (meetsQualityStandard inProhibitedTime inProhibitedArea : Bool) : Bool :=
  !meetsQualityStandard || match activity with
  | .production | .sale => false
  | .discharge => inProhibitedTime && inProhibitedArea

theorem conformingDischargeProhibitedInDesignatedTimeAndArea :
    fireworkActivityProhibited .discharge true true true = true := by decide

example : fireworkActivityProhibited .sale false false false = true := by decide
example : fireworkActivityProhibited .production false false false = true := by decide
example : fireworkActivityProhibited .discharge false false false = true := by decide
example : fireworkActivityProhibited .discharge true false true = false := by decide
example : fireworkActivityProhibited .discharge true true false = false := by decide
example : fireworkActivityProhibited .sale true true true = false := by decide

end LocalLaw.«山东省».«东营市».«东营市大气污染防治条例»
