import Std

/- 《文山壮族苗族自治州城市养犬管理条例》
文山壮族苗族自治州人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州城市养犬管理条例»

/- 原文
第十一条　养犬人的姓名或者名称、联系方式、犬只饲养地等信息变更的，养犬人应当自信息变更之日起15日内向所在地的养犬登记部门或者养犬电子信息管理系统申请办理变更登记手续。
-/

/- 第十一条。姓名或名称、联系方式、犬只饲养地等登记信息变更，自变更之日起十五日内通过条文指定渠道申请变更登记。 -/
def dogRegistrationUpdateSatisfied
    (informationChanged localRegistrationOffice electronicSystem : Bool) (elapsedDays : Nat) : Prop :=
  informationChanged = true →
    elapsedDays ≤ 15 ∧ (localRegistrationOffice = true ∨ electronicSystem = true)

theorem changed_information_requires_timely_application
    (localRegistrationOffice electronicSystem : Bool) (elapsedDays : Nat)
    (h : dogRegistrationUpdateSatisfied true localRegistrationOffice electronicSystem elapsedDays) :
    elapsedDays ≤ 15 ∧ (localRegistrationOffice = true ∨ electronicSystem = true) :=
  h rfl

example : dogRegistrationUpdateSatisfied true false true 15 := by
  unfold dogRegistrationUpdateSatisfied
  decide
example : ¬ dogRegistrationUpdateSatisfied true true false 16 := by
  unfold dogRegistrationUpdateSatisfied
  decide
example : ¬ dogRegistrationUpdateSatisfied true false false 15 := by
  unfold dogRegistrationUpdateSatisfied
  decide

/- 原文
第十二条　有下列情形之一的，养犬人应当在15日内向原登记机关申请办理变更或者注销登记，登记部门发现超过时限未办理变更或者注销登记的，注销其养犬登记证：
（一）转让、迁出犬只的；
（二）将犬只送交犬只收容留检场所不再饲养的；
（三）犬只死亡、失踪或者被依法没收的；
（四）法律、法规规定的其他情形。
-/

/- 第十二条。发生列明情形后十五日内向原登记机关申请变更或者注销登记。登记部门发现逾期未办理的，注销登记证。 -/
def dogRegistrationDispositionApplicationSatisfied
    (specifiedEvent originalAuthority changeRequested cancellationRequested : Bool) (elapsedDays : Nat) : Prop :=
  specifiedEvent = true →
    elapsedDays ≤ 15 ∧ originalAuthority = true ∧
      (changeRequested = true ∨ cancellationRequested = true)

def dogRegistrationCertificateCancellationRequired
    (specifiedEvent departmentDiscovered dispositionCompleted : Bool) (elapsedDays : Nat) : Prop :=
  specifiedEvent = true ∧ departmentDiscovered = true ∧ 15 < elapsedDays ∧
    dispositionCompleted = false

theorem registration_certificate_cancellation_after_overdue_discovery (elapsedDays : Nat) :
    dogRegistrationCertificateCancellationRequired true true false elapsedDays ↔
      15 < elapsedDays := by
  simp [dogRegistrationCertificateCancellationRequired]

example : dogRegistrationDispositionApplicationSatisfied true true false true 15 := by
  unfold dogRegistrationDispositionApplicationSatisfied
  decide
example : dogRegistrationCertificateCancellationRequired true true false 16 := by
  unfold dogRegistrationCertificateCancellationRequired
  decide
example : ¬ dogRegistrationCertificateCancellationRequired true false false 16 := by
  unfold dogRegistrationCertificateCancellationRequired
  decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州城市养犬管理条例»


/- 《文山壮族苗族自治州城市养犬管理条例》
文山壮族苗族自治州人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州城市养犬管理条例».Extra18

/- 原文
第十八条　农业农村部门对犬只狂犬病免疫证明统一管理，由养犬人按照下列规定携犬到动物诊疗机构或者县（市）人民政府指定的地点定期接种狂犬病疫苗，并取得狂犬病免疫证明：
（一）在取得犬只之日起15日内；
（二）幼犬自出生满3个月之日起15日内；
（三）已接种的犬只在免疫有效期满前。
-/

/- 免疫证明统一管理与申领环节。农业农村部门统一管理，养犬人从动物诊疗机构或县市政府指定地点取得证明 -/
def dogCertificateAdministration (dogKeeper veterinaryProvider countyDesignatedSite proofIssuedUnderAgricultureAdministration : Bool) : Bool :=
  dogKeeper && (veterinaryProvider || countyDesignatedSite) && proofIssuedUnderAgricultureAdministration

theorem dogCertificateAdministrationBoundary :
    dogCertificateAdministration true true true true = true ∧ dogCertificateAdministration true true true false = false := by decide

example : dogCertificateAdministration true true true true = true := by decide
example : dogCertificateAdministration true true true false = false := by decide

/- 原文
第十九条　农业农村部门指导动物诊疗机构或者县（市）人民政府指定的狂犬病疫苗接种机构建立犬只免疫档案。
-/

/- 农业农村部门指导建档。农业农村部门指导诊疗机构或县市指定接种机构建立犬只免疫档案 -/
def canineDocumentationGuidance (agriculturalAuthority veterinaryProvider countyDesignatedProvider guidesRecordCreation : Bool) : Bool :=
  agriculturalAuthority && (veterinaryProvider || countyDesignatedProvider) && guidesRecordCreation

theorem canineDocumentationGuidanceBoundary :
    canineDocumentationGuidance true true true true = true ∧ canineDocumentationGuidance true true true false = false := by decide

example : canineDocumentationGuidance true true true true = true := by decide
example : canineDocumentationGuidance true true true false = false := by decide

/- 原文
第二十四条　犬只收容留检场所应当做好免疫、消毒、检测等动物防疫工作，并采取有效措施防止犬只繁殖。
-/

/- 收容留检场所防疫管理。犬只收容留检场所承担动物防疫义务并采取防止繁殖的措施 -/
def dogShelterCompliance (dogShelter animalPreventionDutyFulfilled preventsBreeding : Bool) : Bool :=
  dogShelter && animalPreventionDutyFulfilled && preventsBreeding

theorem dogShelterComplianceBoundary :
    dogShelterCompliance true true true = true ∧ dogShelterCompliance true true false = false := by decide

example : dogShelterCompliance true true true = true := by decide
example : dogShelterCompliance true true false = false := by decide

/- 原文
第二十六条　被收容的无主犬只，经留观临床检查健康，接种狂犬病疫苗后适合被领养的，可以由符合登记条件的养犬人领养。
-/

/- 收容无主犬领养的行政资格。收容无主犬经留观确认健康并符合免疫和其他领养要求时，由符合登记条件者领养 -/
def shelteredDogAdoption (shelteredUnownedDog observationConfirmsHealth immunizationRequirementMet adoptionSuitability adopterMeetsRegistration : Bool) : Bool :=
  shelteredUnownedDog && observationConfirmsHealth && immunizationRequirementMet && adoptionSuitability && adopterMeetsRegistration

theorem shelteredDogAdoptionBoundary :
    shelteredDogAdoption true true true true true = true ∧ shelteredDogAdoption true true true true false = false := by decide

example : shelteredDogAdoption true true true true true = true := by decide
example : shelteredDogAdoption true true true true false = false := by decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州城市养犬管理条例».Extra18
