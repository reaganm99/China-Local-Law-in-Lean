import Std

/- 《吉林省少数民族教育条例》
吉林省人民代表大会常务委员会 · 索引公布日 1998-11-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
-/

namespace LocalLaw.«吉林省».«本级».«吉林省少数民族教育条例»

/- 原文
第十三条　少数民族学校的少数民族毕业生，报考上一级学校，可以用本民族语言文字答卷，也可以用汉语言文字答卷。报考用汉语授课的上一级学校，应当加试汉语文，汉语文成绩必须达到及格水平。
-/

/- 第十三条汉语授课学校加试条件。少数民族学校的少数民族毕业生报考汉语授课的上一级学校时必须加试汉语文且成绩及格 -/
inductive AnswerLanguage where
  | ownEthnicLanguage | chinese
  deriving DecidableEq

def satisfiesChineseExamRule (minoritySchool minorityGraduate nextLevel chineseInstruction : Bool)
    (_answer : AnswerLanguage) (tookChineseExam passedChineseExam : Bool) : Bool :=
  !(minoritySchool && minorityGraduate && nextLevel && chineseInstruction) ||
    (tookChineseExam && passedChineseExam)

theorem localLanguageAnswerStillRequiresPassingChinese (took passed : Bool)
    (h : satisfiesChineseExamRule true true true true .ownEthnicLanguage took passed = true) :
    took = true ∧ passed = true := by
  cases took <;> cases passed <;> simp_all [satisfiesChineseExamRule]

example : satisfiesChineseExamRule true true true true .ownEthnicLanguage true true = true := by decide
example : satisfiesChineseExamRule true true true true .chinese true false = false := by decide

/- 原文
第十八条　在边远、贫困地区的少数民族学校任教的汉族教师，任教５年以上（含５年）的，其子女升学时享受少数民族考生待遇。
-/

/- 第十八条教师子女升学待遇。边远、贫困地区少数民族学校的汉族教师任教满五年后，其子女升学时享受少数民族考生待遇 -/
def qualifiesForAdmissionTreatment (inRemotePoorArea minoritySchool hanTeacher childSeekingAdmission : Bool)
    (teachingYears : Nat) : Bool :=
  inRemotePoorArea && minoritySchool && hanTeacher && childSeekingAdmission &&
    decide (5 ≤ teachingYears)

theorem admissionTreatmentBeginsAtFiveYears (teachingYears : Nat) :
    qualifiesForAdmissionTreatment true true true true teachingYears = true ↔
      5 ≤ teachingYears := by
  simp [qualifiesForAdmissionTreatment]

example : qualifiesForAdmissionTreatment true true true true 5 = true := by decide
example : qualifiesForAdmissionTreatment true true true true 4 = false := by decide

end LocalLaw.«吉林省».«本级».«吉林省少数民族教育条例»
