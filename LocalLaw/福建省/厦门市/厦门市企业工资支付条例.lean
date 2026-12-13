import Std

/- 《厦门市企业工资支付条例》
厦门市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128037d53452f
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市企业工资支付条例»

/- 原文
第十条　实行非全日制工作的劳动者，小时工资由用人单位与劳动者协商确定，但不得低于本市当年度非全日制用工小时最低工资标准。
-/

/- 非全日制小时工资。协商确定的小时工资不得低于当年度本市非全日制用工小时最低工资标准 -/
def PartTimeHourlyWageMeetsArticle (agreed : Bool) (wage hourlyFloor : Nat) : Prop :=
  agreed = true ∧ hourlyFloor ≤ wage

theorem agreedWageBelowFloorFails (agreed : Bool) (wage hourlyFloor : Nat)
    (belowFloor : wage < hourlyFloor) :
    ¬ PartTimeHourlyWageMeetsArticle agreed wage hourlyFloor := by
  intro compliant
  exact Nat.not_lt_of_ge compliant.2 belowFloor

example : PartTimeHourlyWageMeetsArticle true 25 25 := by
  unfold PartTimeHourlyWageMeetsArticle
  decide

example : ¬ PartTimeHourlyWageMeetsArticle true 24 25 := by
  unfold PartTimeHourlyWageMeetsArticle
  decide

/- 原文
第二十七条　用人单位可以从劳动者的工资中扣除下列费用：
（一）用人单位与劳动者协商一致并形成书面协议或者劳动合同中约定可以从工资中扣除的费用；
（二）劳动者造成用人单位经济损失的赔偿费用，但每月扣除的部分不得超过劳动者当月工资的百分之二十，且扣除后的余额不得低于本市当年度最低工资标准。
-/

/- 第二项经济损失赔偿扣款。劳动者造成用人单位经济损失的赔偿费用可从工资扣除，月扣款不超过当月工资的百分之二十，扣后余额不低于当年度本市最低工资标准 -/
def LossDeductionMeetsLimits
    (workerCausedEmployerLoss : Bool) (wage deduction wageFloor : Nat) : Prop :=
  workerCausedEmployerLoss = true ∧ 5 * deduction ≤ wage ∧
    deduction + wageFloor ≤ wage

theorem deductionFailsIfBalanceBelowFloor (workerCausedEmployerLoss : Bool)
    (wage deduction wageFloor : Nat) (insufficient : wage < deduction + wageFloor) :
    ¬ LossDeductionMeetsLimits workerCausedEmployerLoss wage deduction wageFloor := by
  intro compliant
  exact Nat.not_lt_of_ge compliant.2.2 insufficient

example : LossDeductionMeetsLimits true 3000 600 2400 := by
  unfold LossDeductionMeetsLimits
  decide

example : ¬ LossDeductionMeetsLimits true 3000 600 2401 := by
  unfold LossDeductionMeetsLimits
  decide

example : ¬ LossDeductionMeetsLimits true 3000 601 2399 := by
  unfold LossDeductionMeetsLimits
  decide

/- 原文
第三十六条　建筑企业因被拖欠工程款导致拖欠劳动者工资的，所追回的被拖欠工程款，除法律另有规定外应当优先用于支付拖欠的劳动者工资。
-/

/- 建筑企业追回的拖欠工程款。工程款拖欠导致建筑企业欠薪时，追回的工程款应优先偿还欠薪，法律另有规定的除外 -/
def RequiresPriorityWagePayment
    (constructionEnterprise causallyLinkedArrears recovered legalException : Bool) : Prop :=
  constructionEnterprise = true ∧ causallyLinkedArrears = true ∧
    recovered = true ∧ legalException = false

theorem statutoryExceptionDisplacesWagePriority
    (constructionEnterprise causallyLinkedArrears recovered legalException : Bool)
    (exceptionApplies : legalException = true) :
    ¬ RequiresPriorityWagePayment constructionEnterprise causallyLinkedArrears
      recovered legalException := by
  intro obligation
  have noException := obligation.2.2.2
  rw [exceptionApplies] at noException
  cases noException

example : RequiresPriorityWagePayment true true true false := by
  unfold RequiresPriorityWagePayment
  decide

example : ¬ RequiresPriorityWagePayment true true true true := by
  unfold RequiresPriorityWagePayment
  decide

end LocalLaw.«福建省».«厦门市».«厦门市企业工资支付条例»
