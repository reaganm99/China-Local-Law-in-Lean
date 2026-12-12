import Std

/- 《黔南布依族苗族自治州天然林保护条例》
黔南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2018-05-18，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州天然林保护条例»

/- 原文
第五条　县级以上人民政府应当将天然林保护管理和利用纳入国民经济和社会发展规划。
天然林保护经费纳入本级财政预算，天然林保护经费应当专门用于天然林的保护和管理、植被恢复及其基础设施建设，任何单位和个人不得挪用、挤占。
-/

/- 天然林保护经费管理。将经费列入本级预算，支出限于法定用途。 -/
def forestFunding (inBudget protectionOrManagement vegetationRestoration infrastructure : Bool) : Bool :=
  inBudget && (protectionOrManagement || vegetationRestoration || infrastructure)

theorem forestFunding_requiresBudget (p r i : Bool) :
    forestFunding false p r i = false := by rfl

example : forestFunding true false true false = true := by decide
example : forestFunding true false false false = false := by decide

/- 原文
第十二条　天然林管理工作经费按照每年每亩不低于1元，由自治州、县两级人民政府按2:8比例纳入同级财政预算。
县级以上人民政府应当全面落实生态补偿政策，足额配套生态补偿资金。
鼓励多渠道筹集天然林保护资金，引导社会资金参与天然林保护。
-/

/- 天然林管理工作经费的预算标准。每年每亩经费至少一元，自治州、县预算份额为二比八。 -/
def annualForestBudget (areaMu stateCents countyCents : Nat) : Bool :=
  decide (areaMu * 100 ≤ stateCents + countyCents ∧ countyCents = 4 * stateCents)

theorem equalFundingShares_requireZero (area share : Nat)
    (compliant : annualForestBudget area share share = true) : share = 0 := by
  unfold annualForestBudget at compliant
  have ratio := (of_decide_eq_true compliant).2
  omega

example : annualForestBudget 100 2000 8000 = true := by decide
example : annualForestBudget 100 2500 7500 = false := by decide
example : annualForestBudget 100 1980 7920 = false := by decide

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州天然林保护条例»
