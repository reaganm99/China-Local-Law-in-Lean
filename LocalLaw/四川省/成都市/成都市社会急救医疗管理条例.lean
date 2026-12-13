import Std

/- 《成都市社会急救医疗管理条例》
成都市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
-/

namespace LocalLaw.«四川省».«成都市».«成都市社会急救医疗管理条例»

/- 原文
第八条　鼓励医学科研机构、高等院校和医疗机构开展社会急救医疗技术及装备的研究工作，鼓励社会急救医疗机构开展社会急救医疗技术创新，提高社会急救医疗和急诊医学科学技术水平。
-/

/- 社会急救科研创新的鼓励主体。鼓励医学科研院校医疗机构开展有关研究及社会急救机构开展创新 -/
def emergencyMedicalResearchSupport (emergencyMedicalField researchInstitutionUniversityOrHospital researchActivity socialEmergencyInstitution innovationActivity : Bool) : Bool :=
  emergencyMedicalField && ((researchInstitutionUniversityOrHospital && researchActivity) || (socialEmergencyInstitution && innovationActivity))

theorem emergencyMedicalResearchSupportBoundary :
    emergencyMedicalResearchSupport true true true true true = true ∧ emergencyMedicalResearchSupport false true true true true = false := by decide

example : emergencyMedicalResearchSupport true true true true true = true := by decide
example : emergencyMedicalResearchSupport false true true true true = false := by decide

/- 原文
第十九条　社会急救医疗实行统一受理、统一协调、统一调度、统一指挥，按照就急、就近、满足专业需要以及兼顾患方意愿的原则开展救护。
-/

/- 社会急救的统一管理和救护原则。实行统一受理协调调度指挥，按就急就近及专业需要并兼顾患方意愿 -/
def emergencyDispatchGovernance (centralizedIntake coordinatedDispatch unifiedCommand urgencyAndProximityConsidered professionalNeedsAndPatientWishesConsidered : Bool) : Bool :=
  centralizedIntake && coordinatedDispatch && unifiedCommand && urgencyAndProximityConsidered && professionalNeedsAndPatientWishesConsidered

theorem emergencyDispatchGovernanceBoundary :
    emergencyDispatchGovernance true true true true true = true ∧ emergencyDispatchGovernance true true true true false = false := by decide

example : emergencyDispatchGovernance true true true true true = true := by decide
example : emergencyDispatchGovernance true true true true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市社会急救医疗管理条例»
