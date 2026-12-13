import Std

/- 《长治市见义勇为人员奖励和保障条例》
长治市人民代表大会常务委员会 · 索引公布日 2024-02-01，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
-/

namespace LocalLaw.«山西省».«长治市».«长治市见义勇为人员奖励和保障条例»

/- 原文
第十一条　申报确认见义勇为人员的，应当自行为发生之日起三年内向见义勇为主管机构提出，见义勇为有连续、持续或者继续状态的，自见义勇为行为终了之日起计算。确有特殊原因逾期申报的，由见义勇为主管机构决定是否受理。
-/

/- 申报期间及逾期处理。行为具有连续、持续或者继续状态时从终了日计算三年，其余从发生日计算。确有特殊原因的逾期申报由主管机构决定是否受理。 -/
inductive FilingRoute where
  | withinDeadline | authorityDecision | lateWithoutSpecialReason
  deriving DecidableEq

def filingRoute (ongoing specialReason : Bool)
    (occurrenceDeadline endDeadline filed : Nat) : FilingRoute :=
  let deadline := if ongoing then endDeadline else occurrenceDeadline
  if filed ≤ deadline then .withinDeadline
  else if specialReason then .authorityDecision
  else .lateWithoutSpecialReason

theorem ongoingActFiledWithinDeadline (specialReason : Bool)
    (occurrenceDeadline endDeadline filed : Nat) (h : filed ≤ endDeadline) :
    filingRoute true specialReason occurrenceDeadline endDeadline filed =
      .withinDeadline := by
  simp [filingRoute, h]

example : filingRoute true false 10 15 15 = .withinDeadline := by decide
example : filingRoute false true 10 15 15 = .authorityDecision := by decide
example : filingRoute false false 10 15 15 = .lateWithoutSpecialReason := by decide

/- 原文
第十九条　表彰、奖励见义勇为人员应当公开进行，将见义勇为人员名单和事迹向社会公布，授予荣誉称号的应当按照规定向社会公示。但见义勇为行为人及其近亲属要求保密或者因其他原因需要保密的除外。
-/

/- 表彰及奖励公开。公开表彰奖励并公布名单、事迹。授予荣誉称号还应按规定公示。有保密请求或其他保密需要时适用例外。 -/
def recognitionDisclosure (requestConfidentiality otherConfidentiality honorTitle : Bool) :
    Bool × Bool :=
  let disclose := !(requestConfidentiality || otherConfidentiality)
  (disclose, disclose && honorTitle)

theorem confidentialityExceptionBlocksPublication (otherConfidentiality honorTitle : Bool) :
    recognitionDisclosure true otherConfidentiality honorTitle = (false, false) := by
  rfl

example : recognitionDisclosure false false true = (true, true) := by decide
example : recognitionDisclosure false false false = (true, false) := by decide
example : recognitionDisclosure false true true = (false, false) := by decide

end LocalLaw.«山西省».«长治市».«长治市见义勇为人员奖励和保障条例»
