import Std

/- 《鄂尔多斯市水资源管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2023-10-09，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市水资源管理条例»

/- 原文
第十六条　实行地下水取水总量控制和水位控制制度。
地下水取水总量应当控制在可开采量内，地下水位应当符合水位控制指标。
-/

/- 地下水取用控制。取水总量不超过可开采量，水位须符合控制指标。 -/
def groundwaterControl (withdrawal available : Nat) (levelMeetsIndex : Bool) : Bool :=
  decide (withdrawal ≤ available) && levelMeetsIndex

theorem groundwaterControlOfBoth (withdrawal available : Nat) (levelMeetsIndex : Bool) :
    groundwaterControl withdrawal available levelMeetsIndex = true ↔
      withdrawal ≤ available ∧ levelMeetsIndex = true := by
  simp [groundwaterControl]

example : groundwaterControl 100 100 true = true := by decide
example : groundwaterControl 101 100 true = false := by decide
example : groundwaterControl 99 100 false = false := by decide

/- 原文
第二十七条　回收的闲置水指标进行再配置的，相关费用按照现行价格收取。同等条件下，可以优先配置给原使用权人取用水项目。
-/

/- 回收闲置水指标再配置。再配置相关费用按现行价格收取；同等条件下原使用权人的取用水项目可以优先获配。 -/
def reallocationPriority (recoveredIdle equivalentConditions formerHolderProject : Bool) : Bool :=
  recoveredIdle && equivalentConditions && formerHolderProject

theorem reallocationPriorityRequiresEqualConditions
    (recoveredIdle equivalentConditions formerHolderProject : Bool)
    (eligible : reallocationPriority recoveredIdle equivalentConditions formerHolderProject = true) :
    equivalentConditions = true := by
  cases equivalentConditions <;> simp_all [reallocationPriority]

example : reallocationPriority true true true = true := by decide
example : reallocationPriority true false true = false := by decide
example : reallocationPriority true true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市水资源管理条例»
