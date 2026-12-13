import Std

/- 《上海市实施《中华人民共和国义务教育法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-09-28
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
-/

namespace LocalLaw.«上海市».«上海市实施《中华人民共和国义务教育法》办法»

/- 原文
第十一条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当提出申请，由当地区教育行政部门或者乡镇人民政府批准。
-/

/- 儿童达到入学年龄时监护人的送学义务。已满六周岁时达到本款规定的年龄门槛。 -/
def enrollmentAgeReached (age : Nat) : Prop :=
  6 ≤ age

theorem enrollmentAgeFromSix (age : Nat) (h : 6 ≤ age) :
    enrollmentAgeReached age :=
  h

example : enrollmentAgeReached 6 := by unfold enrollmentAgeReached; decide
example : ¬ enrollmentAgeReached 5 := by unfold enrollmentAgeReached; decide

/- 原文
第十四条　父母或者其他法定监护人在本市工作或者居住期间，其同住的非本市户籍适龄儿童、少年需要在本市接受义务教育的，由其父母或者其他法定监护人持本人身份证明与就业证明或者本人身份证明与居住证明，以及适龄儿童、少年的身份证明等材料，到居住地所在区教育行政部门申请就读，区教育行政部门应当统筹解决。
-/

/- 非本市户籍适龄儿童、少年申请就读的身份、就业或居住证明。在本条适用情形下，列明的证明包括监护人和儿童少年的身份证明，以及监护人的就业证明或居住证明。 -/
def listedEnrollmentEvidence
    (guardianId childId employment residence : Bool) : Bool :=
  guardianId && childId && (employment || residence)

theorem residenceOrEmploymentEvidence (employment residence : Bool) :
    listedEnrollmentEvidence true true employment residence = (employment || residence) := by
  rfl

example : listedEnrollmentEvidence true true false true = true := by decide
example : listedEnrollmentEvidence true true true false = true := by decide
example : listedEnrollmentEvidence true false true true = false := by decide
example : listedEnrollmentEvidence true true false false = false := by decide

/- 原文
第二十五条　本市完善教师工资制度。市和区人民政府应当缩小区之间、学校之间教师工资差距，推进全市教师工资水平均衡化。教师的平均工资水平应当不低于当地公务员的平均工资水平。
-/

/- 教师与当地公务员平均工资水平比较。教师平均工资不得低于当地公务员平均工资，允许二者相等。 -/
def meetsTeacherSalaryFloor (teacherAverage localCivilServantAverage : Nat) : Prop :=
  localCivilServantAverage ≤ teacherAverage

theorem equalAverageSalaryMeetsFloor (average : Nat) :
    meetsTeacherSalaryFloor average average :=
  Nat.le_refl average

example : meetsTeacherSalaryFloor 100 100 := by unfold meetsTeacherSalaryFloor; decide
example : ¬ meetsTeacherSalaryFloor 99 100 := by unfold meetsTeacherSalaryFloor; decide

end LocalLaw.«上海市».«上海市实施《中华人民共和国义务教育法》办法»


/- 《上海市实施《中华人民共和国义务教育法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-09-28
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
-/

namespace LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国义务教育法》办法».Extra4

/- 原文
第四条　本市将义务教育事业纳入全市国民经济和社会发展规划。
-/

/- 全文。义务教育纳入本市国民经济和社会发展规划。 -/
def compulsoryEducationPlanning4 (cityPlan economicSocialDevelopment compulsoryEducationIncluded : Bool) : Bool := cityPlan && economicSocialDevelopment && compulsoryEducationIncluded
theorem compulsoryEducationPlanning4Positive : compulsoryEducationPlanning4 true true true = true := rfl
example : compulsoryEducationPlanning4 true true true = true := rfl
example : compulsoryEducationPlanning4 true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国义务教育法》办法».Extra4
