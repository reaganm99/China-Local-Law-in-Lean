import Std

/- 《宁夏回族自治区道路运输管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区道路运输管理条例»

/- 原文
第十七条　客运班线经营权期限为四年至八年。同一客运线路有三个以上申请人的，交通运输主管部门应当通过招标形式作出许可决定。客运班线经营权转让应当依法进行。
交通运输主管部门应当根据客运班线经营者的车辆类型等级、班线类别和资质条件等确定经营权期限。
客运班线经营权期限届满需要延续经营的，经营者应当在期限届满三十日前向原许可机构重新提出申请。
-/

/- 客运班线经营权许可期限与招标。经营权期限为四年至八年，同一线路有三个以上申请人时须通过招标作出许可决定。 -/
def routeLicenseProcedure (years applicants : Nat) (decidedByTender : Bool) : Prop :=
  4 ≤ years ∧ years ≤ 8 ∧ (3 ≤ applicants → decidedByTender = true)

theorem routeLicenseAtThreeApplicants_iff (years : Nat) (decidedByTender : Bool) :
    routeLicenseProcedure years 3 decidedByTender ↔
      4 ≤ years ∧ years ≤ 8 ∧ decidedByTender = true := by
  constructor
  · rintro ⟨minYears, maxYears, tender⟩
    exact ⟨minYears, maxYears, tender (by decide)⟩
  · rintro ⟨minYears, maxYears, tender⟩
    exact ⟨minYears, maxYears, fun _ => tender⟩

example : routeLicenseProcedure 8 3 true := by unfold routeLicenseProcedure; decide
example : ¬ routeLicenseProcedure 4 3 false := by unfold routeLicenseProcedure; decide
example : ¬ routeLicenseProcedure 9 2 false := by unfold routeLicenseProcedure; decide

/- 原文
第二十三条　从事城市公共汽车客运经营和出租汽车客运经营的，应当向县级以上人民政府交通运输主管部门提出申请。交通运输主管部门应当自受理申请之日起二十日内，作出许可或者不予许可的决定；不予许可的，应当书面通知申请人并说明理由。
城市公共汽车客运经营权和出租汽车经营权转让应当依法进行。
-/

/- 城市公共汽车和出租汽车客运经营许可决定程序。从受理之日起二十日内作出决定，不予许可须书面通知并说明理由。 -/
def transportLicenseProcedure (daysFromAcceptance : Nat)
    (granted writtenNotice reasonsGiven : Bool) : Prop :=
  daysFromAcceptance ≤ 20 ∧ (granted = false → writtenNotice = true ∧ reasonsGiven = true)

theorem transportLicenseDenial_iff (days : Nat) (writtenNotice reasonsGiven : Bool) :
    transportLicenseProcedure days false writtenNotice reasonsGiven ↔
      days ≤ 20 ∧ writtenNotice = true ∧ reasonsGiven = true := by
  constructor
  · rintro ⟨timely, notice⟩
    exact ⟨timely, notice rfl⟩
  · rintro ⟨timely, written, reasons⟩
    exact ⟨timely, fun _ => ⟨written, reasons⟩⟩

example : transportLicenseProcedure 20 false true true := by unfold transportLicenseProcedure; decide
example : ¬ transportLicenseProcedure 20 false true false := by unfold transportLicenseProcedure; decide
example : ¬ transportLicenseProcedure 21 true true true := by unfold transportLicenseProcedure; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区道路运输管理条例»
