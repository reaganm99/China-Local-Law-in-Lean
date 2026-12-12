import Std

/- 《果洛藏族自治州促进藏医药发展条例》
果洛藏族自治州人民代表大会常务委员会 · 索引公布日 2024-08-15，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
-/

namespace LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州促进藏医药发展条例»

/- 原文
第四条　州、县人民政府应当将藏医药事业纳入国民经济和社会发展规划、国土空间规划，统筹藏医药区域发展布局，建立健全藏医药管理体系、服务体系、产业体系和保障体系，推进藏医药与经济社会协调发展。
-/

/- 州县政府的规划编制。州、县人民政府应将藏医药事业同时纳入国民经济和社会发展规划、国土空间规划。 -/
def includedInBothDevelopmentPlans (inSocioeconomicPlan inSpatialPlan : Bool) : Prop :=
  inSocioeconomicPlan = true ∧ inSpatialPlan = true

theorem sectorIncludedInSpatialPlan {inSocioeconomicPlan inSpatialPlan : Bool}
    (h : includedInBothDevelopmentPlans inSocioeconomicPlan inSpatialPlan) :
    inSpatialPlan = true :=
  h.2

example : includedInBothDevelopmentPlans true true := by unfold includedInBothDevelopmentPlans; decide
example : ¬ includedInBothDevelopmentPlans true false := by unfold includedInBothDevelopmentPlans; decide

/- 原文
第四十三条　州、县人民政府应当为藏医药传承创新发展提供政策支持和条件保障，将藏医药发展经费纳入本级财政预算，设立藏医药传承创新发展专项资金，重点用于藏药材种植养殖、资源保护、良种繁育、藏医药服务、传承创新、机构发展、教育科研、成果转化、文化及产业发展。
-/

/- 州县政府的预算与专项资金。州、县政府应将发展经费纳入本级财政预算，并设立传承创新发展专项资金。 -/
def meetsBudgetAndFundDuties (inOwnLevelBudget hasDedicatedFund : Bool) : Prop :=
  inOwnLevelBudget = true ∧ hasDedicatedFund = true

theorem dedicatedFundRequiresBudgetInclusion :
    ¬ meetsBudgetAndFundDuties false true := by unfold meetsBudgetAndFundDuties; decide

example : meetsBudgetAndFundDuties true true := by unfold meetsBudgetAndFundDuties; decide
example : ¬ meetsBudgetAndFundDuties true false := by unfold meetsBudgetAndFundDuties; decide

end LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州促进藏医药发展条例»
