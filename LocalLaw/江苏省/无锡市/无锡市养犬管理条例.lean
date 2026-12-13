import Std

/- 《无锡市养犬管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2010-12-11，施行日 2008-03-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市养犬管理条例»

/- 原文
第九条　市、不设区的市、区人民政府和新区管理委员会根据需要，可以在重大节假日和重大活动期间，划定禁止遛犬的区域和时间段，并向社会公告。
居民委员会、村民委员会、住宅小区业主委员会，可以在本居住区设定禁止遛犬的区域和时间段，并予以公示。
-/

/- 禁止遛犬区域和时段的公告与公示。有权人民政府或新区管理委员会根据需要在重大节假日或重大活动期间作出划定时应向社会公告，居住区有权组织在本居住区作出设定时应公示 -/
def requiresPublicAnnouncement
    (authorizedPublicAuthority needed majorHoliday majorEvent designated : Bool) : Bool :=
  authorizedPublicAuthority && needed && (majorHoliday || majorEvent) && designated

def requiresResidentialPosting
    (authorizedResidentialCommittee withinOwnResidentialArea designated : Bool) : Bool :=
  authorizedResidentialCommittee && withinOwnResidentialArea && designated

theorem dogWalkingRestrictionsDisclosureConditions
    (authority needed holiday event publicDesignation committee ownArea residentialDesignation : Bool) :
    (requiresPublicAnnouncement authority needed holiday event publicDesignation = true ↔
      authority = true ∧ needed = true ∧ (holiday = true ∨ event = true) ∧
        publicDesignation = true) ∧
    (requiresResidentialPosting committee ownArea residentialDesignation = true ↔
      committee = true ∧ ownArea = true ∧ residentialDesignation = true) := by
  simp [requiresPublicAnnouncement, requiresResidentialPosting, and_assoc]

example : requiresPublicAnnouncement true true false true true = true ∧
    requiresResidentialPosting true true true = true := by decide
example : requiresPublicAnnouncement true true true false false = false ∧
    requiresResidentialPosting true false true = false := by decide

/- 原文
第十八条　养犬人应当缴纳管理服务费。具体标准由市人民政府制定，报省物价、财政部门批准。
养犬管理服务费由公安部门征收，集中上缴国库，纳入财政预算管理。
犬只免疫费按照省物价、财政部门批准的标准执行。
-/

/- 管理服务费标准与征收入库。市人民政府制定具体标准并报省物价及财政部门批准，公安部门征收费用并集中上缴国库，纳入财政预算管理 -/
def managementFeeStandardStepsComplete
    (setByCityGovernment approvedByProvincialPriceDepartment
      approvedByProvincialFinanceDepartment : Bool) : Bool :=
  setByCityGovernment && approvedByProvincialPriceDepartment &&
    approvedByProvincialFinanceDepartment

def managementFeeRevenueStepsComplete
    (collectedByPolice paidCentrallyIntoTreasury includedInFiscalBudget : Bool) : Bool :=
  collectedByPolice && paidCentrallyIntoTreasury && includedInFiscalBudget

theorem dogManagementFeeAdministrationConditions
    (city price finance police treasury budget : Bool) :
    (managementFeeStandardStepsComplete city price finance = true ↔
      city = true ∧ price = true ∧ finance = true) ∧
    (managementFeeRevenueStepsComplete police treasury budget = true ↔
      police = true ∧ treasury = true ∧ budget = true) := by
  simp [managementFeeStandardStepsComplete, managementFeeRevenueStepsComplete, and_assoc]

example : managementFeeStandardStepsComplete true true true = true ∧
    managementFeeRevenueStepsComplete true true true = true := by decide
example : managementFeeStandardStepsComplete true true false = false ∧
    managementFeeRevenueStepsComplete true false true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市养犬管理条例»


/- 《无锡市养犬管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2010-12-11，施行日 2008-03-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市养犬管理条例».Extra33

/- 原文
第三十三条　卫生行政管理部门负责人用狂犬病疫苗的供应；做好人用狂犬病疫苗注射和狂犬病患者诊治以及人患狂犬病疫情预防监控的管理工作。
-/

/- 卫生部门行政职责。主管部门负责疫苗供应、接种与诊治管理，管理人患狂犬病疫情预防监控。 -/
def rabiesHealthAuthorityResponsibilities (vaccineSupply managesVaccination managesDiagnosisAndCare managesPreventionAndMonitoring : Bool) : Bool :=
  vaccineSupply && managesVaccination && managesDiagnosisAndCare && managesPreventionAndMonitoring

theorem rabiesHealthAuthorityResponsibilitiesIff (vaccineSupply managesVaccination managesDiagnosisAndCare managesPreventionAndMonitoring : Bool) :
    rabiesHealthAuthorityResponsibilities vaccineSupply managesVaccination managesDiagnosisAndCare managesPreventionAndMonitoring = true ↔ vaccineSupply = true ∧ managesVaccination = true ∧ managesDiagnosisAndCare = true ∧ managesPreventionAndMonitoring = true := by
  simp [rabiesHealthAuthorityResponsibilities, Bool.and_eq_true, and_assoc]

example : rabiesHealthAuthorityResponsibilities true true true true = true := by decide
example : rabiesHealthAuthorityResponsibilities false true true true = false := by decide
example : rabiesHealthAuthorityResponsibilities true false true true = false := by decide
example : rabiesHealthAuthorityResponsibilities true true false true = false := by decide
example : rabiesHealthAuthorityResponsibilities true true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市养犬管理条例».Extra33
