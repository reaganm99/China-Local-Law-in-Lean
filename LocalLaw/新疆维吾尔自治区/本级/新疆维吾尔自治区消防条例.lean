import Std

/- 《新疆维吾尔自治区消防条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区消防条例»

/- 原文
第四条　各级人民政府负责本行政区域内的消防工作，将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应。
县级以上人民政府应当将消防业务经费和公共消防设施建设经费列入本级财政预算，并根据消防工作发展需要逐步增加投入。
-/

/- 第二款的本级财政预算。县级以上人民政府应同时将消防业务和公共消防设施建设两类经费列入本级财政预算。 -/
def fireBudgetSatisfied (countyOrAbove operationsIncluded constructionIncluded : Bool) : Bool :=
  !countyOrAbove || (operationsIncluded && constructionIncluded)

theorem missingBudgetItemFails (operationsIncluded constructionIncluded : Bool)
    (missing : operationsIncluded = false ∨ constructionIncluded = false) :
    fireBudgetSatisfied true operationsIncluded constructionIncluded = false := by
  rcases missing with h | h <;> simp [fireBudgetSatisfied, h]

example : fireBudgetSatisfied true true true = true := by decide
example : fireBudgetSatisfied true true false = false := by decide

/- 原文
第六十七条　县级以上人民政府对因参加火灾扑救、应急救援和处置突发事件受伤、致残或者死亡的人员，应当按照国家有关规定给予医疗、抚恤；符合烈士条件的，按照国务院《烈士褒扬条例》的规定执行。
-/

/- 第一分句的医疗、抚恤适用条件。参加火灾扑救、应急救援或突发事件处置并因此受伤、致残或死亡的，由县级以上人民政府按国家有关规定给予医疗、抚恤。 -/
def fireReliefApplies (firefighting emergencyRescue incidentResponse
    injuredFromActivity disabledFromActivity diedFromActivity : Bool) : Bool :=
  (firefighting || emergencyRescue || incidentResponse) &&
    (injuredFromActivity || disabledFromActivity || diedFromActivity)

theorem disabilityOrDeathSatisfiesOutcome (disabled died : Bool)
    (outcome : disabled = true ∨ died = true) :
    fireReliefApplies false true false false disabled died = true := by
  rcases outcome with h | h <;> simp [fireReliefApplies, h]

example : fireReliefApplies false false true false true false = true := by decide
example : fireReliefApplies true false false false false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区消防条例»
