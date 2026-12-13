import Std

/- 《山西省实施《中华人民共和国国防动员法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2013-08-01，施行日 2013-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国国防动员法》办法»

/- 原文
第五条　国防动员所需经费由县级以上人民政府予以保障，按照事权划分的原则，列入财政预算。
-/

/- 经费财政预算管理。县级以上人民政府保障所需经费，并按事权划分原则列入财政预算。 -/
def budgetCompliant (includedInBudget followsResponsibilities : Bool) : Bool :=
  includedInBudget && followsResponsibilities

theorem budgetFollowsAssignmentOfResponsibilities
    (includedInBudget followsResponsibilities : Bool)
    (h : budgetCompliant includedInBudget followsResponsibilities = true) :
    includedInBudget = true ∧ followsResponsibilities = true := by
  simpa [budgetCompliant] using h

example : budgetCompliant true true = true := by decide
example : budgetCompliant true false = false := by decide

/- 原文
第四十四条　高等学校、普通高中和中等职业学校应当将国防动员教育作为国防教育的重要内容，采取课堂教学、军事训练等方式，普及国防动员知识，掌握必要技能。
-/

/- 学校教育内容的适用范围。高等学校、普通高中和中等职业学校应将该教育纳入国防教育的重要内容。 -/
inductive EducationInstitution where
  | higherEducation
  | generalSeniorSecondary
  | secondaryVocational
  | other

def mustIncludeSubject : EducationInstitution → Bool
  | .higherEducation | .generalSeniorSecondary | .secondaryVocational => true
  | .other => false

theorem listedSchoolsMustIncludeSubject (school : EducationInstitution) :
    mustIncludeSubject school = true ↔ school = .higherEducation ∨
      school = .generalSeniorSecondary ∨ school = .secondaryVocational := by
  cases school <;> simp [mustIncludeSubject]

example : mustIncludeSubject .secondaryVocational = true := by decide
example : mustIncludeSubject .other = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国国防动员法》办法»
