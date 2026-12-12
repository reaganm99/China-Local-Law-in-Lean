import Std

/- 《江苏省长江水污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
-/

namespace LocalLaw.«江苏省».«本级».«江苏省长江水污染防治条例»

/- 原文
第二十条　因控制不力导致重点水污染物排放总量超过控制指标，造成下游水域地表水功能区水质达不到规定标准且造成严重后果的，由有关人民政府根据国家和省有关规定进行地区间横向生态保护补偿。
-/

/- 第二十条。地区间横向生态保护补偿须有控制不力导致总量超标、下游水质未达标和严重后果。 -/
def triggersHorizontalCompensation
    (weakControlCausedExcess downstreamBelowStandard seriousConsequences : Bool) : Bool :=
  weakControlCausedExcess && downstreamBelowStandard && seriousConsequences

theorem noCompensationWithoutSeriousConsequences (weakControlCausedExcess downstreamBelowStandard : Bool) :
    triggersHorizontalCompensation weakControlCausedExcess downstreamBelowStandard false = false := by
  cases weakControlCausedExcess <;> cases downstreamBelowStandard <;> decide

example : triggersHorizontalCompensation true true true = true := by decide
example : triggersHorizontalCompensation true false true = false := by decide

/- 原文
第二十五条　超过重点水污染物排放总量控制指标的地区，下达控制指标的生态环境主管部门应当责令该地区人民政府限期削减辖区内重点水污染物排放总量。
-/

/- 第二十五条。只有超过总量控制指标才触发下达指标的生态环境主管部门作出限期削减命令。 -/
def triggersReductionOrder (total indicator : Nat) : Bool :=
  decide (indicator < total)

theorem atIndicatorNoReductionOrder (indicator : Nat) :
    triggersReductionOrder indicator indicator = false := by
  simp [triggersReductionOrder]

example : triggersReductionOrder 121 120 = true := by decide
example : triggersReductionOrder 119 120 = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省长江水污染防治条例»
