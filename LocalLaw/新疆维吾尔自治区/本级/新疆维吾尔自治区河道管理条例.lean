import Std

/- 《新疆维吾尔自治区河道管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区河道管理条例»

/- 原文
第十七条　在河道管理范围内，水域和土地的利用，应当服从河道行洪、输水、安全等要求。滩地的利用，由河道主管机关会同有关部门制定规划，报县级以上人民政府批准后实施。
-/

/- 滩地利用规划。由河道主管机关会同有关部门制定，报县级以上人民政府批准后实施。 -/
def shoalPlanMayImplement (preparedJointly approvedByCountyOrAbove : Bool) : Bool :=
  preparedJointly && approvedByCountyOrAbove

theorem shoalPlanMayImplement_iff (preparedJointly approvedByCountyOrAbove : Bool) :
    shoalPlanMayImplement preparedJointly approvedByCountyOrAbove = true ↔
      preparedJointly = true ∧ approvedByCountyOrAbove = true := by
  cases preparedJointly <;> cases approvedByCountyOrAbove <;> decide

example : shoalPlanMayImplement true true = true := by decide
example : shoalPlanMayImplement true false = false := by decide

/- 原文
第二十条　受益范围明确的堤防、护岸、水闸和排涝工程设施，河道主管机关可以向受益者收取河道工程修建维护管理费。河道工程修建维护管理费具体征收使用管理办法由自治区人民政府制定。
-/

/- 河道工程修建维护管理费的收取条件。受益范围明确的堤防、护岸、水闸和排涝工程设施，河道主管机关可以向受益者收取费用。 -/
def riverFeeMayBeCollected (listedFacility benefitAreaClear payerBenefits : Bool) : Bool :=
  listedFacility && benefitAreaClear && payerBenefits

theorem riverFeeMayBeCollected_iff (listedFacility benefitAreaClear payerBenefits : Bool) :
    riverFeeMayBeCollected listedFacility benefitAreaClear payerBenefits = true ↔
      listedFacility = true ∧ benefitAreaClear = true ∧ payerBenefits = true := by
  cases listedFacility <;> cases benefitAreaClear <;> cases payerBenefits <;> decide

example : riverFeeMayBeCollected true true true = true := by decide
example : riverFeeMayBeCollected true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区河道管理条例»
