import Std

/- 《郑州市教育督导条例》
郑州市人民代表大会常务委员会 · 索引公布日 2001-10-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市教育督导条例»

/- 原文
第三条　教育督导的对象是本级人民政府的教育及其他有关行政部门、下级人民政府及其教育行政部门、本级管辖的中等以下各类教育机构。
-/

/- 教育督导对象。本级政府的教育及其他有关行政部门、下级政府及其教育行政部门和本级管辖的中等以下教育机构均为督导对象。 -/
inductive EducationSubject where
  | currentEducationDepartment | otherRelevantDepartment | lowerGovernment | lowerEducationDepartment
  | institution (underJurisdiction secondaryOrBelow : Bool)
  | other

def educationSubjectCovered : EducationSubject → Bool
  | .currentEducationDepartment | .otherRelevantDepartment | .lowerGovernment | .lowerEducationDepartment => true
  | .institution underJurisdiction secondaryOrBelow => underJurisdiction && secondaryOrBelow
  | .other => false

theorem educationInstitutionScope :
    educationSubjectCovered (.institution true false) = false ∧
    educationSubjectCovered (.institution false true) = false := by decide

example : educationSubjectCovered .lowerGovernment = true := by decide
example : educationSubjectCovered (.institution true true) = true := by decide
example : educationSubjectCovered .other = false := by decide

/- 原文
第十五条　教育督导分为综合督导、专项督导和随访督导。
-/

/- 教育督导法定分类。教育督导分为综合、专项和随访三类。 -/
inductive EducationSupervisionKind where
  | comprehensive | special | followUp | other

def educationSupervisionListed : EducationSupervisionKind → Bool
  | .comprehensive | .special | .followUp => true
  | .other => false

theorem listedEducationSupervision :
    educationSupervisionListed .comprehensive = true ∧
    educationSupervisionListed .special = true := by decide

example : educationSupervisionListed .followUp = true := by decide
example : educationSupervisionListed .other = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市教育督导条例»
