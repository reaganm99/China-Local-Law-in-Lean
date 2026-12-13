import Std

/- 《秦皇岛市沿海防护林条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市沿海防护林条例»

/- 原文
第二十二条　占用林地的单位按照国家规定标准缴纳的森林植被恢复费，应当由市、县（区）林业行政主管部门专项用于在《秦皇岛市沿海防护林保护利用规划》的范围内补植。补植面积应当不低于所占用林地面积。
补植沿海防护林应当符合本条例第十四条规定的有关要求，补植面积超过五公顷的，县（区）林业行政主管部门应当拟定补植方案，并提请市林业行政主管部门批准。
-/

/- 森林植被恢复费的补植用途、面积及方案报批。补植应当在规划范围内，面积不小于占用面积，并符合第十四条。超过五公顷时，还要求县级林业主管部门拟定方案并提请市级林业主管部门批准。 -/
-- 面积以平方米计，五公顷等于五万平方米。
def replantingConditions (occupiedArea replantedArea : Nat)
    (withinPlan compliesWithArticle14 countyDrafted submittedToCity : Bool) : Prop :=
  replantedArea ≥ occupiedArea ∧ withinPlan = true ∧
    compliesWithArticle14 = true ∧
    (replantedArea > 50000 → countyDrafted = true ∧ submittedToCity = true)

theorem replantingAtFiveHectares (occupiedArea : Nat)
    (withinPlan compliesWithArticle14 countyDrafted submittedToCity : Bool) :
    replantingConditions occupiedArea 50000 withinPlan compliesWithArticle14
      countyDrafted submittedToCity ↔
      50000 ≥ occupiedArea ∧ withinPlan = true ∧ compliesWithArticle14 = true := by
  have threshold : ¬ (50000 : Nat) > 50000 := by decide
  simp [replantingConditions, threshold]

example : replantingConditions 50000 50000 true true false false := by
  unfold replantingConditions
  decide

example : ¬ replantingConditions 50000 50001 true true true false := by
  unfold replantingConditions
  decide

/- 原文
第三十九条　本条例所称有林地是指连续面积大于一亩、郁闭度0.2以上，附着有森林植被的沿海防护林林地。
-/

/- 沿海防护林有林地的认定。有林地须属于沿海防护林林地，连续面积严格大于一亩，郁闭度至少为百分之二十，并附着森林植被。 -/
-- 面积用亩的千分数计，郁闭度用千分数计。
def qualifyingForestedLand (areaMilliMu canopyPermille : Nat)
    (isCoastalShelterbelt hasForestVegetation : Bool) : Prop :=
  areaMilliMu > 1000 ∧ canopyPermille ≥ 200 ∧
    isCoastalShelterbelt = true ∧ hasForestVegetation = true

theorem oneMuExcluded (canopyPermille : Nat)
    (isCoastalShelterbelt hasForestVegetation : Bool) :
    ¬ qualifyingForestedLand 1000 canopyPermille isCoastalShelterbelt hasForestVegetation := by
  intro qualifies
  exact (Nat.lt_irrefl 1000) qualifies.1

example : qualifyingForestedLand 1001 200 true true := by
  unfold qualifyingForestedLand
  decide

example : ¬ qualifyingForestedLand 1001 199 true true := by
  unfold qualifyingForestedLand
  decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市沿海防护林条例»
