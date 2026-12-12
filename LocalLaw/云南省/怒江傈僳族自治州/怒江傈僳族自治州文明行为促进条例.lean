import Std

/- 《怒江傈僳族自治州文明行为促进条例》
怒江傈僳族自治州人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
-/

namespace LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州文明行为促进条例»

/- 原文
第十九条　州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，推动文明行为促进工作与经济社会协调发展，所需经费纳入本级财政预算。
-/

/- 州、县（市）政府的规划、年度计划与预算义务。文明行为促进工作应纳入国民经济和社会发展规划及年度计划，所需经费应纳入本级财政预算。 -/
def article19InclusionSatisfied (inDevelopmentPlan inAnnualPlan inOwnBudget : Bool) : Bool :=
  inDevelopmentPlan && inAnnualPlan && inOwnBudget

theorem article19_requires_all_three_inclusions
    (development annual budget : Bool) :
    article19InclusionSatisfied development annual budget = true ↔
      development = true ∧ annual = true ∧ budget = true := by
  cases development <;> cases annual <;> cases budget <;> decide

example : article19InclusionSatisfied true true true = true := rfl
example : article19InclusionSatisfied true true false = false := rfl

/- 原文
第二十二条　国家机关、企业事业单位以及其他社会组织应当将文明行为规范纳入本单位职业规范要求，并将文明行为培训纳入本单位入职培训、岗位培训内容。
-/

/- 单位内部职业规范及两类培训。国家机关、企业事业单位以及其他社会组织须将文明行为规范纳入职业规范要求，并将文明行为培训纳入入职培训和岗位培训。 -/
def article22InternalRequirementsSatisfied
    (inProfessionalRules inOnboarding inJobTraining : Bool) : Bool :=
  inProfessionalRules && inOnboarding && inJobTraining

theorem article22_requires_both_training_contexts (onboarding jobTraining : Bool) :
    article22InternalRequirementsSatisfied true onboarding jobTraining = true ↔
      onboarding = true ∧ jobTraining = true := by
  cases onboarding <;> cases jobTraining <;> decide

example : article22InternalRequirementsSatisfied true true true = true := rfl
example : article22InternalRequirementsSatisfied true false true = false := rfl
example : article22InternalRequirementsSatisfied false true true = false := rfl

end LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州文明行为促进条例»
