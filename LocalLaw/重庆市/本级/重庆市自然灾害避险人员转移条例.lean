import Std

/- 《重庆市自然灾害避险人员转移条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
-/

namespace LocalLaw.«重庆市».«本级».«重庆市自然灾害避险人员转移条例»

/- 原文
第三条　自然灾害避险人员转移工作坚持中国共产党的领导，坚持人民至上、生命至上，遵循统一指挥、分级负责、属地管理、社会参与的原则，实行主动避让、预防避让、紧急避让，做到应转必转、应转尽转、应转早转，最大限度保护人民群众生命安全。
-/

/- 避险人员转移。转移工作坚持党的领导、人民至上和生命至上，遵循统一指挥、分级负责、属地管理和社会参与，实行主动、预防和紧急三类避让，落实应转必转、尽转、早转，最大限度保护生命安全。 -/
def disasterTransferPrinciples (partyLeadership peopleFirst lifeFirst unifiedCommand tieredResponsibility territorialManagement socialParticipation proactiveAvoidance preventiveAvoidance emergencyAvoidance allRequiredTransfers fullTransfers earlyTransfers maximalProtectionOfLife : Bool) : Bool :=
  partyLeadership && peopleFirst && lifeFirst && unifiedCommand && tieredResponsibility && territorialManagement && socialParticipation && proactiveAvoidance && preventiveAvoidance && emergencyAvoidance && allRequiredTransfers && fullTransfers && earlyTransfers && maximalProtectionOfLife

theorem disasterTransferPrinciplesIff (partyLeadership peopleFirst lifeFirst unifiedCommand tieredResponsibility territorialManagement socialParticipation proactiveAvoidance preventiveAvoidance emergencyAvoidance allRequiredTransfers fullTransfers earlyTransfers maximalProtectionOfLife : Bool) :
    disasterTransferPrinciples partyLeadership peopleFirst lifeFirst unifiedCommand tieredResponsibility territorialManagement socialParticipation proactiveAvoidance preventiveAvoidance emergencyAvoidance allRequiredTransfers fullTransfers earlyTransfers maximalProtectionOfLife = true ↔ partyLeadership = true ∧ peopleFirst = true ∧ lifeFirst = true ∧ unifiedCommand = true ∧ tieredResponsibility = true ∧ territorialManagement = true ∧ socialParticipation = true ∧ proactiveAvoidance = true ∧ preventiveAvoidance = true ∧ emergencyAvoidance = true ∧ allRequiredTransfers = true ∧ fullTransfers = true ∧ earlyTransfers = true ∧ maximalProtectionOfLife = true := by
  simp [disasterTransferPrinciples, Bool.and_eq_true, and_assoc]

example : disasterTransferPrinciples true true true true true true true true true true true true true true = true := by decide
example : disasterTransferPrinciples false true true true true true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true false true true true true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true false true true true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true false true true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true false true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true false true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true false true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true false true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true false true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true false true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true true false true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true true true false true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true true true true false true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市自然灾害避险人员转移条例»
