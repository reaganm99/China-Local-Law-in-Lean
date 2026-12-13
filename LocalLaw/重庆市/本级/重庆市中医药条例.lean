import Std

/- 《重庆市中医药条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
-/

namespace LocalLaw.«重庆市».«本级».«重庆市中医药条例»

/- 原文
第四十二条　中医药高等院校（系）应当加强对临床教学基地的管理，强化临床教学职能，其附属医院应当设立覆盖主要临床科室的教学门诊和教学病床。
中医医院根据院校双方协议挂牌成为高等院校附属中医医院，应当征求市中医药主管部门和市教育行政部门意见。
-/

/- 第二款。中医医院根据院校双方协议挂牌成为高等院校附属中医医院时，须征求市中医药主管部门和市教育行政部门意见。 -/
def affiliationConsultationSatisfied (affiliationByAgreement consultedMedicine
    consultedEducation : Bool) : Bool :=
  !affiliationByAgreement || (consultedMedicine && consultedEducation)

theorem affiliationConsultationRequiresBoth (consultedMedicine consultedEducation : Bool)
    (h : affiliationConsultationSatisfied true consultedMedicine consultedEducation = true) :
    consultedMedicine = true ∧ consultedEducation = true := by
  simpa [affiliationConsultationSatisfied, Bool.and_eq_true] using h

example : affiliationConsultationSatisfied true true true = true := by decide
example : affiliationConsultationSatisfied true true false = false := by decide
example : affiliationConsultationSatisfied true false true = false := by decide

/- 原文
第五十一条　市、区县（自治县）人民政府应当将中医药事业发展经费纳入本级财政预算，建立完善社会多元投入机制，承担公立中医医院的办医主体责任，落实对公立中医医院基本建设、设备购置、重点学科专科发展、人才培养等的政府投入，为中医药事业发展提供政策支持和条件保障。
市、区县（自治县）人民政府及其有关部门制定基本医疗保险支付政策、药物政策等医药卫生政策，应当有中医药主管部门参加，并征求中医药专家和中医医疗机构的意见。
-/

/- 第一款中预算和投入机制义务。市及区县（自治县）人民政府均应将中医药事业发展经费纳入本级预算，并建立完善社会多元投入机制。 -/
inductive GovernmentLevel where
  | municipality | districtOrCounty | other

def developmentFundingDutiesSatisfied (level : GovernmentLevel)
    (inOwnBudget diversifiedInvestmentMechanism : Bool) : Bool :=
  match level with
  | .municipality | .districtOrCounty => inOwnBudget && diversifiedInvestmentMechanism
  | .other => true

theorem localBudgetAloneInsufficient :
    developmentFundingDutiesSatisfied .municipality true false = false ∧
    developmentFundingDutiesSatisfied .districtOrCounty true false = false := by decide

example : developmentFundingDutiesSatisfied .districtOrCounty true true = true := by decide
example : developmentFundingDutiesSatisfied .municipality false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市中医药条例»
