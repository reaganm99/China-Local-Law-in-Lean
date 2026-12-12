import Std

/- 《江苏省保护和促进台湾同胞投资条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
-/

namespace LocalLaw.«江苏省».«本级».«江苏省保护和促进台湾同胞投资条例»

/- 原文
第八条　实际出资人与登记出资人不一致，作为实际出资人的台湾同胞投资者请求确认其为出资人身份的，可以向有关国家机关提出申请，有关国家机关应当依法处理。
-/

/- 实际出资人身份确认申请。台湾同胞投资者为实际出资人、与登记出资人不一致且请求确认身份时，可以向有关国家机关提出申请。 -/
def mayApplyForContributorRecognition (isTaiwanInvestor actualContributor registrationDiffers seeksRecognition : Bool) : Bool :=
  isTaiwanInvestor && actualContributor && registrationDiffers && seeksRecognition

theorem noArticle8ApplicationWhenContributorMatches (investor actual seeks : Bool) :
    mayApplyForContributorRecognition investor actual false seeks = false := by
  cases investor <;> cases actual <;> rfl

example : mayApplyForContributorRecognition true true true true = true := rfl
example : mayApplyForContributorRecognition true false true true = false := rfl

/- 原文
第二十三条　台湾同胞投资者个人的子女和台湾同胞投资企业中的台湾同胞职工的子女在本省就学，与当地学生享受同等待遇。
台湾同胞投资者或者台湾同胞投资企业协会在台湾同胞投资集中的地区，可以按照国家有关规定申请设立台湾同胞子女学校。经批准设立的台湾同胞子女学校应当接受教育行政部门的监督。
-/

/- 子女在本省就学待遇。在本省就学的子女，其父母为台湾同胞个人投资者或者台湾同胞投资企业中的台湾同胞职工的，享受与当地学生同等待遇。 -/
def qualifiesForEqualSchoolTreatment (studiesInProvince childOfInvestor childOfTaiwanEmployee : Bool) : Bool :=
  studiesInProvince && (childOfInvestor || childOfTaiwanEmployee)

theorem eitherParentCategoryQualifiesForEqualTreatment (otherCategory : Bool) :
    qualifiesForEqualSchoolTreatment true true otherCategory = true ∧
    qualifiesForEqualSchoolTreatment true otherCategory true = true := by
  cases otherCategory <;> decide

example : qualifiesForEqualSchoolTreatment true false true = true := rfl
example : qualifiesForEqualSchoolTreatment false true true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省保护和促进台湾同胞投资条例»
