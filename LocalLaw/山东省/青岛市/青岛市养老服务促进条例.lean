import Std

/- 《青岛市养老服务促进条例》
青岛市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市养老服务促进条例»

/- 原文
第四十七条　养老机构设立的医疗机构，其执业医生、护士、康复医师等专业技术人员，在执业资格、注册考核、职称评定等方面，享受与社会医疗机构同类专业技术人员相同的待遇。
-/

/- 专业人员同等行政待遇。养老机构所设医疗机构的卫生专业技术人员，在资格、注册考核、职称评定等方面，按社会医疗机构同类岗位待遇。 -/
def qingdaoEldercareProfessionalEquality (eldercareRunMedicalInstitution professionalTechnicalStaff sameQualificationTreatment sameRegistrationAndAssessment sameProfessionalTitleTreatment : Bool) : Bool :=
  !(eldercareRunMedicalInstitution && professionalTechnicalStaff) || (sameQualificationTreatment && sameRegistrationAndAssessment && sameProfessionalTitleTreatment)
theorem qingdaoEldercareProfessionalEqualityRequired (sameQualificationTreatment sameRegistrationAndAssessment sameProfessionalTitleTreatment : Bool) :
    qingdaoEldercareProfessionalEquality true true sameQualificationTreatment sameRegistrationAndAssessment sameProfessionalTitleTreatment = true ↔ sameQualificationTreatment = true ∧ sameRegistrationAndAssessment = true ∧ sameProfessionalTitleTreatment = true := by
  simp [qingdaoEldercareProfessionalEquality, Bool.and_eq_true, and_assoc]
example : qingdaoEldercareProfessionalEquality true true true true true = true := by decide
example : qingdaoEldercareProfessionalEquality true true false true true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市养老服务促进条例»
