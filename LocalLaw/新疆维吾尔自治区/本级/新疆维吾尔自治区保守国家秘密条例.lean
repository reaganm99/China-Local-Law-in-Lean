import Std

/- 《新疆维吾尔自治区保守国家秘密条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区保守国家秘密条例»

/- 原文
第十一条　县级以上人民政府及其有关部门应当加强保密队伍建设和人才培养，完善人才引进、培养选拔、任用交流、职称评定等相关激励保障措施。自治区保密行政管理部门应当建立保密工作专家咨询机制。
-/

/- 第一句，人才培养及激励保障。县级以上人民政府及其有关部门应当加强队伍建设和人才培养，并完善人才引进、培养选拔、任用交流和职称评定等保障措施。 -/
def personnelSupportReady (recruitment training exchange titleReview : Bool) : Bool :=
  recruitment && training && exchange && titleReview

theorem missingExchangeSupport (recruitment training titleReview : Bool) :
    personnelSupportReady recruitment training false titleReview = false := by
  cases recruitment <;> cases training <;> cases titleReview <;> rfl

example : personnelSupportReady true true true true = true := rfl
example : personnelSupportReady true false true true = false := rfl

/- 原文
第三十三条　机关、单位应当依法保障涉密人员的合法权益。对因履行保密义务导致合法权益受到影响或者限制的涉密人员依法给予补偿，在职称评聘、评优评先、晋升提拔等方面采取倾斜或者保护措施。
机关、单位在职责范围内加强对涉密人员个人信息的保护，保障涉密人员个人信息安全。
-/

/- 第一款，权益受影响时的补偿及保护。涉密人员因履行保密义务导致合法权益受到影响或限制的，依法给予补偿，并在职称评聘等方面采取倾斜或者保护措施。 -/
def compensationCondition (causedByDuty affected restricted : Bool) : Bool :=
  causedByDuty && (affected || restricted)

theorem restrictionMeetsCompensationCondition (affected : Bool) :
    compensationCondition true affected true = true := by
  cases affected <;> rfl

example : compensationCondition true true false = true := rfl
example : compensationCondition false true true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区保守国家秘密条例»
