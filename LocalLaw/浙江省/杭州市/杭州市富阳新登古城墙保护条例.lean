import Std

/- 《杭州市富阳新登古城墙保护条例》
杭州市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市富阳新登古城墙保护条例»

/- 原文
第十三条　保护管理机构具体负责护城河环境整治工作，开展截污和生态补水工程，提升护城河水质，改善护城河景观。
-/

/- 护城河环境整治的列明工程。将截污和生态补水作为保护管理机构开展的两项工程 -/
def moatWorks (sewageInterception ecologicalReplenishment : Bool) : Bool :=
  sewageInterception && ecologicalReplenishment

theorem moatWorks_require_both (s e : Bool) :
    moatWorks s e = true ↔ s = true ∧ e = true := by
  cases s <;> cases e <;> decide

example : moatWorks true true = true := by decide
example : moatWorks false true = false := by decide

/- 原文
第二十条　保护管理机构具体负责古城墙周边环境整治，提升文化展示、旅游观光、休闲体验等功能，保持周边环境与古城墙和谐统一。
-/

/- 古城墙周边整治的列明目标。同时记录文化展示、旅游观光、休闲体验三项功能提升及环境与古城墙的协调 -/
def surroundingsGoals (culture tourism recreation harmony : Bool) : Bool :=
  culture && tourism && recreation && harmony

theorem surroundingsGoals_require_all (c t r h : Bool) :
    surroundingsGoals c t r h = true ↔
      c = true ∧ t = true ∧ r = true ∧ h = true := by
  cases c <;> cases t <;> cases r <;> cases h <;> decide

example : surroundingsGoals true true true true = true := by decide
example : surroundingsGoals true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市富阳新登古城墙保护条例»
