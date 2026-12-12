import Std

/- 《新疆维吾尔自治区中医药条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区中医药条例»

/- 原文
第四十六条　县级以上人民政府应当健全中医药管理机构，配备专门的中医药管理人员，建立中医药工作协调机制。将中医药工作纳入政府绩效考核内容，督促有关部门履行发展中医药的职责。
-/

/- 县级以上人民政府的中医药行政管理。健全管理机构、配备专职管理人员、建立工作协调机制，并纳入政府绩效考核。 -/
def administrativeMeasures (institution dedicatedStaff coordination performanceReview : Bool) :
    Bool :=
  institution && (dedicatedStaff && (coordination && performanceReview))

theorem administrativeMeasuresRequireAll (institution staff coordination review : Bool) :
    administrativeMeasures institution staff coordination review = true ↔
      institution = true ∧ staff = true ∧ coordination = true ∧ review = true := by
  simp [administrativeMeasures]

example : administrativeMeasures true true true true = true := rfl
example : administrativeMeasures true true false true = false := rfl

/- 原文
第四十七条　县级以上人民政府应当加大中医药事业的经费投入，将中医药事业发展经费纳入本级财政预算，加大对中医药服务能力、产业发展、人才培养、科学技术研究和文化传播的支持力度。
县级以上人民政府应当发挥政府产业基金的引导作用，鼓励社会资本设立中医药产业投资基金。
-/

/- 县级以上人民政府的经费投入和财政预算。加大中医药事业经费投入，并将事业发展经费纳入本级财政预算。 -/
def fundingMeasures (increasedFunding inOwnBudget : Bool) : Bool :=
  increasedFunding && inOwnBudget

theorem fundingMeasuresRequireBoth (increase budget : Bool) :
    fundingMeasures increase budget = true ↔ increase = true ∧ budget = true := by
  simp [fundingMeasures]

example : fundingMeasures true true = true := rfl
example : fundingMeasures false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区中医药条例»
