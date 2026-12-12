import Std

/- 《南京市政府投资建设项目审计监督条例》
南京市人民代表大会常务委员会 · 索引公布日 2014-12-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
-/

namespace LocalLaw.«江苏省».«南京市».«南京市政府投资建设项目审计监督条例»

/- 原文
第九条　投资来源为市本级政府资金或者市本级政府资金占主导地位的政府投资建设项目，由市审计机关管辖；投资来源为区级政府资金或者区级政府资金占主导地位的政府投资建设项目，由区审计机关管辖。
审计管辖范围不明确或者存在争议的，由市审计机关确定。
市审计机关可以将其审计管辖范围内的审计事项，授权区审计机关进行审计，也可以对区审计机关审计管辖范围内的重大审计事项进行直接审计。
-/

/- 全条。按市级或区级政府资金的来源和主导地位确定管辖，另核验市级授权和重大事项直接审计。 -/
inductive AuditJurisdiction where
  | city | district | cityDetermines
  deriving DecidableEq

def auditJurisdiction (cityFundedOrDominant districtFundedOrDominant disputed : Bool) :
    AuditJurisdiction :=
  if disputed || cityFundedOrDominant == districtFundedOrDominant then .cityDetermines
  else if cityFundedOrDominant then .city else .district

def mayDelegateToDistrict (jurisdiction : AuditJurisdiction) : Bool :=
  decide (jurisdiction = .city)

def mayDirectlyAuditDistrictMatter (jurisdiction : AuditJurisdiction) (major : Bool) : Bool :=
  decide (jurisdiction = .district) && major

theorem dispute_resolution_and_audit_powers (citySource districtSource major : Bool) :
    auditJurisdiction citySource districtSource true = .cityDetermines ∧
    mayDelegateToDistrict .city = true ∧
    mayDirectlyAuditDistrictMatter .district major = major := by
  simp [auditJurisdiction, mayDelegateToDistrict, mayDirectlyAuditDistrictMatter]

example : auditJurisdiction false true false = .district := by decide
example : mayDirectlyAuditDistrictMatter .district false = false := by decide

/- 原文
第二十七条　本市国有及国有资本占控股地位或者主导地位的企业投资的建设项目，使用本条例第二条第二款所列资金占项目总投资比例在百分之五十以下且未拥有实际控制权的建设项目，以及由政府回购或者收回所有权等项目的审计监督，参照本条例执行。
-/

/- 全条。参照适用的项目包括本市国有企业或国有资本控股、主导企业投资的建设项目，使用所列资金比例在百分之五十以下且无实际控制权的建设项目，以及政府回购或收回所有权等项目。 -/
def appliesByReference (localStateEnterpriseProject : Bool)
    (listedFunds totalInvestment : Nat) (actualControl governmentRecoveryCase : Bool) : Bool :=
  localStateEnterpriseProject ||
    (decide (0 < listedFunds) && decide (listedFunds * 2 ≤ totalInvestment) &&
      !actualControl) ||
    governmentRecoveryCase

theorem qualifying_funds_require_no_actual_control (listedFunds totalInvestment : Nat)
    (actualControl : Bool) :
    appliesByReference false listedFunds totalInvestment actualControl false = true ↔
      (0 < listedFunds ∧ listedFunds * 2 ≤ totalInvestment) ∧ actualControl = false := by
  cases actualControl <;> simp [appliesByReference]

example : appliesByReference false 50 100 false false = true := by decide
example : appliesByReference false 25 100 true false = false := by decide
example : appliesByReference false 51 100 false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市政府投资建设项目审计监督条例»
