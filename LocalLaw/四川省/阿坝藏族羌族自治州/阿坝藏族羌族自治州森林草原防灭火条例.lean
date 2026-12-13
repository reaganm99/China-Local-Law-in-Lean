import Std

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
阿坝藏族羌族自治州人民代表大会常务委员会 · 索引公布日 2021-01-29，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州森林草原防灭火条例»

/- 原文
第五条　自治州、县（市）人民政府应当将森林草原防灭火基础设施建设纳入国民经济和社会发展规划及年度工作计划，将森林草原火灾预防、扑救、装备和队伍建设等防灭火经费列入本级预算。
-/

/- 自治州、县（市）人民政府的规划和预算义务。基础设施建设应列入发展规划和年度工作计划，防灭火经费应列入本级预算 -/
def planningAndBudget (developmentPlan annualPlan ownBudget : Bool) : Bool :=
  developmentPlan && annualPlan && ownBudget

theorem missingAnnualPlan (developmentPlan ownBudget : Bool) :
    planningAndBudget developmentPlan false ownBudget = false := by
  cases developmentPlan <;> rfl

example : planningAndBudget true true true = true := by decide
example : planningAndBudget true true false = false := by decide

/- 原文
第七条　自治州、县（市）人大常委会应当加强同级人民政府森林草原防灭火工作监督。乡（镇）人民政府应当每年向乡（镇）人民代表大会报告森林草原防灭火工作情况。
-/

/- 乡（镇）人民政府年度报告。每年向乡（镇）人民代表大会报告工作情况 -/
def annualTownshipReport (everyYear toTownshipCongress : Bool) : Bool :=
  everyYear && toTownshipCongress

theorem incorrectReportRecipient (everyYear : Bool) :
    annualTownshipReport everyYear false = false := by
  cases everyYear <;> rfl

example : annualTownshipReport true true = true := by decide
example : annualTownshipReport false true = false := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州森林草原防灭火条例»


/- 《阿坝藏族羌族自治州森林草原防灭火条例》
阿坝藏族羌族自治州人民代表大会常务委员会 · 索引公布日 2021-01-29，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州森林草原防灭火条例».Extra3

/- 原文
第三条　森林草原防灭火工作坚持人民至上、生命至上，预防为主、防灭结合、科学扑救、安全第一的方针，坚持政府领导、部门协作、分级负责、分级响应、属地管理、社会参与的原则。
-/

/- 森林草原防灭火的治理原则。政府领导、部门协作、分级负责响应、属地管理和社会参与 -/
def abaFireAdministrationPrinciples
    (governmentLeadership collaboration tieredDuties territorialManagement socialParticipation : Bool) : Bool :=
  governmentLeadership && collaboration && tieredDuties && territorialManagement && socialParticipation

theorem abaFireAdministrationPrinciplesBoundary :
    abaFireAdministrationPrinciples true true true false true = false := by decide

example : abaFireAdministrationPrinciples true true true true true = true := by decide
example : abaFireAdministrationPrinciples true true true true false = false := by decide

/- 原文
第十七条　每年11月为森林草原防火宣传月，防火期内每月第二周为森林草原防火宣传周，每年11月9日为森林草原防火宣传日。
-/

/- 防火宣传的月份日期及周次。十一月为宣传月，十一月九日为宣传日，防火期每月第二周为宣传周 -/
def abaFirePublicityWeek (duringFirePeriod : Bool) (weekOfMonth : Nat) : Bool :=
  duringFirePeriod && decide (weekOfMonth = 2)

def abaFirePublicityMonth (month : Nat) : Bool := decide (month = 11)

def abaFirePublicityDay (month day : Nat) : Bool := decide (month = 11 ∧ day = 9)

theorem abaFirePublicityWeekBoundary :
    abaFirePublicityWeek true 2 = true ∧ abaFirePublicityWeek true 3 = false := by decide

example : abaFirePublicityDay 11 9 = true := by decide
example : abaFirePublicityWeek false 2 = false := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州森林草原防灭火条例».Extra3
