import Std

/- 《南通市优化营商环境条例》
南通市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
-/

namespace LocalLaw.«江苏省».«南通市».«南通市优化营商环境条例»

/- 原文
第三十一条　在全市省级以上开发区和其他有条件的区域实行区域评估，对区域压覆重要矿产资源、地质灾害危险性、环境影响评价、文物资源、地震安全性、气候可行性等事项进行统一评估。区域评估的费用不得由市场主体承担。已经完成区域评估的，应当公布评估结果，不再对区域内的市场主体提出单独评估要求。法律、法规另有规定的除外。
探索产业园区入园建设项目环境影响评价等事项改革，简化建设项目编制内容，避免重复评价，缩短审批时间，提高审批效能。
-/

/- 区域评估完成后的单独评估要求。对区域内的市场主体，区域评估完成后，除法律、法规另有规定外，不再提出单独评估要求 -/
def individualAssessmentViolation
    (completed insideArea legalException individualRequired : Bool) : Bool :=
  completed && insideArea && !legalException && individualRequired

theorem individualAssessmentRestriction (completed insideArea legalException individualRequired : Bool) :
    individualAssessmentViolation completed insideArea legalException individualRequired = true ↔
      completed = true ∧ insideArea = true ∧ legalException = false ∧ individualRequired = true := by
  simp [individualAssessmentViolation, and_assoc]

example : individualAssessmentViolation true true false true = true := by decide
example : individualAssessmentViolation true true true true = false := by decide
example : individualAssessmentViolation false true false true = false := by decide

/- 原文
第五十七条　实行行政备案规范化、法治化。行政备案应当纳入政务服务中心集中办理，实行网上可办、一网通办。对行政备案事项，不得规定经行政机关审查同意，企业和群众方可从事相关特定活动。
-/

/- 行政备案事项办理与审查同意限制。行政备案事项集中纳入政务服务中心，实行网上可办和一网通办，不得规定经营活动须经行政机关审查同意 -/
def filingProcedureComplies
    (centralized onlineAvailable oneNetwork priorAdministrativeApproval : Bool) : Bool :=
  centralized && onlineAvailable && oneNetwork && !priorAdministrativeApproval

theorem priorApprovalDefeatsFilingCompliance (centralized onlineAvailable oneNetwork : Bool) :
    filingProcedureComplies centralized onlineAvailable oneNetwork true = false := by
  simp [filingProcedureComplies]

example : filingProcedureComplies true true true false = true := by decide
example : filingProcedureComplies true true true true = false := by decide
example : filingProcedureComplies true true false false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市优化营商环境条例»
