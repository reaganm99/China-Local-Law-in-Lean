import Std

/- 《上海市国防教育条例》
上海市人民代表大会常务委员会 · 索引公布日 2012-09-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
-/

namespace LocalLaw.«上海市».«上海市国防教育条例»

/- 原文
第五条　各级人民政府应当将国防教育工作纳入同级国民经济和社会发展规划，并将国防教育工作所需经费列入同级财政预算。
-/

/- 各级人民政府的同级规划与财政预算。工作纳入同级国民经济和社会发展规划，所需经费列入同级财政预算。 -/
def planningAndBudgetSatisfied (inSameLevelPlan inSameLevelBudget : Bool) : Bool :=
  inSameLevelPlan && inSameLevelBudget

theorem budget_alone_insufficient :
    planningAndBudgetSatisfied false true = false := by decide

example : planningAndBudgetSatisfied true true = true := by decide
example : planningAndBudgetSatisfied true false = false := by decide

end LocalLaw.«上海市».«上海市国防教育条例»
