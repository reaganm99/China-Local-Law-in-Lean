import Std

/- 《无锡市精神卫生条例》
无锡市人民代表大会常务委员会 · 索引公布日 2025-01-26，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市精神卫生条例»

/- 原文
第二十九条　市、县级市、区人民政府及其有关部门应当为有劳动能力的精神障碍患者提供职业技能培训、就业指导等服务，为其从事力所能及的劳动创造条件，帮助其融入社会。
用人单位吸纳精神障碍患者就业，按照有关规定享受税收和就业创业扶持等优惠。
-/

/- 第一款职业技能培训及就业指导服务对象。对有劳动能力的精神障碍患者，市、县级市、区人民政府及其有关部门负有提供职业技能培训和就业指导等服务的义务。 -/
def employmentSupportApplies (mentalDisorderPatient ableToWork : Bool) : Bool :=
  mentalDisorderPatient && ableToWork

theorem workCapablePatientQualifies (mentalDisorderPatient : Bool) :
    employmentSupportApplies mentalDisorderPatient true = mentalDisorderPatient := by
  cases mentalDisorderPatient <;> rfl

example : employmentSupportApplies true true = true := rfl
example : employmentSupportApplies true false = false := rfl

/- 原文
第四十一条　市、县级市、区人民政府应当对家庭经济困难以及其他符合条件的严重精神障碍患者参加基本医疗保险的个人缴费部分，给予全额救助；对低保对象或者临时救助对象中的严重精神障碍患者，按照规定给予门诊和住院医疗费用救助。
-/

/- 基本医疗保险个人缴费部分的全额救助。严重精神障碍患者参加基本医疗保险，其家庭经济困难或者符合其他救助条件的，政府对个人缴费部分给予全额救助。 -/
def fullContributionAid
    (seriousMentalDisorder enrolled financiallyHardUp otherwiseEligible : Bool) : Bool :=
  seriousMentalDisorder && enrolled && (financiallyHardUp || otherwiseEligible)

theorem otherEligibilitySufficesForContributionAid (financiallyHardUp : Bool) :
    fullContributionAid true true financiallyHardUp true = true := by
  cases financiallyHardUp <;> rfl

example : fullContributionAid true true true false = true := rfl
example : fullContributionAid true false true true = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市精神卫生条例»
