import Std

/- 《烟台市养老服务条例》
烟台市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市养老服务条例»

/- 原文
第三十九条　养老服务组织聘用的医护人员与医疗机构同类专业技术人员在职称评定、职业技能培训等方面享受同等待遇。
养老机构内设医疗机构和服务场所的医护人员纳入卫生健康部门管理。
-/

/- 仅表示医护人员在两类明确列举事项的待遇及内设场所人员的部门管理归属。。养老服务组织聘用的医护人员在职称评定和职业技能培训方面与医疗机构同类人员享受同等待遇，养老机构内设医疗机构和服务场所的医护人员纳入卫生健康部门管理。 -/
inductive TreatmentContext where
  | professionalTitle
  | skillsTraining
  | unclassified
def EqualTreatmentCovered (hiredCareStaff comparableProfessional : Bool)
    (context : TreatmentContext) : Bool :=
  hiredCareStaff && comparableProfessional &&
    (match context with
    | .professionalTitle | .skillsTraining => true
    | .unclassified => false)
inductive CareWorkplace where
  | internalMedicalInstitution
  | internalServiceSite
  | other
def HealthDepartmentManages (healthcareStaff : Bool) (workplace : CareWorkplace) : Bool :=
  healthcareStaff &&
    (match workplace with
    | .internalMedicalInstitution | .internalServiceSite => true
    | .other => false)
theorem equivalentTreatmentForSkillsTraining :
    EqualTreatmentCovered true true .skillsTraining = true := by decide
example : EqualTreatmentCovered true false .professionalTitle = false := by decide
example : HealthDepartmentManages true .internalServiceSite = true := by decide
example : HealthDepartmentManages false .internalMedicalInstitution = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市养老服务条例»
