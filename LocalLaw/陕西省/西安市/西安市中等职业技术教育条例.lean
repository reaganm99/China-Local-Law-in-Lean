import Std

/- 《西安市中等职业技术教育条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-10-30，施行日 2024-10-30
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
-/

namespace LocalLaw.«陕西省».«西安市».«西安市中等职业技术教育条例»

/- 原文
第二条　本市行政区域内的中等职业教育机构、用人单位和有关机关、团体、单位及个人，均应遵守本条例。
-/

/- 地域和主体适用范围。本市行政区域内中职机构、用人单位及有关机关、团体、单位和个人适用 -/
def article2Rule (inCity coveredSubject : Bool) : Bool := inCity && coveredSubject

theorem article2Criterion (covered : Bool) : article2Rule false covered = false := rfl

example : article2Rule true true = true := by decide
example : article2Rule false true = false := by decide

/- 原文
第三条　本条例所称中等职业教育是指：
（一）在初级中等普通教育基础上实施的高中阶段的职业教育，包括：中等专业学校、技工学校、职业中等专业学校和职业高级中学教育；
（二）职业培训机构的中级职业培训。
-/

/- 中等职业教育的构成。初中基础上的高中阶段职业教育或职业培训机构的中级职业培训 -/
def article3Rule (juniorFoundation seniorVocational vocationalTrainingInstitution intermediateTraining : Bool) : Bool :=
  (juniorFoundation && seniorVocational) || (vocationalTrainingInstitution && intermediateTraining)

theorem article3Criterion (training : Bool) : article3Rule true true training false = true := rfl

example : article3Rule false false true true = true := by decide
example : article3Rule true false true false = false := by decide

/- 原文
第十四条　职业中等专业学校招收初中毕业生，学制三年；招收高中毕业生，学制二年。
职业高级中学、技工学校招收初中毕业生，学制二至三年；招收高中毕业生，学制一至二年。
职业培训机构的学制由办学单位自定。
-/

/- 两类学校的学制。职业中专招收初中毕业生为三年，高中毕业生为两年。职高和技校招收初中毕业生为两至三年，高中毕业生为一至两年 -/
def article14Rule (specializedSchool juniorGraduate : Bool) (years : Nat) : Bool :=
  let minimum := if specializedSchool then (if juniorGraduate then 3 else 2) else (if juniorGraduate then 2 else 1)
  let maximum := if juniorGraduate then 3 else 2
  decide (minimum ≤ years ∧ years ≤ maximum)

theorem article14Criterion : article14Rule true true 3 = true := rfl

example : article14Rule false false 1 = true := by decide
example : article14Rule true false 1 = false := by decide

/- 原文
第十五条　中等职业教育机构，实行校长负责制，依法享有专业设置、教师聘任、经费使用等办学自主权。
-/

/- 中职机构的办学制度。校长负责制与依法享有的专业设置、教师聘任和经费使用自主权 -/
def article15Rule (principalResponsibility programAutonomy hiringAutonomy budgetAutonomy : Bool) : Bool :=
  principalResponsibility && programAutonomy && hiringAutonomy && budgetAutonomy

theorem article15Criterion (program hiring budget : Bool) : article15Rule false program hiring budget = false := rfl

example : article15Rule true true true true = true := by decide
example : article15Rule true true false true = false := by decide

/- 原文
第二十六条　中等职业教育机构要按照国家教学大纲和课程计划组织教学。教学要面向社会实际需要，加强基础教学，突出实践性教学环节，强化职业技能训练，增强教学内容的实用性和适应性。
-/

/- 组织教学的国家文件依据。应按照国家教学大纲及课程计划组织教学 -/
def article26Rule (followsSyllabus followsCoursePlan : Bool) : Bool := followsSyllabus && followsCoursePlan

theorem article26Criterion (syllabus : Bool) : article26Rule syllabus false = false := by cases syllabus <;> decide

example : article26Rule true true = true := by decide
example : article26Rule false true = false := by decide

/- 原文
第三十三条　中等职业教育机构的学生修业期满，经考试合格的，发给毕（结）业证书。
中等职业教育机构的学生（员），经职业资格鉴定机构考试、考核，合格者发给相应的职业资格证书。
毕（结）业证书和职业资格证书是中等职业教育机构毕（结）业生就业资格的凭证。
-/

/- 两类证书的颁发条件。毕结业证要求修业期满并考试合格，职业资格证要求职业资格鉴定机构考试考核合格 -/
def article33Rule (qualificationCertificate completedStudies passedSchoolExam passedQualificationAssessment : Bool) : Bool :=
  if qualificationCertificate then passedQualificationAssessment else completedStudies && passedSchoolExam

theorem article33Criterion (completed passed assessment : Bool) : article33Rule true completed passed assessment = assessment := rfl

example : article33Rule false true true false = true := by decide
example : article33Rule true true true false = false := by decide

/- 原文
第三十四条　中等职业教育机构毕（结）业生的就业，面向社会，实行双向选择、自主择业。
-/

/- 毕业生就业方式。毕业结业生就业面向社会，并采用双向选择和自主择业 -/
def article34Rule (openMarket mutualSelection independentChoice : Bool) : Bool :=
  openMarket && mutualSelection && independentChoice

theorem article34Criterion (openMarket selection : Bool) : article34Rule openMarket selection false = false := by cases openMarket <;> cases selection <;> decide

example : article34Rule true true true = true := by decide
example : article34Rule true false true = false := by decide

/- 原文
第三十九条　违反本条例规定，对未经考试考核或者考试考核不合格的学生颁发学历证书、培训证书和职业资格证书的，由教育行政部门或者人力资源和社会保障行政部门或者其他有关行政主管部门宣布证书无效，并责令收回证书；有违法所得的，没收违法所得。
-/

/- 违规发证的撤销及没收。违规向未经考核或考核未通过者发证，应宣布无效、责令收回，有违法所得时没收 -/
def article39Rule (issued coveredCertificate assessed passed unlawfulProceeds confiscation : Bool) : Bool :=
  issued && coveredCertificate && !(assessed && passed) && (!confiscation || unlawfulProceeds)

theorem article39Criterion (proceeds confiscation : Bool) : article39Rule true true true true proceeds confiscation = false := rfl

example : article39Rule true true false false false false = true := by decide
example : article39Rule true true true false false true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市中等职业技术教育条例»
