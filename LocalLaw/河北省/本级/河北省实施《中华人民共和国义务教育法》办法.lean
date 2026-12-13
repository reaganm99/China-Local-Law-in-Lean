import Std

/- 《河北省实施《中华人民共和国义务教育法》办法》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612819c7b45aad
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国义务教育法》办法»

/- 原文
第三十一条　校长应当依法取得任职资格培训合格证书，具有中级以上教师职务、五年以上教育教学工作经历和具备国家规定的其他任职条件，并由县级人民政府教育行政部门依法聘任、考核和管理。
-/

/- 校长任职资格条件。校长需取得任职资格培训合格证书、具备中级以上教师职务、至少五年教育教学经历，并符合国家规定的其他任职条件。 -/
def principalQualified (hasCertificate rankSufficient otherConditions : Bool)
    (teachingYears : Nat) : Bool :=
  hasCertificate && rankSufficient && decide (5 ≤ teachingYears) && otherConditions

theorem experience_below_minimum_excludes_qualification (years : Nat) (h : years < 5) :
    principalQualified true true true years = false := by
  simp [principalQualified, Nat.not_le_of_lt h]

example : principalQualified true true true 5 = true := by decide
example : principalQualified true true true 4 = false := by decide
example : principalQualified false true true 8 = false := by decide

/- 原文
第五十三条　县级以上人民政府对在学校寄宿的经济困难家庭的适龄儿童、少年，应当补助寄宿生活费。
-/

/- 经济困难家庭适龄学生的寄宿生活费补助。县级以上政府应向在学校寄宿且来自经济困难家庭的适龄儿童、少年补助寄宿生活费。 -/
def boardingAllowanceRequired (ofSchoolAge boardsAtSchool financialHardship : Bool) :
    Bool :=
  ofSchoolAge && boardsAtSchool && financialHardship

theorem financial_hardship_required_for_boarding_allowance (ofSchoolAge boardsAtSchool : Bool) :
    boardingAllowanceRequired ofSchoolAge boardsAtSchool false = false := by
  simp [boardingAllowanceRequired]

example : boardingAllowanceRequired true true true = true := by decide
example : boardingAllowanceRequired true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国义务教育法》办法»
