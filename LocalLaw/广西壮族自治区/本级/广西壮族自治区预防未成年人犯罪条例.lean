import Std

/- 《广西壮族自治区预防未成年人犯罪条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-05-26，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区预防未成年人犯罪条例»

/- 原文
第二十条　职业培训机构、用人单位在对已满十六周岁准备就业的未成年人进行职业培训时，应当将预防犯罪教育纳入培训内容，并由县级以上人民政府人力资源社会保障部门定期检查。
-/

/- 职业培训的预防教育义务。职业培训机构或用人单位对准备就业且年满十六周岁的未成年人进行职业培训时，应将预防犯罪教育列入培训内容 -/
def trainingEducationRequired
    (age : Nat) (eligibleProvider preparingForWork vocationalTraining : Bool) : Bool :=
  decide (16 ≤ age ∧ age < 18) && eligibleProvider && preparingForWork && vocationalTraining

theorem adultOutsideTrainingDuty (age : Nat) (eligibleProvider preparing training : Bool)
    (adult : 18 ≤ age) :
    trainingEducationRequired age eligibleProvider preparing training = false := by
  have outside : ¬ (16 ≤ age ∧ age < 18) := fun h => (Nat.not_lt_of_ge adult) h.2
  simp [trainingEducationRequired, outside]

example : trainingEducationRequired 16 true true true = true := by decide
example : trainingEducationRequired 17 true false true = false := by decide
example : trainingEducationRequired 15 true true true = false := by decide

/- 原文
第三十二条　结束专门学校学习的未成年人，在升学、就业等方面与其他未成年人享有同等权利，任何单位和个人不得歧视。
对未成年人在专门学校学习的个人信息应当予以保密，任何单位和个人不得泄露，但法律、行政法规另有规定的除外。
-/

/- 专门学校学习信息保密。未成年人在专门学校学习的个人信息不得泄露，但法律或行政法规另有规定的除外 -/
def specialSchoolDisclosureProhibited
    (protectedLearningInfo lawException regulationException : Bool) : Bool :=
  protectedLearningInfo && !(lawException || regulationException)

theorem statutoryExceptionRemovesDisclosureBan (protectedInfo law regulation : Bool)
    (exception : law = true ∨ regulation = true) :
    specialSchoolDisclosureProhibited protectedInfo law regulation = false := by
  rcases exception with h | h <;> simp [specialSchoolDisclosureProhibited, h]

example : specialSchoolDisclosureProhibited true false false = true := by decide
example : specialSchoolDisclosureProhibited true false true = false := by decide
example : specialSchoolDisclosureProhibited false false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区预防未成年人犯罪条例»
