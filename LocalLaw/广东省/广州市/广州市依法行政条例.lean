import Std

/- 《广州市依法行政条例》
广州市人民代表大会常务委员会 · 索引公布日 2022-08-13，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
-/

namespace LocalLaw.«广东省».«广州市».«广州市依法行政条例»

/- 原文
第六条　依法行政工作实行行政首长负责制，行政首长是本行政区域或者本部门依法行政工作的第一责任人。
-/

/- 第一责任人。行政首长对本行政区域或本部门的依法行政工作负第一责任。 -/
def chiefFirstResponsibilityRule (administrativeChief ownTerritory ownDepartment : Bool) : Bool := administrativeChief && (ownTerritory || ownDepartment)

theorem chiefFirstResponsibility (administrativeChief ownTerritory ownDepartment : Bool) : chiefFirstResponsibilityRule administrativeChief ownTerritory ownDepartment = true ↔ administrativeChief = true ∧ (ownTerritory = true ∨ ownDepartment = true) := by
  simp [chiefFirstResponsibilityRule, Bool.and_eq_true, Bool.or_eq_true]

example : chiefFirstResponsibilityRule true false true = true := by decide
example : chiefFirstResponsibilityRule true false false = false := by decide

/- 原文
第三十三条　市、区人民政府行政管理部门、镇人民政府、街道办事处以及法律法规授权的组织的重大行政决策的作出和调整程序，参照本条例有关市、区人民政府重大行政决策的规定执行，法定程序包括公众参与、专家论证、风险评估、合法性审查和集体讨论决定等环节。
-/

/- 重大行政决策程序。指定主体作出或调整重大行政决策时，参照市区政府的相关规定，程序包括所列五个环节。 -/
def majorDecisionProcedureRule (coveredBody majorDecisionMadeOrAdjusted referenceApplied publicParticipation expertDeliberation riskAssessment legalityReview collectiveDecision : Bool) : Bool := coveredBody && majorDecisionMadeOrAdjusted && referenceApplied && publicParticipation && expertDeliberation && riskAssessment && legalityReview && collectiveDecision

theorem majorDecisionProcedure (coveredBody majorDecisionMadeOrAdjusted referenceApplied publicParticipation expertDeliberation riskAssessment legalityReview collectiveDecision : Bool) : majorDecisionProcedureRule coveredBody majorDecisionMadeOrAdjusted referenceApplied publicParticipation expertDeliberation riskAssessment legalityReview collectiveDecision = true ↔ coveredBody = true ∧ majorDecisionMadeOrAdjusted = true ∧ referenceApplied = true ∧ publicParticipation = true ∧ expertDeliberation = true ∧ riskAssessment = true ∧ legalityReview = true ∧ collectiveDecision = true := by
  simp [majorDecisionProcedureRule, Bool.and_eq_true, and_assoc]

example : majorDecisionProcedureRule true true true true true true true true = true := by decide
example : majorDecisionProcedureRule true true true true true true true false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市依法行政条例»
