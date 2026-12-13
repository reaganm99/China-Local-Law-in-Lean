import Std

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
合肥市人民代表大会常务委员会 · 索引公布日 2018-06-08，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市控制义务教育阶段学生非正常辍学的规定»

/- 原文
第二条　本规定所指的义务教育阶段学生非正常辍学（以下简称学生非正常辍学），是指在本市行政区域内，已入学接受九年制义务教育的儿童、少年，未按照规定办理手续而中止学业。
-/

/- 非正常辍学的界定。本市已入学接受九年义务教育的儿童少年未依规定办理手续而中止学业 -/
def abnormalDropout (localArea childOrYouth enrolled interrupted processed : Bool) : Bool :=
  localArea && childOrYouth && enrolled && interrupted && !processed

theorem processedInterruptionExcluded (a b c d : Bool) :
    abnormalDropout a b c d true = false := by
  simp [abnormalDropout]

example : abnormalDropout true true true true false = true := rfl
example : abnormalDropout true true true true true = false := rfl

/- 原文
第三条　控制学生非正常辍学是各级人民政府及其有关部门，实施义务教育的学校，其他社会组织以及学生父母或者其他监护人的共同责任。
-/

/- 共同责任主体。各级政府及有关部门、学校、其他社会组织及监护方共同负责 -/
inductive ResponsibilityActor where
  | government | relevantDepartment | compulsorySchool | socialOrganization
  | parent | otherGuardian | student

def dropoutPreventionResponsibility : ResponsibilityActor → Bool
  | .government | .relevantDepartment | .compulsorySchool | .socialOrganization
  | .parent | .otherGuardian => true
  | .student => false

theorem studentOutsideListedResponsibility :
    dropoutPreventionResponsibility .student = false := rfl

example : dropoutPreventionResponsibility .otherGuardian = true := rfl
example : dropoutPreventionResponsibility .student = false := rfl

/- 原文
第十条　实施义务教育的学校及其工作人员对学生应当因材施教，对品行有缺陷、身体有残疾、学习有困难的学生应当给予关心、帮助，不得歧视，不得对学生实施体罚、变相体罚或者有其他侮辱人格的行为。
-/

/- 学校及工作人员的教育义务。因材施教，有品行、身体或学习困难的应获关心和帮助，禁止歧视、体罚、变相体罚或侮辱人格 -/
def educationDuties (tailored conductIssue disability learningDifficulty
    cared helped discrimination corporal disguised humiliation : Bool) : Bool :=
  tailored && (!(conductIssue || disability || learningDifficulty) || (cared && helped)) &&
    !discrimination && !corporal && !disguised && !humiliation

theorem corporalPunishmentViolates (a b c d e f g h i : Bool) :
    educationDuties a b c d e f g true h i = false := by
  simp [educationDuties]

example : educationDuties true false true false true true false false false false = true := rfl
example : educationDuties true false false true true false false false false false = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市控制义务教育阶段学生非正常辍学的规定»
