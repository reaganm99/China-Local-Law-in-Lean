import Std

/- 《大庆市残疾人社会保障条例》
大庆市人民代表大会常务委员会 · 索引公布日 2026-05-18，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市残疾人社会保障条例»

/- 原文
第十六条　医疗保障部门应当按照国家和省有关规定，对下列人员给予医疗救助：
（一）最低生活保障家庭中的残疾人；
（二）最低生活保障边缘家庭中的残疾人；
（三）纳入特困供养范围的残疾人；
（四）刚性支出困难家庭中的残疾人；
（五）其他符合医疗救助身份的残疾人。
-/

/- 医疗保障部门依国家和省有关规定给予医疗救助的人员类别。残疾人满足低保、低保边缘、特困供养、刚性支出困难家庭或其他符合医疗救助身份中的一项，即属于本条列明的人员范围。 -/
def inMedicalAssistanceGroup
    (disabled minimumLiving marginalMinimum specialHardship rigidExpenseHardship otherEligible : Bool) : Bool :=
  disabled && (minimumLiving || marginalMinimum || specialHardship || rigidExpenseHardship || otherEligible)

theorem disabledPersonInHardshipHouseholdCovered (minimumLiving marginalMinimum specialHardship otherEligible : Bool) :
    inMedicalAssistanceGroup true minimumLiving marginalMinimum specialHardship true otherEligible = true := by
  simp [inMedicalAssistanceGroup, Bool.or_assoc]

example : inMedicalAssistanceGroup true false false false false true = true := by decide
example : inMedicalAssistanceGroup false true false false false false = false := by decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市残疾人社会保障条例»
