import Std

/- 《呼和浩特市殡葬管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-06-20
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市殡葬管理条例»

/- 原文
第二十一条　实行土葬的地区，应当加强管理，积极创造条件，有计划有步骤地推行火葬。
土葬区内的人员自愿火葬的，他人不得干涉，所在地旗县区人民政府民政部门应当提供便利。
-/

/- 土葬区自愿火葬的民政便利义务。土葬区人员自愿火葬时，所在地旗县区民政部门负有提供便利的义务。 -/
def CivilAffairsFacilitationRequired
    (inBurialDistrict voluntary localCivilAffairs : Bool) : Prop :=
  inBurialDistrict = true ∧ voluntary = true ∧ localCivilAffairs = true

theorem localCivilAffairsMustFacilitate {district voluntary localDepartment : Bool}
    (hd : district = true) (hv : voluntary = true) (hl : localDepartment = true) :
    CivilAffairsFacilitationRequired district voluntary localDepartment :=
  ⟨hd, hv, hl⟩

example : CivilAffairsFacilitationRequired true true true := by
  unfold CivilAffairsFacilitationRequired
  decide
example : ¬ CivilAffairsFacilitationRequired true false true := by
  unfold CivilAffairsFacilitationRequired
  decide

/- 原文
第四十三条　经营性公墓、骨灰堂应当按不低于年度营业额的百分之三提取应急维护保障金，实行专账管理。
应急维护保障金应当用于墓地饱和后的应急维护，在民政部门监督下专款专用，不得挪作他用。
-/

/- 经营性殡葬设施保障金的民政监督。经营性公墓与骨灰堂按不低于年度营业额百分之三提取保障金并专账管理，资金在民政部门监督下用于墓地饱和后的应急维护。 -/
def MaintenanceFundCompliant (turnover reserve : Nat)
    (separateAccount dedicatedPostSaturationMaintenance civilAffairsSupervision : Bool) : Prop :=
  3 * turnover ≤ 100 * reserve ∧ separateAccount = true ∧
    dedicatedPostSaturationMaintenance = true ∧ civilAffairsSupervision = true

theorem fundBelowMinimumFails {turnover reserve : Nat}
    {account maintenance supervision : Bool} (shortfall : 100 * reserve < 3 * turnover) :
    ¬ MaintenanceFundCompliant turnover reserve account maintenance supervision := by
  intro compliant
  exact Nat.not_lt_of_ge compliant.1 shortfall

example : MaintenanceFundCompliant 100 3 true true true := by
  unfold MaintenanceFundCompliant
  decide
example : ¬ MaintenanceFundCompliant 100 2 true true true := by
  unfold MaintenanceFundCompliant
  decide
example : ¬ MaintenanceFundCompliant 100 3 true true false := by
  unfold MaintenanceFundCompliant
  decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市殡葬管理条例»
