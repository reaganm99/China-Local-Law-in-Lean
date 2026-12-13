import Std

/- 《重庆市失业保险条例》
重庆市人民代表大会常务委员会 · 索引公布日 2011-11-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
-/

namespace LocalLaw.«重庆市».«本级».«重庆市失业保险条例»

/- 原文
第十条　难以确认工资总额的单位，按当地上年度职工月平均工资乘以职工人数计算工资总额。
-/

/- 难确认工资总额的核算。按当地上年度职工月平均工资与职工人数相乘。 -/
def estimatedPayroll (previousLocalMonthlyMean employeeCount : Nat) : Nat :=
  previousLocalMonthlyMean * employeeCount
theorem estimatedPayrollZeroEmployees (previousLocalMonthlyMean : Nat) :
    estimatedPayroll previousLocalMonthlyMean 0 = 0 := by simp [estimatedPayroll]
example : estimatedPayroll 4000 3 = 12000 := by decide
example : estimatedPayroll 4000 3 ≠ 4000 := by decide

/- 原文
第二十二条　失业人员领取失业保险金的起始时间自失业人员办理申领失业保险金手续之日起计算。
-/

/- 失业保险金起算。从失业人员办理申领手续的当日起计算。 -/
def unemploymentBenefitPeriod (claimDay currentDay : Nat) : Bool := decide (claimDay ≤ currentDay)
theorem unemploymentClaimsDayBoundary (eve : Nat) :
    unemploymentBenefitPeriod (eve + 1) (eve + 1) = true ∧
    unemploymentBenefitPeriod (eve + 1) eve = false := by simp [unemploymentBenefitPeriod]
example : unemploymentBenefitPeriod 4 4 = true := by decide
example : unemploymentBenefitPeriod 4 3 = false := by decide

/- 原文
第二十六条　失业人员在领取失业保险金期间生育或患病需住院治疗的，报户口所在区县（自治县）失业保险经办机构备案并到人力资源和社会保障等行政部门确定的定点医疗机构就医，可给予一次补助。
-/

/- 就医补助。领取失业金期间生育或患病需住院，备案且到指定医疗机构就医后可给一次补助。 -/
def canConsiderMedicalGrant (benefitPeriod childbirthOrIllnessRequiringAdmission registration
    designatedProvider : Bool) (priorGrants : Nat) : Bool :=
  benefitPeriod && childbirthOrIllnessRequiringAdmission && registration && designatedProvider &&
  (priorGrants == 0)
theorem unemploymentMedicalGrantOnce (priorGrants : Nat) :
    canConsiderMedicalGrant true true true true priorGrants = true ↔ priorGrants = 0 := by
  simp [canConsiderMedicalGrant]
example : canConsiderMedicalGrant true true true true 0 = true := by decide
example : canConsiderMedicalGrant true true true true 1 = false := by decide
example : canConsiderMedicalGrant true true false true 0 = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市失业保险条例»
