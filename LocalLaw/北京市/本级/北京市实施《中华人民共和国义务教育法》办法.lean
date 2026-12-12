import Std

/-
《北京市实施《中华人民共和国义务教育法》办法》 · 1986年7月8日通过，1993年11月26日修正，2008年11月21日修订
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
-/

namespace LocalLaw.«北京市».«实施义务教育法»

/- 原文（全文）
第八条
凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。

适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当依法办理相关手续。

区、县教育行政部门和乡、镇人民政府、街道办事处应当采取措施防止适龄儿童、少年辍学。
-/

def meetsEnrollmentAge (ageInCompletedYears : Nat) : Prop :=
  6 ≤ ageInCompletedYears

def requiresHealthRelatedProcedure (schoolAge healthRequiresDelayOrSuspension : Prop) : Prop :=
  schoolAge ∧ healthRequiresDelayOrSuspension

theorem sixYearsMeetsEnrollmentThreshold : meetsEnrollmentAge 6 := by
  simp [meetsEnrollmentAge]

example : meetsEnrollmentAge 7 := by simp [meetsEnrollmentAge]
example : ¬ meetsEnrollmentAge 5 := by simp [meetsEnrollmentAge]
example : requiresHealthRelatedProcedure True True := by simp [requiresHealthRelatedProcedure]
example : ¬ requiresHealthRelatedProcedure True False := by simp [requiresHealthRelatedProcedure]

/- 原文（全文）
第十条
适龄儿童、少年免试入学。学校不得采取或者变相采取考试、测试、面试等形式选拔学生，不得将各种竞赛成绩、奖励、证书作为入学的依据。

区、县人民政府应当保障适龄儿童、少年在户籍所在地就近入学。区、县教育行政部门应当根据适龄儿童、少年的数量和分布状况，合理确定本行政区域内每所公办学校的就近接收学生范围和人数，并向社会公布。学校应当按照教育行政部门的规定接收学生，并将接收学生结果向社会公布。

区、县教育行政部门应当对本行政区域内的军人子女接受义务教育予以保障。
-/

def respectsExamFreeAdmission (usesSelectionAssessment usesCompetitionEvidence : Prop) : Prop :=
  ¬ usesSelectionAssessment ∧ ¬ usesCompetitionEvidence

theorem selectionMethodsIndependentlyProhibited (usesSelectionAssessment : Prop) :
    respectsExamFreeAdmission usesSelectionAssessment False ↔ ¬ usesSelectionAssessment := by
  simp [respectsExamFreeAdmission]

example : respectsExamFreeAdmission False False := by simp [respectsExamFreeAdmission]
example : ¬ respectsExamFreeAdmission True False := by simp [respectsExamFreeAdmission]
example : ¬ respectsExamFreeAdmission False True := by simp [respectsExamFreeAdmission]

/- 原文（全文）
第十一条
具有本市户籍的适龄儿童、少年，由父母或者其他法定监护人持本人及儿童、少年的身份证明，到户籍所在区、县的教育行政部门确定的学校办理入学手续。

具有本市户籍的适龄儿童、少年，随父母或者其他法定监护人在非户籍所在区、县长期居住需要接受义务教育的，由父母或者其他法定监护人持本人及儿童、少年的身份证明、居住证明等材料，到居住地所在区、县的教育行政部门确定的学校联系就读；学校接收有困难的，可申请居住地所在区、县的教育行政部门协调解决。
-/

/-- 适用于本市户籍适龄儿童、少年在户籍所在区、县办理入学手续。 -/
def householdDistrictEnrollment (guardianAndChildIdentity designatedHouseholdSchool : Prop) :
    Prop :=
  guardianAndChildIdentity ∧ designatedHouseholdSchool

/-- 适用于本市户籍适龄儿童、少年随监护人在非户籍所在区、县长期居住并需在当地就学的情形。
residenceMaterials 包含居住证明和条文所指其他应交材料。 -/
def crossDistrictSchoolContact
    (longTermResidenceWithGuardian guardianAndChildIdentity residenceMaterials
      designatedResidenceSchool : Prop) : Prop :=
  longTermResidenceWithGuardian ∧ guardianAndChildIdentity ∧ residenceMaterials ∧
    designatedResidenceSchool

def canRequestCrossDistrictCoordination (contactRequirements schoolHasDifficulty : Prop) :
    Prop :=
  contactRequirements ∧ schoolHasDifficulty

theorem crossDistrictCoordinationRequiresDifficulty (schoolHasDifficulty : Prop) :
    canRequestCrossDistrictCoordination (crossDistrictSchoolContact True True True True)
      schoolHasDifficulty ↔ schoolHasDifficulty := by
  simp [canRequestCrossDistrictCoordination, crossDistrictSchoolContact]

example : householdDistrictEnrollment True True := by simp [householdDistrictEnrollment]
example : ¬ householdDistrictEnrollment False True := by simp [householdDistrictEnrollment]
example : crossDistrictSchoolContact True True True True := by simp [crossDistrictSchoolContact]
example : ¬ crossDistrictSchoolContact True True False True := by simp [crossDistrictSchoolContact]
example : ¬ canRequestCrossDistrictCoordination True False := by
  simp [canRequestCrossDistrictCoordination]

/- 原文（全文）
第十二条
非本市户籍的适龄儿童、少年，因父母或者其他法定监护人在本市工作或者居住需要在本市接受义务教育的，由父母或者其他法定监护人持本人及儿童、少年的身份证明、居住证明、工作证明等材料，经居住地所在街道办事处或者乡、镇人民政府审核确认后，到居住地所在区、县的教育行政部门确定的学校联系就读；学校接收有困难的，可申请居住地所在区、县的教育行政部门协调解决。
-/

/-- 适用于第十二条所述非本市户籍适龄儿童、少年的联系就读程序。
localReview 是居住地街道办事处或者乡、镇人民政府审核确认。 -/
def nonLocalSchoolContact
    (guardianWorksHere guardianLivesHere completeMaterials localReview
      designatedResidenceSchool : Prop) : Prop :=
  (guardianWorksHere ∨ guardianLivesHere) ∧ completeMaterials ∧ localReview ∧
    designatedResidenceSchool

def canRequestNonLocalCoordination (contactRequirements schoolHasDifficulty : Prop) : Prop :=
  contactRequirements ∧ schoolHasDifficulty

theorem reviewRequiredBeforeSchoolContact (guardianWorksHere guardianLivesHere localReview : Prop)
    (connection : guardianWorksHere ∨ guardianLivesHere) :
    nonLocalSchoolContact guardianWorksHere guardianLivesHere True localReview True ↔
      localReview := by
  simp [nonLocalSchoolContact, connection]

example : nonLocalSchoolContact True False True True True := by simp [nonLocalSchoolContact]
example : nonLocalSchoolContact False True True True True := by simp [nonLocalSchoolContact]
example : ¬ nonLocalSchoolContact True False True False True := by simp [nonLocalSchoolContact]
example : canRequestNonLocalCoordination True True := by simp [canRequestNonLocalCoordination]
example : ¬ canRequestNonLocalCoordination True False := by simp [canRequestNonLocalCoordination]

end LocalLaw.«北京市».«实施义务教育法»
