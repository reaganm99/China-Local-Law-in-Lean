import Std

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法»

/- 原文
第四条　县级以上人民政府对本行政区域内野生动物保护工作负责，将野生动物保护纳入国民经济和社会发展规划，制定野生动物及其栖息地相关保护规划和措施，并将野生动物保护经费纳入本级财政预算。
乡镇人民政府、街道办事处在野生动物保护主管部门指导下，做好本区域内野生动物保护相关工作。
-/

/- 县级以上人民政府的保护规划和经费。县级以上人民政府将野生动物保护纳入发展规划，制定有关保护规划和措施，并将保护经费纳入本级财政预算。 -/
def protectionPlanningAndBudgetComply
    (countyLevelOrAbove developmentPlan protectionPlan protectionMeasures ownBudget : Bool) :
    Prop :=
  countyLevelOrAbove = true →
    developmentPlan = true ∧ protectionPlan = true ∧ protectionMeasures = true ∧ ownBudget = true

theorem countyLevelProtectionRequiresOwnBudget
    {developmentPlan protectionPlan protectionMeasures ownBudget : Bool}
    (complies : protectionPlanningAndBudgetComply true developmentPlan protectionPlan
      protectionMeasures ownBudget) : ownBudget = true :=
  (complies rfl).2.2.2

example : protectionPlanningAndBudgetComply true true true true true := by
  unfold protectionPlanningAndBudgetComply
  decide

example : ¬ protectionPlanningAndBudgetComply true true true true false := by
  unfold protectionPlanningAndBudgetComply
  decide

/- 原文
第十六条　本办法规定保护的野生动物和其他致害严重的野生动物造成人员伤亡、农作物或者其他财产损失，符合野生动物致害补偿规定的，由当地人民政府给予补偿。具体办法由自治区人民政府制定。
县级以上人民政府应当推动保险机构开展野生动物致害赔偿保险业务，并将野生动物致害纳入政策性综合保险。
鼓励有条件的组织和个人投保野生动物致害商业保险。
-/

/- 野生动物致害的政府补偿。对本办法保护或其他致害严重的野生动物造成的人员伤亡、农作物或其他财产损失，符合致害补偿规定的由当地人民政府补偿。 -/
def localGovernmentCompensationDue
    (protectedWildlife otherSeriouslyHarmfulWildlife personalCasualty cropLoss
      otherPropertyLoss meetsCompensationRules : Bool) : Bool :=
  (protectedWildlife || otherSeriouslyHarmfulWildlife) &&
    (personalCasualty || cropLoss || otherPropertyLoss) && meetsCompensationRules

theorem protectedWildlifeDamageTriggersLocalCompensation
    {otherSeriouslyHarmfulWildlife personalCasualty cropLoss otherPropertyLoss : Bool}
    (loss : personalCasualty = true ∨ cropLoss = true ∨ otherPropertyLoss = true) :
    localGovernmentCompensationDue true otherSeriouslyHarmfulWildlife personalCasualty
      cropLoss otherPropertyLoss true = true := by
  rcases loss with casualty | crop | property
  · simp [localGovernmentCompensationDue, casualty]
  · simp [localGovernmentCompensationDue, crop]
  · simp [localGovernmentCompensationDue, property]

example : localGovernmentCompensationDue true false false true false true = true := by decide
example : localGovernmentCompensationDue false true true false false true = true := by decide
example : localGovernmentCompensationDue true false true false false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法»
