import Std

/-
《北京市献血条例》 · 2021年11月26日通过，2022年2月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
-/

namespace LocalLaw.«北京市».«献血»

/- 原文
第二十三条　单位应当为献血者参加献血提供便利条件，并可以根据实际情况给予适当补贴、奖励。
-/

-- 限于单位为献血者参加献血提供便利的义务。补贴、奖励的适当性由调用方判断。
@[reducible]
def convenienceDutyMet (providedConvenience _gaveSubsidyOrReward : Bool) : Prop :=
  providedConvenience = true

theorem subsidyOrRewardDoesNotReplaceConvenience (providedConvenience : Bool) :
    convenienceDutyMet providedConvenience true ↔ providedConvenience = true := by
  rfl

example : convenienceDutyMet true false := by decide
example : convenienceDutyMet true true := by decide
example : ¬ convenienceDutyMet false true := by decide

/- 原文
第二十九条　市、区献血工作机构应当根据同级人民政府制定的献血工作年度计划，制定本行政区域的具体实施方案，明确献血动员组织等工作的时间进度安排和支持措施。
-/

-- 限于市、区献血工作机构已经制定的本行政区域实施方案。
@[reducible]
def implementationPlanMeetsArticle (basedOnSameLevelPlan specifiesSchedule specifiesSupport : Bool) :
    Prop :=
  basedOnSameLevelPlan = true ∧ specifiesSchedule = true ∧ specifiesSupport = true

theorem implementationPlanRequiresScheduleAndSupport (schedule support : Bool) :
    implementationPlanMeetsArticle true schedule support ↔ schedule = true ∧ support = true := by
  simp [implementationPlanMeetsArticle]

example : implementationPlanMeetsArticle true true true := by decide
example : ¬ implementationPlanMeetsArticle true true false := by decide
example : ¬ implementationPlanMeetsArticle true false true := by decide
example : ¬ implementationPlanMeetsArticle false true true := by decide

/- 原文
第三十条　国家机关、企事业单位、社会团体应当明确负责献血动员组织工作的部门或者人员，每年至少开展一次献血动员组织活动。
-/

-- 对国家机关、企事业单位、社会团体，按单个年度判断。
@[reducible]
def annualMobilizationMeetsArticle (departmentAssigned personAssigned : Bool) (events : Nat) :
    Prop :=
  (departmentAssigned = true ∨ personAssigned = true) ∧ 1 ≤ events

theorem annualMobilizationNeedsResponsiblePartyAndActivity
    {departmentAssigned personAssigned : Bool} {events : Nat}
    (h : annualMobilizationMeetsArticle departmentAssigned personAssigned events) :
    (departmentAssigned = true ∨ personAssigned = true) ∧ 0 < events := by
  exact ⟨h.1, h.2⟩

example : annualMobilizationMeetsArticle true false 1 := by decide
example : annualMobilizationMeetsArticle false true 1 := by decide
example : ¬ annualMobilizationMeetsArticle true true 0 := by decide
example : ¬ annualMobilizationMeetsArticle false false 1 := by decide

end LocalLaw.«北京市».«献血»
