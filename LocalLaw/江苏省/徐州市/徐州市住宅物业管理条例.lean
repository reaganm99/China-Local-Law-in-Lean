import Std

/- 《徐州市住宅物业管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-06-10，施行日 2025-06-10
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市住宅物业管理条例»

/- 原文
第二十四条　业主委员会是业主大会的执行机构，由业主大会选举产生，并以其选举产生之日为成立日期。
业主委员会由主任、副主任及委员组成，每届任期三至五年，可以连选连任。业主委员会由五至十一人单数组成，具体人数、任期由业主大会议事规则确定。
-/

/- 业主委员会人数和每届任期。业主委员会由五至十一人单数组成，每届任期三至五年。 -/
def committeeSizeAndTermValid (members years : Nat) : Bool :=
  decide (5 ≤ members ∧ members ≤ 11 ∧ members % 2 = 1 ∧
    3 ≤ years ∧ years ≤ 5)

theorem sevenMemberCommitteeWithinTermBounds (years : Nat)
    (minTerm : 3 ≤ years) (maxTerm : years ≤ 5) :
    committeeSizeAndTermValid 7 years = true := by
  unfold committeeSizeAndTermValid
  exact decide_eq_true (by exact ⟨by decide, by decide, by decide, minTerm, maxTerm⟩)

example : committeeSizeAndTermValid 11 5 = true := by decide
example : committeeSizeAndTermValid 10 5 = false := by decide
example : committeeSizeAndTermValid 11 6 = false := by decide

/- 原文
第六十七条　在已设立物业专项维修资金账户的住宅物业管理区域，业主未交存物业专项维修资金或者分户账物业专项维修资金余额不足首期交存额百分之三十的，应当按照国家、省和本市的相关规定及时补交或者续交。
-/

/- 已设立物业专项维修资金账户的住宅物业管理区域。未交存或分户账余额不足首期交存额百分之三十的，应及时补交或者续交。 -/
def maintenanceContributionDue (accountEstablished hasDeposited : Bool)
    (balance initialAmount : Nat) : Bool :=
  accountEstablished &&
    (!hasDeposited || decide (100 * balance < 30 * initialAmount))

theorem exactThirtyPercentDoesNotTriggerTopUp (balance initialAmount : Nat)
    (threshold : 100 * balance = 30 * initialAmount) :
    maintenanceContributionDue true true balance initialAmount = false := by
  simp [maintenanceContributionDue, threshold]

example : maintenanceContributionDue true true 29 100 = true := by decide
example : maintenanceContributionDue true true 30 100 = false := by decide
example : maintenanceContributionDue true false 30 100 = true := by decide
example : maintenanceContributionDue false false 0 100 = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市住宅物业管理条例»
