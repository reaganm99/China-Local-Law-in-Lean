import Std

/- 《河北省节约用水条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
-/

namespace LocalLaw.«河北省».«本级».«河北省节约用水条例»

/- 原文
第十九条　对纳入取水许可管理的用水单位和公共供水范围内达到国家规定取水量的用水单位（以下统称计划用水单位），实行计划用水管理。
纳入取水许可管理的用水单位，由所在设区的市、县（市、区）人民政府水行政主管部门下达用水计划。
公共供水范围内达到国家规定取水量的用水单位，由所在设区的市、县（市、区）人民政府水行政主管部门会同同级城市供水主管部门下达用水计划。
-/

/- 计划用水管理。分别判定取水许可管理及公共供水范围内达到国家规定取水量两类触发条件，并区分计划下达机关 -/
structure WaterUseUnit where
  underWithdrawalPermit : Bool
  withinPublicSupply : Bool
  meetsNationalWithdrawalThreshold : Bool

def waterAuthorityIssuesPlan (unit : WaterUseUnit) : Bool :=
  unit.underWithdrawalPermit

def authoritiesJointlyIssuePlan (unit : WaterUseUnit) : Bool :=
  unit.withinPublicSupply && unit.meetsNationalWithdrawalThreshold

def requiresWaterUsePlan (unit : WaterUseUnit) : Bool :=
  waterAuthorityIssuesPlan unit || authoritiesJointlyIssuePlan unit

theorem jointIssuanceForPublicSupplyAtThreshold (unit : WaterUseUnit)
    (publicSupply : unit.withinPublicSupply = true)
    (threshold : unit.meetsNationalWithdrawalThreshold = true) :
    authoritiesJointlyIssuePlan unit = true ∧ requiresWaterUsePlan unit = true := by
  simp [authoritiesJointlyIssuePlan, requiresWaterUsePlan, publicSupply, threshold]

example : authoritiesJointlyIssuePlan ⟨false, true, true⟩ = true := by decide
example : requiresWaterUsePlan ⟨false, true, false⟩ = false := by decide
example : requiresWaterUsePlan ⟨true, false, false⟩ = true := by decide

/- 原文
第六十四条　用水产品的生产者可以自愿委托依法设立的认证机构进行节水产品认证，取得节水产品认证证书，使用节水产品认证标志。
通过节水产品认证的产品和设备，优先列入政府采购名录。
-/

/- 自愿认证与政府采购。生产者可自愿委托依法设立的认证机构，产品或设备通过节水产品认证后适用政府采购名录优先规则 -/
structure WaterEfficiencyCertification where
  producerVoluntarilyCommissions : Bool
  agencyLawfullyEstablished : Bool
  productOrEquipmentPassed : Bool

def voluntarilyCommissionedLawfulCertification (cert : WaterEfficiencyCertification) : Bool :=
  cert.producerVoluntarilyCommissions && cert.agencyLawfullyEstablished

def receivesProcurementListingPriority (cert : WaterEfficiencyCertification) : Bool :=
  cert.productOrEquipmentPassed

theorem lawfulCommissionAloneDoesNotTriggerProcurementPriority
    (cert : WaterEfficiencyCertification)
    (voluntary : cert.producerVoluntarilyCommissions = true)
    (lawful : cert.agencyLawfullyEstablished = true)
    (pendingOrFailed : cert.productOrEquipmentPassed = false) :
    voluntarilyCommissionedLawfulCertification cert = true ∧
      receivesProcurementListingPriority cert = false := by
  simp [voluntarilyCommissionedLawfulCertification, receivesProcurementListingPriority,
    voluntary, lawful, pendingOrFailed]

example : receivesProcurementListingPriority ⟨true, true, true⟩ = true := by decide
example : receivesProcurementListingPriority ⟨true, true, false⟩ = false := by decide

end LocalLaw.«河北省».«本级».«河北省节约用水条例»
