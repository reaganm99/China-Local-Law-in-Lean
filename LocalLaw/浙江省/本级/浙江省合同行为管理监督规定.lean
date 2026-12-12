import Std

/- 《浙江省合同行为管理监督规定》
浙江省人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
-/

namespace LocalLaw.«浙江省».«本级».«浙江省合同行为管理监督规定»

/- 原文
第十七条　任何单位和个人不得在知道或者应当知道他人实施前条规定的违法行为的情况下，为其提供证明、执照、印章、账户及其他便利条件。
-/

/- 提供便利的禁止条件。单位或个人知道或者应当知道他人实施第十六条所列违法行为时，不得提供条文所列及其他便利条件。 -/
def prohibitedContractAssistance
    (previousArticleViolation providesFacilities knows shouldKnow : Bool) : Bool :=
  previousArticleViolation && providesFacilities && (knows || shouldKnow)

theorem eitherKnowledgeGroundSuffices (h : knows = true ∨ shouldKnow = true) :
    prohibitedContractAssistance true true knows shouldKnow = true := by
  simpa [prohibitedContractAssistance, Bool.or_eq_true] using h

example : prohibitedContractAssistance true true false true = true := by decide
example : prohibitedContractAssistance true true true false = true := by decide
example : prohibitedContractAssistance true true false false = false := by decide
example : prohibitedContractAssistance false true true true = false := by decide

/- 原文
第十九条　市场监督管理部门和其他有关行政主管部门在各自职权范围内查处利用合同违法行为，可以依法行使下列职权：
（一）询问有关当事人、证明人；
（二）查阅、复制有关的合同、发票、账册、凭证、业务函电和其他有关资料；
（三）检查与违法行为有关的场所、财物；
（四）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存；
（五）法律、行政法规规定的其他职权。
-/

/- 第四项。主管部门在职权范围内依法查处利用合同违法行为，证据可能灭失或以后难以取得时可以依法先行登记保存。 -/
def mayPreserveContractEvidence (withinAuthority lawfulProcess
    evidenceMayBeLost evidenceDifficultToObtainLater : Bool) : Bool :=
  withinAuthority && lawfulProcess && (evidenceMayBeLost || evidenceDifficultToObtainLater)

theorem eitherEvidenceRiskSuffices
    (risk : evidenceMayBeLost = true ∨ evidenceDifficultToObtainLater = true) :
    mayPreserveContractEvidence true true evidenceMayBeLost evidenceDifficultToObtainLater = true := by
  simpa [mayPreserveContractEvidence, Bool.or_eq_true] using risk

example : mayPreserveContractEvidence true true false true = true := by decide
example : mayPreserveContractEvidence true true true false = true := by decide
example : mayPreserveContractEvidence true true false false = false := by decide
example : mayPreserveContractEvidence false true true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省合同行为管理监督规定»
