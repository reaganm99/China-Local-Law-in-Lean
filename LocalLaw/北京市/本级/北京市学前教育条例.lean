import Std

/-
《北京市学前教育条例》 · 2001年6月22日通过，2016年11月25日修正
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
-/

namespace LocalLaw.«北京市».«学前教育»

/- 原文（全文）
第十三条　举办学前教育机构必须符合下列条件：

（一）办学地点安全，环境适宜；

（二）有与学前教育要求相适应并符合国家规定的安全、卫生标准的房舍、设施和设备；

（三）具备相应的举办资金；

（四）具有符合国家规定的任职资格和健康条件的工作人员。
-/

def establishmentRequirements
    (safeAndSuitable compliantFacilities adequateFunds qualifiedAndHealthyStaff : Prop) : Prop :=
  safeAndSuitable ∧ compliantFacilities ∧ adequateFunds ∧ qualifiedAndHealthyStaff

theorem qualifiedStaffRequired
    (safeAndSuitable compliantFacilities adequateFunds qualifiedAndHealthyStaff : Prop)
    (site : safeAndSuitable) (facilities : compliantFacilities) (funds : adequateFunds) :
    establishmentRequirements safeAndSuitable compliantFacilities adequateFunds
      qualifiedAndHealthyStaff ↔ qualifiedAndHealthyStaff := by
  simp [establishmentRequirements, site, facilities, funds]

example : establishmentRequirements True True True True := by simp [establishmentRequirements]
example : ¬ establishmentRequirements True True True False := by simp [establishmentRequirements]

/- 原文（全文）
第十四条　举办学前教育机构应当到所在区教育行政部门办理登记注册。农村边远地区举办学前教育机构可以到所在乡、镇人民政府办理登记注册，由乡、镇人民政府向区教育行政部门备案。

学前教育机构变更登记事项或者停办，应当提前3个月到原登记注册机关办理变更或者撤销手续。
-/

inductive RegistrationRoute where
  | districtEducation
  | townshipGovernment

def registrationCompliant (route : RegistrationRoute) (remoteRural filedWithDistrict : Prop) :
    Prop :=
  match route with
  | .districtEducation => True
  | .townshipGovernment => remoteRural ∧ filedWithDistrict

def timelyRegistrationChange (withOriginalAuthority : Prop) (monthsInAdvance : Nat) : Prop :=
  withOriginalAuthority ∧ 3 ≤ monthsInAdvance

theorem townshipRegistrationRequiresFiling (remoteRural filedWithDistrict : Prop)
    (remote : remoteRural) :
    registrationCompliant .townshipGovernment remoteRural filedWithDistrict ↔ filedWithDistrict :=
  by simp [registrationCompliant, remote]

example : registrationCompliant .townshipGovernment True True := by simp [registrationCompliant]
example : ¬ registrationCompliant .townshipGovernment True False := by simp [registrationCompliant]
example : ¬ registrationCompliant .townshipGovernment False True := by simp [registrationCompliant]
example : registrationCompliant .districtEducation False False := by simp [registrationCompliant]
example : timelyRegistrationChange True 3 := by simp [timelyRegistrationChange]
example : ¬ timelyRegistrationChange True 2 := by simp [timelyRegistrationChange]
example : ¬ timelyRegistrationChange False 3 := by simp [timelyRegistrationChange]

/- 原文（全文）
第十六条　在学前教育机构中从事教育的人员，必须具有相关专业知识，并获得教育行政部门颁发的学前教育任职资格证书。
-/

def eligibleEducator (professionalKnowledge educationAuthorityCertificate : Prop) : Prop :=
  professionalKnowledge ∧ educationAuthorityCertificate

theorem educationCertificateRequired (professionalKnowledge educationAuthorityCertificate : Prop)
    (knowledge : professionalKnowledge) :
    eligibleEducator professionalKnowledge educationAuthorityCertificate ↔
      educationAuthorityCertificate := by
  simp [eligibleEducator, knowledge]

example : eligibleEducator True True := by simp [eligibleEducator]
example : ¬ eligibleEducator True False := by simp [eligibleEducator]

/- 原文（全文）
第十九条　城市新建、改建居住区，应当按照市人民政府的有关规定和建设标准，规划建设配套的学前教育设施。

为居住区配套建设的学前教育设施必须用于发展学前教育事业。配套的学前教育设施竣工验收后，应当在3个月内交付区教育行政部门管理，由区教育行政部门商社区管理机构举办或者向社会公开招标举办学前教育机构，任何组织和个人不得擅自将学前教育设施挪作他用。

利用居住区的配套设施举办的学前教育机构应当为社区居民服务。任何组织和个人不得向使用配套设施的学前教育机构收取国家和本市规定以外的费用。
-/

/-- 适用于验收至交付的实际间隔恰为整月的情形。elapsedMonths 是这一间隔的月数。 -/
def timelyFacilityHandover (toDistrictEducation : Prop) (elapsedMonths : Nat) : Prop :=
  toDistrictEducation ∧ elapsedMonths ≤ 3

theorem acceptedFacilityHandoverDeadline (elapsedMonths : Nat) :
    timelyFacilityHandover True elapsedMonths ↔ elapsedMonths ≤ 3 := by
  simp [timelyFacilityHandover]

example : timelyFacilityHandover True 3 := by simp [timelyFacilityHandover]
example : ¬ timelyFacilityHandover True 4 := by simp [timelyFacilityHandover]
example : ¬ timelyFacilityHandover False 2 := by simp [timelyFacilityHandover]

end LocalLaw.«北京市».«学前教育»
