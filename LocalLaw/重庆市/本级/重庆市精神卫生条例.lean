import Std

/- 《重庆市精神卫生条例》
重庆市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
-/

namespace LocalLaw.«重庆市».«本级».«重庆市精神卫生条例»

/- 原文
第四十二条　本市根据严重精神障碍患者危险性评估、社会功能状况、精神症状评估、自知力判断，以及患者是否存在药物不良反应或者躯体疾病情况开展分级管理。
-/

/- 分级管理考量的行政范围。分级管理综合考虑条文所列评估及健康因素。仅核对事项是否纳入，不复现临床评估。 -/
def mentalHealthTierGovernance (coveredSevereMentalDisorder riskAssessmentConsidered socialFunctionConsidered psychiatricSymptomsConsidered insightConsidered adverseReactionsAndPhysicalHealthConsidered : Bool) : Bool :=
  coveredSevereMentalDisorder && riskAssessmentConsidered && socialFunctionConsidered && psychiatricSymptomsConsidered && insightConsidered && adverseReactionsAndPhysicalHealthConsidered

theorem mentalHealthTierGovernanceIff (coveredSevereMentalDisorder riskAssessmentConsidered socialFunctionConsidered psychiatricSymptomsConsidered insightConsidered adverseReactionsAndPhysicalHealthConsidered : Bool) :
    mentalHealthTierGovernance coveredSevereMentalDisorder riskAssessmentConsidered socialFunctionConsidered psychiatricSymptomsConsidered insightConsidered adverseReactionsAndPhysicalHealthConsidered = true ↔ coveredSevereMentalDisorder = true ∧ riskAssessmentConsidered = true ∧ socialFunctionConsidered = true ∧ psychiatricSymptomsConsidered = true ∧ insightConsidered = true ∧ adverseReactionsAndPhysicalHealthConsidered = true := by
  simp [mentalHealthTierGovernance, Bool.and_eq_true, and_assoc]

example : mentalHealthTierGovernance true true true true true true = true := by decide
example : mentalHealthTierGovernance false true true true true true = false := by decide
example : mentalHealthTierGovernance true false true true true true = false := by decide
example : mentalHealthTierGovernance true true false true true true = false := by decide
example : mentalHealthTierGovernance true true true false true true = false := by decide
example : mentalHealthTierGovernance true true true true false true = false := by decide
example : mentalHealthTierGovernance true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市精神卫生条例»
