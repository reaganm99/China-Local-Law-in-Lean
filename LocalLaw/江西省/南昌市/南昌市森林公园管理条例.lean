import Std

/- 《南昌市森林公园管理条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a796d5b74
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市森林公园管理条例»

/- 原文
第五条　森林公园的森林应当纳入公益林保护范围，森林资源培育和保护经费应当纳入同级财政预算。

-/

/- 森林公园公益林与预算。森林纳入公益林保护范围，资源培育和保护经费纳入同级财政预算。 -/
def forestProtectionCompliant (inPublicForestScope inSameLevelBudget : Bool) : Prop :=
  inPublicForestScope = true ∧ inSameLevelBudget = true

theorem publicForestAndBudgetRequired (inPublicForestScope inSameLevelBudget : Bool)
    (compliant : forestProtectionCompliant inPublicForestScope inSameLevelBudget) :
    inPublicForestScope = true ∧ inSameLevelBudget = true :=
  compliant

example : forestProtectionCompliant true true := by unfold forestProtectionCompliant; decide
example : ¬ forestProtectionCompliant true false := by unfold forestProtectionCompliant; decide

/- 原文
第十八条　森林公园的门票和服务收费标准，按照价格行政管理部门的规定执行。
森林公园经营机构应当从旅游经营收入中提取不低于10%的比例用于森林资源的培育和保护。

-/

/- 森林公园经营收入提取。门票和服务收费按价格主管部门规定执行，森林资源培育和保护经费提取不得低于旅游经营收入的百分之十。 -/
def parkRevenueCompliant (chargesCompliant : Bool) (income earmarked : Nat) : Prop :=
  chargesCompliant = true ∧ income ≤ 10 * earmarked

theorem exactTenthSatisfiesRevenueRequirement (earmarked : Nat) :
    parkRevenueCompliant true (10 * earmarked) earmarked :=
  ⟨rfl, Nat.le_refl _⟩

example : parkRevenueCompliant true 1000 100 := by unfold parkRevenueCompliant; decide
example : ¬ parkRevenueCompliant true 1000 99 := by unfold parkRevenueCompliant; decide

end LocalLaw.«江西省».«南昌市».«南昌市森林公园管理条例»
