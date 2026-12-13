import Std

/- 《重庆市燃放烟花爆竹管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
-/

namespace LocalLaw.«重庆市».«本级».«重庆市燃放烟花爆竹管理条例»

/- 原文
第八条　重大节庆活动确需在禁止燃放烟花爆竹区域内组织焰火燃放的，按照国家有关规定执行。
-/

/- 重大活动行政适用。重大节庆活动确需在禁放区组织焰火燃放时从国家有关规定。 -/
def specialFireworksEventCompliance (majorFestival necessityEstablished bannedArea followsNationalRules : Bool) : Bool :=
  !(majorFestival && necessityEstablished && bannedArea) || (followsNationalRules)
theorem specialFireworksEventComplianceRequired (followsNationalRules : Bool) :
    specialFireworksEventCompliance true true true followsNationalRules = true ↔ followsNationalRules = true := by
  simp [specialFireworksEventCompliance]
example : specialFireworksEventCompliance true true true true = true := by decide
example : specialFireworksEventCompliance true true true false = false := by decide

/- 原文
第十四条　零售经营点应当向合法的批发企业采购烟花爆竹产品，并遵守安全管理规定，在经营场所明显位置悬挂零售经营许可证，按照零售经营许可证规定的范围、时间和地点经营烟花爆竹。
-/

/- 零售合规。零售点须由合法批发商进货、遵守安全规定、显著悬挂许可证并依许可范围、时间、地点经营。 -/
def fireworksRetailCompliance (lawfulWholesaler followsSafetyRules conspicuousLicenseDisplay withinLicensedScope withinLicensedTime withinLicensedLocation : Bool) : Bool :=
  lawfulWholesaler && followsSafetyRules && conspicuousLicenseDisplay && withinLicensedScope && withinLicensedTime && withinLicensedLocation

theorem fireworksRetailComplianceIff (lawfulWholesaler followsSafetyRules conspicuousLicenseDisplay withinLicensedScope withinLicensedTime withinLicensedLocation : Bool) :
    fireworksRetailCompliance lawfulWholesaler followsSafetyRules conspicuousLicenseDisplay withinLicensedScope withinLicensedTime withinLicensedLocation = true ↔ lawfulWholesaler = true ∧ followsSafetyRules = true ∧ conspicuousLicenseDisplay = true ∧ withinLicensedScope = true ∧ withinLicensedTime = true ∧ withinLicensedLocation = true := by
  simp [fireworksRetailCompliance, Bool.and_eq_true, and_assoc]

example : fireworksRetailCompliance true true true true true true = true := by decide
example : fireworksRetailCompliance false true true true true true = false := by decide
example : fireworksRetailCompliance true false true true true true = false := by decide
example : fireworksRetailCompliance true true false true true true = false := by decide
example : fireworksRetailCompliance true true true false true true = false := by decide
example : fireworksRetailCompliance true true true true false true = false := by decide
example : fireworksRetailCompliance true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市燃放烟花爆竹管理条例»
