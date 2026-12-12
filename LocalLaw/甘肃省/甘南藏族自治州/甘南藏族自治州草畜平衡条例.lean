import Std

/- 《甘南藏族自治州草畜平衡条例》
甘南藏族自治州人民代表大会常务委员会 · 索引公布日 2023-10-26，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
-/

namespace LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州草畜平衡条例»

/- 原文
第六条　自治州、县（市）人民政府应当将草畜平衡工作纳入国民经济和社会发展规划，将草畜平衡工作经费列入本级财政预算。
-/

/- 自治州及县（市）人民政府草畜平衡工作。须纳入国民经济和社会发展规划，并将经费列入本级财政预算。 -/
def planningAndBudgetDuties (includedInPlan fundedInLocalBudget : Bool) : Bool :=
  includedInPlan && fundedInLocalBudget

theorem planningWithoutBudgetIsInsufficient (includedInPlan : Bool) :
    planningAndBudgetDuties includedInPlan false = false := by
  cases includedInPlan <;> rfl

example : planningAndBudgetDuties true true = true := rfl
example : planningAndBudgetDuties false true = false := rfl

/- 原文
第二十一条　自治州、县（市）人民政府应当向同级人大常委会报告草畜平衡总体工作或者单项工作情况。
-/

/- 自治州及县（市）人民政府向同级人大常委会报告。同级人大常委会是报告对象，报告可以涵盖总体工作或者单项工作。 -/
def reportsToStandingCommittee (sameLevel overall singleWork : Bool) : Bool :=
  sameLevel && (overall || singleWork)

theorem singleWorkReportSuffices (overall : Bool) :
    reportsToStandingCommittee true overall true = true := by
  cases overall <;> rfl

example : reportsToStandingCommittee true true false = true := rfl
example : reportsToStandingCommittee false true true = false := rfl

end LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州草畜平衡条例»
