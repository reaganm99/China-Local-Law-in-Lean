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


/- 《秦皇岛市沿海防护林条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市沿海防护林条例».Extra2

/- 原文
第二条　本条例所称沿海防护林，是指在本市海岸高潮线起向陆地延伸一千米范围内和本市沿海国有林场范围内建立的，以防风固沙、水土保持和生物多样性保护为主要功能的沿海森林生态防御体系，具体边界范围由《秦皇岛市沿海防护林保护利用规划》界定。
除上述范围外，符合全国沿海防护林体系建设工程规划的纵深防护林，应当纳入《秦皇岛市沿海防护林保护利用规划》，依据国家、省有关法律、法规规定落实建设、管理和保护措施。
-/

/- 规划范围及纵深防护林纳入规则。高潮线向陆地一千米范围与沿海国有林场是规划界定的一般地域范围；范围外符合全国工程规划的纵深防护林应纳入市规划。 -/
def ordinaryCoastalGeography (landwardMeters : Option Nat) (inCoastalStateForest : Bool) : Bool :=
  inCoastalStateForest || (landwardMeters.map fun meters => decide (meters ≤ 1000)).getD false

def additionalPlanningRequired (inOrdinaryGeography meetsNationalProjectPlan : Bool) : Bool :=
  !inOrdinaryGeography && meetsNationalProjectPlan

theorem coastalPlanningBoundaries :
    ordinaryCoastalGeography (some 1000) false = true ∧
    additionalPlanningRequired false true = true := by decide

example : ordinaryCoastalGeography (some 1001) true = true := by decide
example : ordinaryCoastalGeography (some 1001) false = false := by decide
example : additionalPlanningRequired false false = false := by decide

/- 原文
第二十四条　在沿海防护林内从事各种活动不得妨害林木的生长，不得造成土地沙化、盐碱化、水土流失和地下水超采，不得破坏沿海防护林的生长环境和防护效能。
-/

/- 沿海防护林活动禁限。活动妨害林木生长、造成所列土地和水环境后果，或者破坏生长环境或防护效能，任一项即可触发本条禁止。 -/
def activityProhibited (harmsGrowth desertifies salinizes erodes overdrawsGroundwater
    harmsGrowthEnvironment harmsProtectiveFunction : Bool) : Bool :=
  harmsGrowth || desertifies || salinizes || erodes || overdrawsGroundwater ||
    harmsGrowthEnvironment || harmsProtectiveFunction

theorem anyListedImpactProhibits (a b c d e f g : Bool)
    (h : a = true ∨ b = true ∨ c = true ∨ d = true ∨ e = true ∨ f = true ∨ g = true) :
    activityProhibited a b c d e f g = true := by
  rcases h with h | h | h | h | h | h | h <;> simp [activityProhibited, h]

example : activityProhibited false false false true false false false = true := by decide
example : activityProhibited false false false false false false false = false := by decide

/- 原文
第三十一条　违反本条例第二十条规定，破坏或者擅自移动沿海防护林保护标志的，由市、县（区）林业行政主管部门恢复沿海防护林保护标志，所需费用由违法者承担。
-/

/- 保护标志恢复及费用。破坏或擅自移动保护标志时，市或县（区）林业行政主管部门恢复，违法者承担所需费用。 -/
inductive ForestMarkAuthority where
  | municipalOrCountyDistrictForestry
  deriving DecidableEq

inductive ForestMarkCostBearer where
  | violator
  deriving DecidableEq

def markRemedy (damaged moved authorized : Bool) :
    Option (ForestMarkAuthority × ForestMarkCostBearer) :=
  if damaged || (moved && !authorized) then
    some (.municipalOrCountyDistrictForestry, .violator)
  else none

theorem restorationAndCostFollowViolation (moved authorized : Bool) :
    markRemedy true moved authorized = some (.municipalOrCountyDistrictForestry, .violator) := by
  simp [markRemedy]

example : markRemedy false true false = some (.municipalOrCountyDistrictForestry, .violator) := by decide
example : markRemedy false true true = none := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市沿海防护林条例».Extra2
