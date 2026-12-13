import Std

/- 《重庆市地方金融条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
-/

namespace LocalLaw.«重庆市».«本级».«重庆市地方金融条例»

/- 原文
第三十九条　本市在国家有关部门的指导下深化与境外金融市场的互联互通，推动落实西部陆海新通道、中新（重庆）战略性互联互通示范项目、自由贸易试验区以及要素市场化配置综合改革试点、服务业扩大开放综合试点等的金融先行先试政策，推广和拓展跨境金融应用场景，推动境内外资本要素有序流动，形成高水平的内陆金融开放体系。
-/

/- 金融开放行政安排。在国家指导下促进境内外联通，落实所列通道、示范、试验试点金融政策，扩展应用场景与资本有序流动。 -/
def inlandFinancialOpeningGovernance (nationalDepartmentGuidance connectsOverseasMarkets implementsFinancialPilotPolicies expandsCrossBorderUseCases orderlyCapitalFlows developsInlandFinancialOpening : Bool) : Bool :=
  nationalDepartmentGuidance && connectsOverseasMarkets && implementsFinancialPilotPolicies && expandsCrossBorderUseCases && orderlyCapitalFlows && developsInlandFinancialOpening

theorem inlandFinancialOpeningGovernanceIff (nationalDepartmentGuidance connectsOverseasMarkets implementsFinancialPilotPolicies expandsCrossBorderUseCases orderlyCapitalFlows developsInlandFinancialOpening : Bool) :
    inlandFinancialOpeningGovernance nationalDepartmentGuidance connectsOverseasMarkets implementsFinancialPilotPolicies expandsCrossBorderUseCases orderlyCapitalFlows developsInlandFinancialOpening = true ↔ nationalDepartmentGuidance = true ∧ connectsOverseasMarkets = true ∧ implementsFinancialPilotPolicies = true ∧ expandsCrossBorderUseCases = true ∧ orderlyCapitalFlows = true ∧ developsInlandFinancialOpening = true := by
  simp [inlandFinancialOpeningGovernance, Bool.and_eq_true, and_assoc]

example : inlandFinancialOpeningGovernance true true true true true true = true := by decide
example : inlandFinancialOpeningGovernance false true true true true true = false := by decide
example : inlandFinancialOpeningGovernance true false true true true true = false := by decide
example : inlandFinancialOpeningGovernance true true false true true true = false := by decide
example : inlandFinancialOpeningGovernance true true true false true true = false := by decide
example : inlandFinancialOpeningGovernance true true true true false true = false := by decide
example : inlandFinancialOpeningGovernance true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市地方金融条例»
