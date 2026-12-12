import Std

/- 《镇江市未成年残疾人保障规定》
镇江市人民代表大会常务委员会 · 索引公布日 2023-12-12，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市未成年残疾人保障规定»

/- 原文
第六条　市、县级市（区）人民政府应当健全未成年残疾人康复救助制度，除基本医疗保险支付外，对六周岁以下的未成年残疾人的康复费用，按照规定给予全额补助，并逐步推广至七周岁以上十四周岁以下的未成年残疾人。
-/

/- 康复救助全额补助。在符合规定且属于六周岁以下档时，计算基本医疗保险支付以外的全额补助。六周岁以下档的认定作为输入。 -/
def fullGrant (youngerBand meetsRules : Bool) (cost insurance : Nat) : Nat :=
  if youngerBand && meetsRules then cost - insurance else 0

theorem noGrantWhenInsuranceCovers (cost insurance : Nat) (h : cost ≤ insurance) :
    fullGrant true true cost insurance = 0 := by
  simpa [fullGrant] using Nat.sub_eq_zero_of_le h

example : fullGrant true true 100 30 = 70 := by decide
example : fullGrant true false 100 30 = 0 := by decide

/- 原文
第九条　鼓励、支持除实施未成年残疾人职业教育学校以外的其他各类职业教育机构开展未成年残疾人职业技能培训、职业规划和就业指导，做好未成年残疾人教育与就业的衔接工作。
-/

/- 其他职业教育机构开展职业教育与就业衔接。以是否为职业教育机构及是否属于专门实施未成年残疾人职业教育的学校划定对象，活动包括职业技能培训、职业规划和就业指导。 -/
inductive CareerActivity where
  | skillsTraining | careerPlanning | employmentGuidance | other

def article9Support (vocationalInstitution specialistSchool : Bool)
    (activity : CareerActivity) : Bool :=
  vocationalInstitution && !specialistSchool && (match activity with
    | .skillsTraining | .careerPlanning | .employmentGuidance => true
    | .other => false)

theorem specialistSchoolOutsideThisProvision (institution : Bool) (activity : CareerActivity) :
    article9Support institution true activity = false := by
  simp [article9Support]

example : article9Support true false .skillsTraining = true := by decide
example : article9Support true false .other = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市未成年残疾人保障规定»
