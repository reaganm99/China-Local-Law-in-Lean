import Std

/- 《徐州市学前教育管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2006-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市学前教育管理条例»

/- 原文
第四条　学前教育机构以政府举办为示范，社会力量举办为主体，多种形式，面向全体学龄前儿童。
鼓励和支持国家机构以外的社会组织或者个人，利用非国家财政性经费举办民办学前教育机构。允许境外具有法人资格的教育机构与境内具有法人资格的教育机构合作举办学前教育机构。
-/

/- 第二款境内外机构合作举办。境外和境内的合作方均须为具有法人资格的教育机构 -/
def jointKindergartenEligible (foreignEducationInstitution domesticEducationInstitution
    foreignLegalPerson domesticLegalPerson : Bool) : Bool :=
  foreignEducationInstitution && domesticEducationInstitution &&
    foreignLegalPerson && domesticLegalPerson

theorem jointKindergartenRequiresBothLegalPersons (foreignSchool domesticSchool foreignPerson domesticPerson : Bool)
    (h : jointKindergartenEligible foreignSchool domesticSchool foreignPerson domesticPerson = true) :
    foreignPerson = true ∧ domesticPerson = true := by
  cases foreignSchool <;> cases domesticSchool <;> cases foreignPerson <;> cases domesticPerson <;>
    simp_all [jointKindergartenEligible]

example : jointKindergartenEligible true true true true = true := by decide
example : jointKindergartenEligible true true true false = false := by decide

/- 原文
第二十一条　公办学前教育机构收费标准由教育行政部门提出，经同级物价、财政部门审核并报人民政府批准。民办学前教育机构按照不以营利为目的原则，根据办学成本确定收费标准，报所在地物价、教育行政部门备案并公示。
-/

/- 民办学前教育机构收费标准。依非营利原则按办学成本定价，报所在地物价和教育行政部门备案并公示 -/
def privateFeeCompliant (nonprofit costBased priceAuthorityFiled educationAuthorityFiled published : Bool) : Bool :=
  nonprofit && costBased && priceAuthorityFiled && educationAuthorityFiled && published

theorem privateFeeWithoutPublicationFails (nonprofit costBased priceFiled educationFiled : Bool) :
    privateFeeCompliant nonprofit costBased priceFiled educationFiled false = false := by
  simp [privateFeeCompliant]

example : privateFeeCompliant true true true true true = true := by decide
example : privateFeeCompliant true true true false true = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市学前教育管理条例»
