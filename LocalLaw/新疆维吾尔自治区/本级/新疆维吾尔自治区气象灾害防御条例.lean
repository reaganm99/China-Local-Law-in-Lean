import Std

/- 《新疆维吾尔自治区气象灾害防御条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-11-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区气象灾害防御条例»

/- 原文
第四条　县级以上人民政府应当加强对气象灾害防御工作的组织协调，建立健全以气象灾害预警为先导的部门应急联动机制和社会响应机制，将气象灾害防御纳入本级国民经济和社会发展规划以及政府绩效考核，所需经费列入本级财政预算。
-/

/- 组织协调、发展规划与财政预算。县级以上人民政府须将气象灾害防御纳入本级发展规划、绩效考核及财政预算。 -/
def planningAndBudgetComplete (inDevelopmentPlan inPerformanceReview inBudget : Bool) : Bool :=
  inDevelopmentPlan && inPerformanceReview && inBudget

theorem budget_required_even_with_planning (plan review : Bool) :
    planningAndBudgetComplete plan review false = false := by
  cases plan <;> cases review <;> decide

example : planningAndBudgetComplete true true true = true := by decide
example : planningAndBudgetComplete true true false = false := by decide

/- 原文
第十条　鼓励保险机构提供天气指数保险、巨灾保险等产品和服务，提高全社会抵御气象灾害风险能力。鼓励公民、法人和其他组织通过保险等方式减少气象灾害造成的损失。
气象主管机构应当为保险机构发展天气指数保险、巨灾保险等提供必要的技术支持。
-/

/- 保险机构产品服务的支持义务。气象主管机构应当为保险机构发展天气指数保险、巨灾保险等提供必要技术支持。 -/
def listedInsuranceSupportRequired
    (isInsurer developsWeatherIndex developsCatastrophe : Bool) : Bool :=
  isInsurer && (developsWeatherIndex || developsCatastrophe)

theorem catastrophe_insurance_triggers_support (developsWeatherIndex : Bool) :
    listedInsuranceSupportRequired true developsWeatherIndex true = true := by
  cases developsWeatherIndex <;> decide

example : listedInsuranceSupportRequired true true false = true := by decide
example : listedInsuranceSupportRequired false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区气象灾害防御条例»
