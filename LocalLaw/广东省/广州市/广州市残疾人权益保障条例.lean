import Std

/- 《广州市残疾人权益保障条例》
广州市人民代表大会常务委员会 · 索引公布日 2020-08-20，施行日 2020-08-20
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
-/

namespace LocalLaw.«广东省».«广州市».«广州市残疾人权益保障条例»

/- 原文
第十四条　残疾人在政府举办的残疾人康复服务机构进行康复医疗和康复训练的，按照有关规定减免费用，其中贫困家庭的残疾儿童在政府举办的残疾人康复服务机构接受康复训练的，免交康复训练费。
-/

/- 康复服务费用待遇。政府办康复机构的康复医疗及训练按规定减免；贫困家庭残疾儿童的康复训练费免交。 -/
inductive RehabilitationFee where
  | medical | training | other
inductive RehabilitationFeeTreatment where
  | waiver | reductionUnderRules | outsideScope
  deriving DecidableEq
def rehabilitationFeeTreatment (disabled governmentInstitution poorHousehold child : Bool)
    (fee : RehabilitationFee) : RehabilitationFeeTreatment :=
  if disabled && governmentInstitution then
    match fee with
    | .training => if poorHousehold && child then .waiver else .reductionUnderRules
    | .medical => .reductionUnderRules
    | .other => .outsideScope
  else .outsideScope
theorem qualifyingChildTrainingFeeWaiver :
    rehabilitationFeeTreatment true true true true .training = .waiver := by decide
example : rehabilitationFeeTreatment true true true true .medical = .reductionUnderRules := by decide
example : rehabilitationFeeTreatment true false true true .training ≠ .waiver := by decide

/- 原文
第十七条　未经残疾人本人或者其监护人同意，任何单位和个人不得披露、传播残疾人的医疗资料、康复资料或者其他个人隐私，但法律另有规定的除外。
-/

/- 隐私披露和传播。披露传播所列个人资料须有本人或监护人同意，法律另有规定的除外。 -/
def disabilityPrivacyDisclosureBanned (coveredDisclosure subjectConsented guardianConsented statutoryException : Bool) : Bool :=
  coveredDisclosure && !(subjectConsented || guardianConsented || statutoryException)
theorem disabilityPrivacyRuleIff (subjectConsented guardianConsented statutoryException : Bool) :
    disabilityPrivacyDisclosureBanned true subjectConsented guardianConsented statutoryException = true ↔
    subjectConsented = false ∧ guardianConsented = false ∧ statutoryException = false := by
  cases subjectConsented <;> cases guardianConsented <;> cases statutoryException <;> decide
example : disabilityPrivacyDisclosureBanned true false false false = true := by decide
example : disabilityPrivacyDisclosureBanned true false true false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市残疾人权益保障条例»
