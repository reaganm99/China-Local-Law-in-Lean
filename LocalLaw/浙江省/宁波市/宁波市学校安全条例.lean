import Std

/- 《宁波市学校安全条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-06-05，施行日 2020-06-05
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市学校安全条例»

/- 原文
第二十三条　学校在暑假、寒假前应当组织人员进行全面安全检查，对学生进行安全教育。
学校在节假日应当安排人员值班，保护学校人员和财产安全。
-/

/- 寒暑假前和节假日。以假期阶段区分全面安全检查、安全教育和安排值班的要求 -/
inductive SchoolCalendarStage where
  | beforeSummerOrWinterBreak
  | holiday
  | other

def schoolCalendarCompliance (stage : SchoolCalendarStage)
    (inspection education staffOnDuty : Bool) : Bool :=
  match stage with
  | .beforeSummerOrWinterBreak => inspection && education
  | .holiday => staffOnDuty
  | .other => true

theorem beforeBreakRequiresBoth (inspection education staffOnDuty : Bool) :
    schoolCalendarCompliance .beforeSummerOrWinterBreak inspection education staffOnDuty = true ↔
      inspection = true ∧ education = true := by
  cases inspection <;> cases education <;> cases staffOnDuty <;> decide

example : schoolCalendarCompliance .holiday false false true = true := by decide
example : schoolCalendarCompliance .beforeSummerOrWinterBreak true false true = false := by decide

/- 原文
第四十七条　托儿所、幼儿园发生的幼儿安全事故，应当根据幼儿为完全无行为能力人的特点，参照本条例处理。
在学校注册的其他受教育者在学校管理范围内发生的学校安全事故，参照本条例处理。
-/

/- 参照处理的两类事故。第一款针对托儿所或幼儿园的幼儿安全事故并要求考虑幼儿行为能力特点；第二款针对在学校注册的其他受教育者在学校管理范围内发生的学校安全事故 -/
inductive ReferenceDisposition where
  | noReference
  | reference
  | referenceWithChildCapacity
  deriving DecidableEq

def schoolAccidentReference (nurseryOrKindergartenChildAccident
    otherLearnerSchoolAccident registered inSchoolManagement : Bool) : ReferenceDisposition :=
  if nurseryOrKindergartenChildAccident then .referenceWithChildCapacity
  else if otherLearnerSchoolAccident && registered && inSchoolManagement then .reference
  else .noReference

theorem otherLearnerReferenceRequirements (registered inSchoolManagement : Bool) :
    schoolAccidentReference false true registered inSchoolManagement = .reference ↔
      registered = true ∧ inSchoolManagement = true := by
  cases registered <;> cases inSchoolManagement <;> decide

example : schoolAccidentReference true false false false = .referenceWithChildCapacity := by decide
example : schoolAccidentReference false true true false = .noReference := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市学校安全条例»
