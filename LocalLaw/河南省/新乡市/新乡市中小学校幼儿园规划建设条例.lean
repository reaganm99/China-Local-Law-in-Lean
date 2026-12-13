import Std

/- 《新乡市中小学校幼儿园规划建设条例》
新乡市人民代表大会常务委员会 · 索引公布日 2017-08-14，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市中小学校幼儿园规划建设条例»

/- 原文
第三条　本条例所称中小学校、幼儿园，是指小学、初中、普通高中、中等职业学校和幼儿园。
-/

/- 条例所称学校与幼儿园。列举五类适用教育机构 -/
inductive EducationInstitution where
  | primary | juniorSecondary | ordinarySeniorSecondary | secondaryVocational | preschool | other

def educationInstitutionCovered : EducationInstitution → Bool
  | .other => false
  | _ => true

theorem vocationalSchoolIncluded : educationInstitutionCovered .secondaryVocational = true := rfl

example : educationInstitutionCovered .preschool = true := by decide
example : educationInstitutionCovered .other = false := by decide

/- 原文
第三十八条　新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区根据市人民政府的授权，依照本条例做好中小学校、幼儿园的规划和建设工作。
-/

/- 开发区和示范区的规划建设职责。列明的区域在市人民政府授权下负责中小学校、幼儿园规划建设 -/
def delegatedSchoolPlanningApplies (listedZone cityAuthorization : Bool) : Bool :=
  listedZone && cityAuthorization

theorem delegatedSchoolPlanning (cityAuthorization : Bool) : delegatedSchoolPlanningApplies true cityAuthorization = cityAuthorization := rfl

example : delegatedSchoolPlanningApplies true true = true := by decide
example : delegatedSchoolPlanningApplies false true = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市中小学校幼儿园规划建设条例»
