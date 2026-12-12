import Std

/-
《北京市人民防空条例》 · 2002年3月29日通过，2002年5月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
-/

namespace LocalLaw.«北京市».«人民防空»

/- 原文
第四条 市和区、县人民政府应当将负担的人民防空经费列入同级财政预算。

有关单位应当按照国家和本市的规定负担人民防空费用。
-/

-- 仅建模市和区、县人民政府将自身负担的经费列入同级财政预算的要求。
@[reducible]
def meetsBudgetDuty (governmentBearsExpense inSameLevelBudget : Bool) : Prop :=
  governmentBearsExpense = true → inSameLevelBudget = true

theorem requiredExpenseNeedsSameLevelBudget (budgeted : Bool) :
    meetsBudgetDuty true budgeted ↔ budgeted = true := by
  simp [meetsBudgetDuty]

example : meetsBudgetDuty true true := by decide
example : ¬ meetsBudgetDuty true false := by decide
example : meetsBudgetDuty false false := by decide

end LocalLaw.«北京市».«人民防空»
