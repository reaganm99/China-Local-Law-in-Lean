import Std

/- 《新疆维吾尔自治区旅游促进条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区旅游促进条例»

/- 原文
第十一条　自治区人民政府应当按照国民经济和社会发展规划的要求，组织相关部门编制全区文化和旅游发展规划。
州（市、地）、县（市、区）人民政府（行政公署）应当按照国民经济和社会发展规划的要求以及上一级文化和旅游发展规划，组织相关部门编制本行政区域文化和旅游发展规划，并报上一级文化和旅游主管部门备案。
-/

/- 第二款州（市、地）和县（市、区）的规划编制及备案。地方组织相关部门编制规划，兼顾国民经济和社会发展规划与上一级文化和旅游发展规划，并向上一级文化和旅游主管部门备案。 -/
def localTourismPlan (departmentsOrganized economyPlanEdict higherTourismPlan filedWithHigherTourismAuthority : Bool) : Bool :=
  departmentsOrganized && economyPlanEdict && higherTourismPlan && filedWithHigherTourismAuthority

theorem localTourismPlanRequiresFiling (organized economyPlan higherPlan : Bool) :
    localTourismPlan organized economyPlan higherPlan false = false := by
  simp [localTourismPlan]

example : localTourismPlan true true true true = true := by decide
example : localTourismPlan true true true false = false := by decide

/- 原文
第二十一条　县级以上人民政府应当安排旅游发展专项资金，列入年度财政预算。
旅游发展专项资金主要用于文化和旅游发展规划编制、旅游公共服务体系建设与维护、旅游资源保护与开发、旅游产品开发、旅游交流合作、旅游形象推广、智慧旅游、旅游人才引进和培训、重大旅游项目建设及旅游新业态培育等。
-/

/- 第一款旅游发展专项资金及年度预算。县级以上人民政府应安排旅游发展专项资金，并列入年度财政预算。 -/
def tourismFunding (earmarkedFunds annualBudgetEntry : Bool) : Bool :=
  earmarkedFunds && annualBudgetEntry

theorem tourismFundingIncludesAnnualBudget (funds budget : Bool)
    (h : tourismFunding funds budget = true) : funds = true ∧ budget = true := by
  simpa [tourismFunding, Bool.and_eq_true] using h

example : tourismFunding true true = true := by decide
example : tourismFunding true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区旅游促进条例»
