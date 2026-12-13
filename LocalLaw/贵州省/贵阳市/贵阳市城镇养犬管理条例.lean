import Std

/- 《贵阳市城镇养犬管理条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市城镇养犬管理条例»

/- 原文
第六条　鼓励与养犬相关的行业协会、动物诊疗机构、动物保护组织、志愿者等参与养犬管理活动，协助有关部门、乡镇人民政府或者街道办事处做好养犬管理工作。
-/

/- 社会主体的养犬管理协助。列举主体受鼓励参与并协助相关部门、乡镇政府或街道办事处 -/
inductive ManagementSupporter where
  | tradeAssociation | veterinaryInstitution | animalProtectionOrganization | volunteer | similarParticipant
inductive SupportRecipient where
  | relevantDepartment | townshipGovernment | subdistrictOffice | unrelatedBody
def dogManagementSupportEncouraged
    (_supporter : ManagementSupporter) (recipient : SupportRecipient)
    (concernsDogManagement : Bool) : Bool :=
  match recipient with
  | .relevantDepartment | .townshipGovernment | .subdistrictOffice => concernsDogManagement
  | .unrelatedBody => false
theorem volunteersMayAssistSubdistrict :
    dogManagementSupportEncouraged .volunteer .subdistrictOffice true = true := rfl
example : dogManagementSupportEncouraged .tradeAssociation .relevantDepartment true = true := rfl
example : dogManagementSupportEncouraged .volunteer .subdistrictOffice false = false := rfl

/- 原文
第十七条　本市实行犬只狂犬病强制免疫、养犬登记管理制度。
-/

/- 强制免疫和登记管理制度。将狂犬病强制免疫与养犬登记作为两项并行的制度要求 -/
def satisfiesMunicipalDogManagement (rabiesImmunization dogRegistration : Bool) : Bool :=
  rabiesImmunization && dogRegistration
theorem registrationAloneInsufficient :
    satisfiesMunicipalDogManagement false true = false := rfl
example : satisfiesMunicipalDogManagement true true = true := rfl
example : satisfiesMunicipalDogManagement true false = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市城镇养犬管理条例»
