import Std

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2022-04-25，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州新疆黑蜂遗传资源保护条例»

/- 原文
第六条　自治州人民政府对新疆黑蜂遗传资源保护工作实行统一领导和组织协调；尼勒克县人民政府负责保护区的建设与管理。新疆黑蜂遗传资源保护经费应当列入本级财政预算。
-/

/- 行政职责与本级财政预算。自治州人民政府统一领导和组织协调，尼勒克县人民政府负责保护区建设与管理，所需保护经费列入本级财政预算。 -/
def administrativeAndBudgetDutiesComplete
    (prefectureLeads prefectureCoordinates countyBuilds countyManages budgeted : Bool) : Bool :=
  prefectureLeads && prefectureCoordinates && countyBuilds && countyManages && budgeted

theorem budget_missing_after_roles_fulfilled :
    administrativeAndBudgetDutiesComplete true true true true false = false := by decide

example : administrativeAndBudgetDutiesComplete true true true true true = true := by decide
example : administrativeAndBudgetDutiesComplete true true false true true = false := by decide

/- 原文
第二十六条　违反本条例规定，擅自移动或者破坏保护区区碑、界碑、界桩和标识的，由尼勒克县农业农村主管部门责令改正，处一百元以上五千元以下罚款。
-/

/- 擅自移动或者破坏保护区标识的行政罚款。就该条列举的保护区标记，擅自移动或破坏触发由尼勒克县农业农村主管部门责令改正并处一百元以上五千元以下罚款。模型只判定行为是否落入该条及金额范围。 -/
def signFineAllowed (listedMarker unauthorized moved damaged : Bool) (yuan : Nat) : Prop :=
  listedMarker = true ∧ unauthorized = true ∧ (moved = true ∨ damaged = true) ∧
  100 ≤ yuan ∧ yuan ≤ 5000

theorem sign_fine_includes_both_boundaries :
    signFineAllowed true true true false 100 ∧ signFineAllowed true true true false 5000 := by
  unfold signFineAllowed
  decide

example : signFineAllowed true true false true 400 := by unfold signFineAllowed; decide
example : ¬ signFineAllowed true true true false 5001 := by unfold signFineAllowed; decide
example : ¬ signFineAllowed true false true false 100 := by unfold signFineAllowed; decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州新疆黑蜂遗传资源保护条例»
