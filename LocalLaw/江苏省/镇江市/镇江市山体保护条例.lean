import Std

/- 《镇江市山体保护条例》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市山体保护条例»

/- 原文
第二十一条　一、二级山体保护名录的山体保护控制线内已经存在的与山体保护规划不相符合的建（构）筑物、墓地，应当逐步搬迁；对违法的建（构）筑物、墓地，限期清理整治。
-/

/- 既有设施逐步搬迁。一、二级控制线内既有且不符合山体保护规划的建（构）筑物、墓地适用逐步搬迁要求。 -/
def gradualRelocation (level : Nat) (inside existing coveredProperty planningConflict : Bool) : Bool :=
  (level == 1 || level == 2) && inside && existing && coveredProperty && planningConflict

theorem tierThreeDoesNotTriggerRelocation (inside existing coveredProperty planningConflict : Bool) :
    gradualRelocation 3 inside existing coveredProperty planningConflict = false := by
  simp [gradualRelocation]

example : gradualRelocation 2 true true true true = true := by decide
example : gradualRelocation 1 true false true true = false := by decide

/- 原文
第三十条　市、县级市（区）人民政府应当明确山体保护的计划、目标、任务和措施，定期对山体保护总体规划、山体保护规划实施情况及山体资源保护状况进行监督检查，并向同级人民代表大会或者其常务委员会报告山体保护情况，依法接受监督。
-/

/- 同级报告义务。市、县级市与区人民政府向同级人民代表大会或其常务委员会报告山体保护情况。 -/
def satisfiesMountainReporting (toPeerCongress toPeerStandingCommittee : Bool) : Bool :=
  toPeerCongress || toPeerStandingCommittee

theorem eitherPeerBodySatisfiesReporting (congress committee : Bool)
    (h : congress = true ∨ committee = true) :
    satisfiesMountainReporting congress committee = true := by
  rcases h with h | h
  · simp [satisfiesMountainReporting, h]
  · simp [satisfiesMountainReporting, h]

example : satisfiesMountainReporting false true = true := by decide
example : satisfiesMountainReporting false false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市山体保护条例»


/- 《镇江市山体保护条例》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市山体保护条例».Extra12

/- 原文
第十二条　一级、二级山体保护名录以外的山体列入三级山体保护名录。
-/

/- 三级山体保护名录的归类。山体不在一级名录且不在二级名录时，应列入三级名录。 -/
def mustListInTierThree (isMountain inTierOne inTierTwo : Bool) : Bool :=
  isMountain && !inTierOne && !inTierTwo

theorem tierTwoExcludesResidualListing (inTierOne : Bool) :
    mustListInTierThree true inTierOne true = false := by
  cases inTierOne <;> decide

example : mustListInTierThree true false false = true := by decide
example : mustListInTierThree true true false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市山体保护条例».Extra12
