import Std

/- 《山西省实施《中华人民共和国义务教育法》办法》
山西省人民代表大会 · 索引公布日 2020-09-30，施行日 2020-09-30
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国义务教育法》办法»

/- 原文
第十六条　适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当持县级以上医疗机构证明提出申请，由县（市、区）人民政府教育行政部门批准。
-/

/- 延缓入学或者休学的申请与批准手续。本条适用的申请应由父母或其他法定监护人持县级以上医疗机构证明提出，并由县级政府教育行政部门批准。 -/
def completesDeferralProcedure
    (guardianApplied eligibleCertificate countyEducationApproved : Bool) : Bool :=
  guardianApplied && eligibleCertificate && countyEducationApproved

theorem approval_does_not_replace_certificate :
    completesDeferralProcedure true false true = false := by
  decide

example : completesDeferralProcedure true true true = true := by decide
example : completesDeferralProcedure true true false = false := by decide

/- 原文
第四十六条　学校和教师不得违反规定组织学生考试，不得公开学生考试成绩，不得按照考试成绩排列名次。
-/

/- 学校与教师的学生考试管理。学校和教师不得违规组织考试、公开学生考试成绩或按考试成绩排列名次。 -/
def compliesWithExamRule
    (organizedAgainstRules publishedStudentScores rankedByScore : Bool) : Bool :=
  !(organizedAgainstRules || publishedStudentScores || rankedByScore)

theorem ranking_violates_exam_rule
    (organizedAgainstRules publishedStudentScores : Bool) :
    compliesWithExamRule organizedAgainstRules publishedStudentScores true = false := by
  cases organizedAgainstRules <;> cases publishedStudentScores <;> decide

example : compliesWithExamRule false false false = true := by decide
example : compliesWithExamRule false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国义务教育法》办法»
