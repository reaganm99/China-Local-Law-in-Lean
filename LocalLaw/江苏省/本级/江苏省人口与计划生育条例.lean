import Std

/- 《江苏省人口与计划生育条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
-/

namespace LocalLaw.«江苏省».«本级».«江苏省人口与计划生育条例»

/- 原文
第十八条　地方各级人民政府应当按照国家规定将人口与计划生育经费纳入财政预算，保障人口与计划生育工作必要的经费；对经济欠发达地区经费投入给予重点扶持。
各级财政、审计部门应当对人口与计划生育经费的使用情况进行监督、检查。
-/

/- 第一款。地方各级人民政府应按国家规定纳入财政预算并保障必要经费，对经济欠发达地区还须重点扶持。 -/
def PopulationBudgetRule
    (underdeveloped budgetedAccordingToRules necessaryFunds prioritySupport : Bool) : Prop :=
  budgetedAccordingToRules = true ∧ necessaryFunds = true ∧
    (underdeveloped = true → prioritySupport = true)

theorem underdeveloped_area_requires_budget_funding_and_support
    (budgetedAccordingToRules necessaryFunds prioritySupport : Bool)
    (compliant : PopulationBudgetRule true budgetedAccordingToRules necessaryFunds prioritySupport) :
    budgetedAccordingToRules = true ∧ necessaryFunds = true ∧ prioritySupport = true :=
  ⟨compliant.1, compliant.2.1, compliant.2.2 rfl⟩

example : PopulationBudgetRule false true true false := by
  unfold PopulationBudgetRule
  decide

example : ¬ PopulationBudgetRule true true true false := by
  unfold PopulationBudgetRule
  decide

/- 原文
第三十一条　持《独生子女父母光荣证》者，从领证之年起至子女十四周岁止，每年各领取二十元以上的独生子女父母奖励金，或者在领证时按照上述标准一次性领取独生子女父母奖励金。奖励金的具体标准由设区的市人民政府规定。
独生子女父母奖励金的领取，按照以下规定执行：
（一）机关、团体、企业事业单位人员由其所在单位支付；
（二）农村居民由乡（镇）财政支付，县（市、区）财政给予适当补助；
（三）其他人员由其户籍所在地的县（市、区）财政支付。
-/

/- 第一款按年领取的法定最低条件。持证人从领证之年起至子女十四周岁止按年领取奖励金，每人每年至少二十元，具体标准另由设区的市人民政府规定。 -/
def AnnualParentAwardFloor
    (holdsCertificate withinPaymentPeriod : Bool) (yuanPerParent : Nat) : Prop :=
  holdsCertificate = true ∧ withinPaymentPeriod = true ∧ 20 ≤ yuanPerParent

theorem annual_parent_award_has_twenty_yuan_floor
    (holdsCertificate withinPaymentPeriod : Bool) (yuanPerParent : Nat)
    (compliant : AnnualParentAwardFloor holdsCertificate withinPaymentPeriod yuanPerParent) :
    20 ≤ yuanPerParent :=
  compliant.2.2

example : AnnualParentAwardFloor true true 20 := by
  unfold AnnualParentAwardFloor
  decide

example : ¬ AnnualParentAwardFloor true true 19 := by
  unfold AnnualParentAwardFloor
  decide

example : ¬ AnnualParentAwardFloor true false 20 := by
  unfold AnnualParentAwardFloor
  decide

end LocalLaw.«江苏省».«本级».«江苏省人口与计划生育条例»
