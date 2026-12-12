import Std

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区预防未成年人犯罪条例»

/- 原文
第二十五条　对不在学、未就业的闲散未成年人，有就学意愿的，教育行政部门、人力资源和社会保障部门应当为其接受职业教育、技能培训或者继续教育提供保障；已满十六周岁且有就业意愿的，人力资源和社会保障部门应当向其提供就业创业指导服务和职业技能培训。
-/

/- 闲散未成年人就学保障及就业服务。不在学且未就业的未成年人，有就学意愿时进入就学保障范围。已满十六周岁且有就业意愿时进入就业指导及技能培训范围。 -/
def educationSupport (inSchool employed wantsEducation : Bool) : Bool :=
  !inSchool && !employed && wantsEducation

def employmentService (inSchool employed wantsWork : Bool) (age : Nat) : Bool :=
  !inSchool && !employed && wantsWork && decide (16 ≤ age)

theorem employmentServiceAtSixteen :
    employmentService false false true 16 = true := by decide

example : employmentService false false true 15 = false := by decide
example : employmentService false true true 16 = false := by decide
example : educationSupport false false true = true := by decide
example : educationSupport true false true = false := by decide

/- 原文
第三十七条　专门学校（班级）应当在每个学期适时提请专门教育指导委员会对接受专门教育的未成年学生的情况进行评估。对经评估适合转回普通学校就读的，专门教育指导委员会应当向原决定机关提出书面建议，由原决定机关决定是否将未成年学生转回普通学校就读。
原决定机关决定将未成年学生转回普通学校的，其原所在学校不得拒绝接收；因特殊情况，不适宜转回原所在学校的，由教育行政部门安排转学。
-/

/- 转回普通学校的建议及就学安排。评估适合转回普通学校时应提出书面建议。原决定机关决定转回后，通常由原学校接收，特殊情况下不适宜回原学校的由教育行政部门安排转学。 -/
def writtenRecommendationRequired (assessedSuitable : Bool) : Bool :=
  assessedSuitable

def originalSchoolMustAccept (returnDecided unsuitableForOriginalSchool : Bool) : Bool :=
  returnDecided && !unsuitableForOriginalSchool

def educationAuthorityMustArrangeTransfer
    (returnDecided unsuitableForOriginalSchool : Bool) : Bool :=
  returnDecided && unsuitableForOriginalSchool

theorem exceptionRequiresTransferArrangement :
    educationAuthorityMustArrangeTransfer true true = true ∧
    originalSchoolMustAccept true true = false := by decide

example : originalSchoolMustAccept true false = true := by decide
example : educationAuthorityMustArrangeTransfer false true = false := by decide
example : writtenRecommendationRequired true = true := by decide
example : writtenRecommendationRequired false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区预防未成年人犯罪条例»
