import Std

/- 《伊犁哈萨克自治州饮用水水源保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2024-11-01，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州饮用水水源保护条例»

/- 原文
第四条　自治州人民政府，塔城、阿勒泰地区行政公署，县（市）人民政府应当将饮用水水源保护纳入国民经济和社会发展规划，并与水安全规划、国土空间规划、生态环境保护规划等相衔接，建立饮用水水源保护机制以及饮用水水源保护目标责任制和考核评价制度，饮用水水源保护所需经费纳入本级财政预算。
乡（镇）人民政府、街道办事处应当依法做好本辖区内饮用水水源保护工作，并指导村民委员会、居民委员会协助做好饮用水水源保护。
-/

/- 第一款的规划衔接和财政预算事项。条文列举的政府及行政公署应将饮用水水源保护纳入发展规划、与列明的相关规划相衔接，并将所需经费纳入本级财政预算。 -/
def sourcePlanningBudgetSatisfied (coveredAuthority inDevelopmentPlan
    alignsWithWaterPlan alignsWithSpatialPlan alignsWithEcologyPlan inBudget : Bool) : Bool :=
  !coveredAuthority ||
    (inDevelopmentPlan && alignsWithWaterPlan && alignsWithSpatialPlan &&
      alignsWithEcologyPlan && inBudget)

theorem planningAloneDoesNotSatisfyBudget
    (development water spatial ecology : Bool) :
    sourcePlanningBudgetSatisfied true development water spatial ecology false = false := by
  simp [sourcePlanningBudgetSatisfied]

example : sourcePlanningBudgetSatisfied true true true true true true = true := by decide
example : sourcePlanningBudgetSatisfied true true true true false true = false := by decide

/- 原文
第十八条　县级以上人民政府应当建立饮用水水源生态保护补偿机制，对按照规定或者约定开展饮用水水源生态保护而造成损失的单位和个人，依法予以补偿。
-/

/- 依法补偿的对象条件。单位和个人按规定或约定开展饮用水水源生态保护并因此遭受损失时，由县级以上人民政府依法予以补偿。 -/
def sourceProtectionCompensationApplies (underRules underAgreement resultingLoss : Bool) : Bool :=
  (underRules || underAgreement) && resultingLoss

theorem agreementSatisfiesBasisWithLoss (underRules resultingLoss : Bool) :
    sourceProtectionCompensationApplies underRules true resultingLoss = resultingLoss := by
  simp [sourceProtectionCompensationApplies]

example : sourceProtectionCompensationApplies true false true = true := by decide
example : sourceProtectionCompensationApplies false true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州饮用水水源保护条例»
