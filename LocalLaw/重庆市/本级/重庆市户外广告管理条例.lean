import Std

/- 《重庆市户外广告管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
-/

namespace LocalLaw.«重庆市».«本级».«重庆市户外广告管理条例»

/- 原文
第十六条　按照户外广告设置规划，可以在非市政设施上设置户外广告的，设置人应当与业主签订合同，并在签订合同前到有关行政主管部门查阅户外广告设置规划和技术规范，依法接受有关行政主管部门的监督检查。
-/

/- 非市政设施广告办理。规划允许设置时与业主签合同，签订前查阅规划和技术规范，并接受主管部门监督。 -/
def nonMunicipalAdvertisingCompliance (nonMunicipalFacility planPermitsAdvertising signsOwnerContract reviewsPlanBeforeContract reviewsTechnicalRulesBeforeContract acceptsOversight : Bool) : Bool :=
  !(nonMunicipalFacility && planPermitsAdvertising) || (signsOwnerContract && reviewsPlanBeforeContract && reviewsTechnicalRulesBeforeContract && acceptsOversight)
theorem nonMunicipalAdvertisingComplianceRequired (signsOwnerContract reviewsPlanBeforeContract reviewsTechnicalRulesBeforeContract acceptsOversight : Bool) :
    nonMunicipalAdvertisingCompliance true true signsOwnerContract reviewsPlanBeforeContract reviewsTechnicalRulesBeforeContract acceptsOversight = true ↔ signsOwnerContract = true ∧ reviewsPlanBeforeContract = true ∧ reviewsTechnicalRulesBeforeContract = true ∧ acceptsOversight = true := by
  simp [nonMunicipalAdvertisingCompliance, Bool.and_eq_true, and_assoc]
example : nonMunicipalAdvertisingCompliance true true true true true true = true := by decide
example : nonMunicipalAdvertisingCompliance true true false true true true = false := by decide

/- 原文
第二十二条　除公共交通工具外，企业、个体工商户利用自有车辆发布的广告内容仅限于其名称、字号、标志。
-/

/- 自有车辆广告内容。公共交通工具除外，企业和个体经营者在自有车辆上发布的内容仅限名称字号标志。 -/
inductive VehicleAdvertContent where
  | registeredName | businessName | mark | other
  deriving DecidableEq
def vehicleContentRestrictionComplies (companyOrTrader ownVehicle publicTransport : Bool)
    (content : VehicleAdvertContent) : Bool :=
  !(companyOrTrader && ownVehicle && !publicTransport) || (content != .other)
theorem companyVehicleAdvertisingIff (content : VehicleAdvertContent) :
    vehicleContentRestrictionComplies true true false content = true ↔ content ≠ .other := by
  cases content <;> decide
example : vehicleContentRestrictionComplies true true false .mark = true := by decide
example : vehicleContentRestrictionComplies true true false .other = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市户外广告管理条例»
