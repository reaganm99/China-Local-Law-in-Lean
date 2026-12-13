import Std

/- 《成都市养老服务促进条例》
成都市人民代表大会常务委员会 · 索引公布日 2022-10-09，施行日 2022-10-09
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
-/

namespace LocalLaw.«四川省».«成都市».«成都市养老服务促进条例»

/- 原文
第三十七条　在养老机构依法设立的医疗机构从业的医师、护士、医技人员等卫生专业技术人员，在职业资格、注册考核、职称评定以及职业技能鉴定等方面，享受与在其他医疗机构执业的同类专业技术人员同等的待遇。
-/

/- 养老机构医疗人员的同等待遇。养老机构依法设立医疗机构内的专业人员在资格注册考核职称鉴定等享有同等待遇 -/
def elderCareMedicalStaffEqualTreatment (healthProfessional legallyEstablishedMedicalUnitInElderCare qualification registrationAssessment professionalTitle skillCertification : Bool) : Bool :=
  healthProfessional && legallyEstablishedMedicalUnitInElderCare && (qualification || registrationAssessment || professionalTitle || skillCertification)

theorem elderCareMedicalStaffEqualTreatmentBoundary :
    elderCareMedicalStaffEqualTreatment true true true true true true = true ∧ elderCareMedicalStaffEqualTreatment true false true true true true = false := by decide

example : elderCareMedicalStaffEqualTreatment true true true true true true = true := by decide
example : elderCareMedicalStaffEqualTreatment true false true true true true = false := by decide

end LocalLaw.«四川省».«成都市».«成都市养老服务促进条例»
