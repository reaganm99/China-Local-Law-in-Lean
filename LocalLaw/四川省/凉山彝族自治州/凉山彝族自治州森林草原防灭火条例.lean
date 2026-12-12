import Std

/- 《凉山彝族自治州森林草原防灭火条例》
凉山彝族自治州人民代表大会常务委员会 · 索引公布日 2021-01-28，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b3408dbb24b3
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州森林草原防灭火条例»

/- 原文
第五条　自治州、县（市）人民政府应当将森林草原防灭火基础设施建设纳入国民经济和社会发展规划及年度工作计划，将森林草原火灾预防、扑救、装备和队伍建设等防灭火经费列入本级预算。
自治州、县（市）人民政府应当利用地理信息技术、大数据、智能识别监控等现代科技手段，加强森林草原防灭火实用技术推广应用，实现人防、物防和技防相结合。结合实际，建立森林草原防灭火社会投入机制。
-/

/- 自治州、县（市）人民政府的规划和预算义务。防灭火基础设施建设须同时纳入发展规划和年度工作计划，所列经费须列入本级预算。 -/
def article5PlanningAndBudget (developmentPlan annualPlan localBudget : Bool) : Prop :=
  developmentPlan = true ∧ annualPlan = true ∧ localBudget = true

theorem article5_planning_and_budget (developmentPlan annualPlan localBudget : Bool) :
    article5PlanningAndBudget developmentPlan annualPlan localBudget ↔
      (developmentPlan && annualPlan && localBudget) = true := by
  cases developmentPlan <;> cases annualPlan <;> cases localBudget <;>
    simp [article5PlanningAndBudget]

example : article5PlanningAndBudget true true true := by
  unfold article5PlanningAndBudget
  decide

example : ¬ article5PlanningAndBudget true false true := by
  unfold article5PlanningAndBudget
  decide

/- 原文
第七条　任何单位和个人有预防森林草原火灾、报告火情、提供火灾案件线索的义务。
县（市）人民政府应当建立有奖举报制度。
自治州、县（市）人民政府应当按照国家有关规定，对森林草原防灭火工作有突出贡献的单位和个人给予表彰或者奖励。
-/

/- 自治州、县（市）人民政府对突出贡献的单位和个人的激励。存在突出贡献时，按国家有关规定以表彰或者奖励落实激励义务。 -/
def article7Recognition (outstandingContribution commended rewarded : Bool) : Prop :=
  outstandingContribution = true → commended = true ∨ rewarded = true

theorem article7_outstanding_contribution_requires_recognition (commended rewarded : Bool) :
    ¬ article7Recognition true commended rewarded ↔
      commended = false ∧ rewarded = false := by
  cases commended <;> cases rewarded <;>
    simp [article7Recognition]

example : article7Recognition true false true := by
  simp [article7Recognition]

example : ¬ article7Recognition true false false := by
  simp [article7Recognition]

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州森林草原防灭火条例»
