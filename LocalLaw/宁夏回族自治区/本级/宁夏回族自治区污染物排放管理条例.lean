import Std

/- 《宁夏回族自治区污染物排放管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区污染物排放管理条例»

/- 原文
第十六条　实行排污许可管理的企业事业单位和其他生产经营者变更名称、住所、法定代表人或者主要负责人的，应当自变更之日起三十日内，向审批部门申请办理排污许可证变更手续。
实行排污许可管理的企业事业单位和其他生产经营者适用的污染物排放标准、重点污染物总量控制要求发生变化，需要对排污许可证进行变更的，审批部门可以依法对排污许可证相应事项进行变更。
-/

/- 排污许可证变更申请。在实行排污许可管理的前提下，四类主体信息任一变更即须在三十日内申请。 -/
def mustApplyForPermitChange (managed name residence representative principal : Bool) : Bool :=
  managed && (name || residence || representative || principal)

def permitChangeRequirementMet (managed name residence representative principal : Bool)
    (daysAfterChange : Nat) : Bool :=
  !mustApplyForPermitChange managed name residence representative principal ||
    decide (daysAfterChange ≤ 30)

theorem permitChangeDeadlineBoundary (managed name residence representative principal : Bool)
    (h : mustApplyForPermitChange managed name residence representative principal = true) :
    permitChangeRequirementMet managed name residence representative principal 30 = true ∧
    permitChangeRequirementMet managed name residence representative principal 31 = false := by
  simp [permitChangeRequirementMet, h]

example : permitChangeRequirementMet true false true false false 30 = true := by decide
example : permitChangeRequirementMet true false false false true 31 = false := by decide

/- 原文
第十七条　排污许可证有效期届满，实行排污许可管理的企业事业单位和其他生产经营者需要继续排放污染物的，应当于排污许可证有效期届满六十日前向审批部门提出申请。审批部门应当自受理申请之日起二十日内完成审查；对符合条件的予以延续，对不符合条件的不予延续并书面说明理由。
-/

/- 排污许可证延续时限。届满后需要继续排放的申请人应至少提前六十日提出延续申请。审批部门自受理起二十日内完成审查。 -/
def renewalTimingMet (daysBeforeExpiry daysAfterAcceptance : Nat) : Bool :=
  decide (60 ≤ daysBeforeExpiry) && decide (daysAfterAcceptance ≤ 20)

theorem renewalTimingBounds (daysBeforeExpiry daysAfterAcceptance : Nat)
    (h : renewalTimingMet daysBeforeExpiry daysAfterAcceptance = true) :
    60 ≤ daysBeforeExpiry ∧ daysAfterAcceptance ≤ 20 := by
  simpa [renewalTimingMet] using h

example : renewalTimingMet 60 20 = true := by decide
example : renewalTimingMet 59 20 = false := by decide
example : renewalTimingMet 60 21 = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区污染物排放管理条例»
