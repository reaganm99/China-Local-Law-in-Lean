import Std

/- 《宁夏回族自治区湿地保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-05-30
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区湿地保护条例»

/- 原文
第六条　县级以上人民政府应当将湿地保护纳入国民经济和社会发展规划，并将开展湿地保护修复工作所需经费按照事权划分原则列入预算。
-/

/- 湿地保护规划与预算。县级以上政府须将湿地保护纳入发展规划，并按照事权划分将保护修复经费列入预算。 -/
def wetlandPlanningBudget (countyOrAbove inPlan budgetByResponsibility : Bool) : Bool :=
  !countyOrAbove || (inPlan && budgetByResponsibility)

theorem wetlandPlanningBudgetNeedsBoth (inPlan budgetByResponsibility : Bool) :
    wetlandPlanningBudget true inPlan budgetByResponsibility = true ↔
      inPlan = true ∧ budgetByResponsibility = true := by
  cases inPlan <;> cases budgetByResponsibility <;> decide

example : wetlandPlanningBudget true true true = true := by decide
example : wetlandPlanningBudget true true false = false := by decide

/- 原文
第二十八条　因保护湿地给湿地所有者或者经营者合法权益造成损失的，应当按照有关规定予以补偿。
-/

/- 湿地保护补偿。保护湿地造成湿地所有者或者经营者合法权益损失的，应按照有关规定补偿。 -/
def wetlandCompensation (owner operator protectionCausedLawfulLoss : Bool) : Bool :=
  (owner || operator) && protectionCausedLawfulLoss

theorem compensationNeedsQualifyingLoss (owner operator : Bool) :
    wetlandCompensation owner operator false = false := by
  simp [wetlandCompensation]

example : wetlandCompensation false true true = true := by decide
example : wetlandCompensation true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区湿地保护条例»
