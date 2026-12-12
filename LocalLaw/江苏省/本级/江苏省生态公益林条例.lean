import Std

/- 《江苏省生态公益林条例》
江苏省人民代表大会常务委员会 · 索引公布日 2017-06-03，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
-/

namespace LocalLaw.«江苏省».«本级».«江苏省生态公益林条例»

/- 原文
第七条　任何单位和个人都有保护生态公益林的义务，有权检举和制止破坏生态公益林的行为。
在生态公益林建设、保护和管理工作中成绩显著的单位和个人，地方各级人民政府应当给予表彰、奖励。
-/

/- 表彰奖励。在生态公益林建设、保护和管理工作中成绩显著的单位或个人，地方各级人民政府应当给予表彰、奖励。 -/
inductive RecognitionCandidate where
  | organization | person

def recognitionRequired (candidate : RecognitionCandidate)
    (significantAchievementsInCoveredWork : Bool) : Bool :=
  match candidate with
  | .organization | .person => significantAchievementsInCoveredWork

theorem unitsAndPersonsSameRecognitionCriterion (significantAchievementsInCoveredWork : Bool) :
    recognitionRequired .organization significantAchievementsInCoveredWork =
      recognitionRequired .person significantAchievementsInCoveredWork := by
  rfl

example : recognitionRequired .organization true = true := by decide
example : recognitionRequired .person false = false := by decide

/- 原文
第二十条　因占用减少的国家级、省级生态公益林的面积，由所在地县级林业行政主管部门按照“占一补一”的原则，在本行政区域内组织异地恢复，本行政区域内异地恢复困难的，应当向上一级林业行政主管部门提出申请，由上一级林业行政主管部门在本级行政区域内组织异地恢复，异地恢复所需费用由提出申请的县（市、区）人民政府承担。
-/

/- 占用后的异地恢复和经费。占用造成国家级、省级生态公益林面积减少时，按减少面积等量异地恢复。县域内恢复困难时，县级林业行政主管部门申请上一级林业行政主管部门在本级行政区域内组织恢复，费用由申请地县（市、区）人民政府承担。 -/
inductive RestorationPlan where
  | countyOrganized (area : Nat)
  | upperLevelOnCountyApplication (area : Nat) (applicantCountyPays : Bool)
  deriving DecidableEq

def restorationForAreaLost (lostArea : Nat) (countyRestorationDifficult : Bool) :
    Option RestorationPlan :=
  match lostArea with
  | 0 => none
  | area + 1 =>
      if countyRestorationDifficult then
        some (.upperLevelOnCountyApplication (area + 1) true)
      else
        some (.countyOrganized (area + 1))

theorem upwardRestorationPreservesAreaAndAssignsCost (lostArea : Nat) (positive : 0 < lostArea) :
    restorationForAreaLost lostArea true =
      some (.upperLevelOnCountyApplication lostArea true) := by
  cases lostArea with
  | zero => exact False.elim (Nat.not_lt_zero 0 positive)
  | succ area => rfl

example : restorationForAreaLost 7 true =
    some (.upperLevelOnCountyApplication 7 true) := by decide
example : restorationForAreaLost 7 false =
    some (.countyOrganized 7) := by decide
example : restorationForAreaLost 0 true = none := by decide

end LocalLaw.«江苏省».«本级».«江苏省生态公益林条例»
