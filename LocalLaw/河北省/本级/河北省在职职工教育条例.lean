import Std

/- 《河北省在职职工教育条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612804298045c5
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
-/

namespace LocalLaw.«河北省».«本级».«河北省在职职工教育条例»

/- 原文
第十三条　从事职工教育的教师和管理人员应当热爱职工教育事业，具备相应的任职条件。
职工教育的专职教师享受与普通学校教师或者本单位专业技术人员相同的待遇。
-/

/- 第二款专职教师待遇。职工教育专职教师的待遇应达到普通学校教师或者本单位专业技术人员的同等待遇 -/
def teacherParitySatisfied (fullTime matchesSchool matchesProfessional : Bool) : Bool :=
  !fullTime || matchesSchool || matchesProfessional

theorem professionalParityOfNoSchoolParity (matchesProfessional : Bool)
    (h : teacherParitySatisfied true false matchesProfessional = true) :
    matchesProfessional = true := by
  simpa [teacherParitySatisfied] using h

example : teacherParitySatisfied true false true = true := by decide
example : teacherParitySatisfied true false false = false := by decide

/- 原文
第十五条　违反本条例第七条第（二）、（三）、（五）、（六）项规定的，由县级以上人民政府教育行政部门会同有关部门责令改正；拒不改正的，按照管理权限对用人单位负责人和直接责任人员给予行政处分。
-/

/- 列举违规行为的处分条件。第七条第二、第三、第五或第六项违规且经责令后拒不改正的，进入按管理权限行政处分的情形 -/
def disciplineTriggered (violatedItem : Nat) (refusedCorrection : Bool) : Bool :=
  ([2, 3, 5, 6].contains violatedItem) && refusedCorrection

theorem noDisciplineWithoutRefusal (violatedItem : Nat) :
    disciplineTriggered violatedItem false = false := by
  simp [disciplineTriggered]

example : disciplineTriggered 6 true = true := by decide
example : disciplineTriggered 4 true = false := by decide

end LocalLaw.«河北省».«本级».«河北省在职职工教育条例»
