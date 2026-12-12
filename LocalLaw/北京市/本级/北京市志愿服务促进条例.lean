import Std

/-
《北京市志愿服务促进条例》 · 2007年9月14日通过，2020年12月25日修订，2021年3月1日起施行
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
-/

namespace LocalLaw.«北京市».«北京市志愿服务促进条例»

/- 原文 · 第十八条（全条，书面协议触发条件）
第十八条　开展志愿服务活动，志愿者、志愿服务组织、志愿服务对象之间应当通过当面协商、电子数据交换等方式达成协议，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等，明确当事人的权利和义务。有下列情形之一的，应当签订书面协议：

（一）志愿服务活动对人身安全、身心健康有较高风险的；

（二）志愿服务期限在一个月以上的；

（三）为大型社会活动提供志愿服务的；

（四）组织志愿者在本市行政区域外开展志愿服务活动的；

（五）境外人员在本市行政区域内参加志愿服务组织开展的志愿服务活动的；

（六）任何一方要求签订书面协议的；

（七）法律、法规规定的其他情形。
-/

/-- 日期使用可按先后顺序比较的自然数编号。满一个月的日期由实际起算日和适用的期间计算规则提供。 -/
structure AgreementFacts where
  higherRisk : Bool
  serviceEndDay : Nat
  oneMonthDay : Nat
  largeSocialEvent : Bool
  organizedOutsideBeijing : Bool
  overseasParticipantInLocalOrganizedService : Bool
  partyRequestsWriting : Bool
  otherLegalGround : Bool

def requiresWrittenAgreement (facts : AgreementFacts) : Prop :=
  facts.higherRisk = true ∨ facts.oneMonthDay ≤ facts.serviceEndDay ∨
  facts.largeSocialEvent = true ∨ facts.organizedOutsideBeijing = true ∨
  facts.overseasParticipantInLocalOrganizedService = true ∨
  facts.partyRequestsWriting = true ∨ facts.otherLegalGround = true

theorem writtenAgreementMonthThreshold (endDay monthDay : Nat) :
    requiresWrittenAgreement ⟨false, endDay, monthDay, false, false, false, false, false⟩ ↔
      monthDay ≤ endDay := by
  simp [requiresWrittenAgreement]

example : requiresWrittenAgreement ⟨false, 131, 131, false, false, false, false, false⟩ := by
  unfold requiresWrittenAgreement
  decide

example : ¬ requiresWrittenAgreement ⟨false, 130, 131, false, false, false, false, false⟩ := by
  unfold requiresWrittenAgreement
  decide

example : requiresWrittenAgreement ⟨false, 130, 131, false, false, false, true, false⟩ := by
  unfold requiresWrittenAgreement
  decide

/- 原文 · 第十九条（全文，第二款危险活动义务）
第十九条　志愿服务组织安排志愿者参与志愿服务活动，应当向志愿者普及志愿服务通用知识，明确志愿者岗位职责和服务规范；志愿服务活动需要专门知识、技能的，应当对志愿者开展相关培训。

志愿服务组织应当维护志愿者的合法权益，为志愿者参与志愿服务活动提供必要的安全、卫生等条件；根据志愿服务活动的需要，可以提供交通、食宿、通讯等保障；确需安排志愿者参与可能发生人身危险的志愿服务活动的，应当就可能发生的人身危险和相应的防范措施向志愿者作出必要的告知和说明，并事先为志愿者购买相应的人身意外伤害保险。
-/

/-- 输入表示已依法认定的危险活动安排、必要告知说明和事先投保情况。 -/
def dangerSafeguardsMet (necessaryDangerousAssignment noticeAndExplanation
    priorAccidentInsurance : Bool) : Prop :=
  necessaryDangerousAssignment = true →
    noticeAndExplanation = true ∧ priorAccidentInsurance = true

theorem dangerousAssignmentNeedsNoticeAndInsurance (noticed insured : Bool) :
    dangerSafeguardsMet true noticed insured ↔ noticed = true ∧ insured = true := by
  simp [dangerSafeguardsMet]

example : dangerSafeguardsMet true true true := by
  unfold dangerSafeguardsMet
  decide

example : ¬ dangerSafeguardsMet true true false := by
  unfold dangerSafeguardsMet
  decide

example : ¬ dangerSafeguardsMet true false true := by
  unfold dangerSafeguardsMet
  decide

example : dangerSafeguardsMet false false false := by
  unfold dangerSafeguardsMet
  decide

/- 原文 · 第四十一条（第一款（节选））
第四十一条　本市为通过"志愿北京"信息平台注册并开展志愿服务活动的志愿者购买人身意外伤害保险。
-/

def qualifiesForMunicipalInsurance (registeredOnPlatform hasVolunteered : Bool) : Bool :=
  registeredOnPlatform && hasVolunteered

theorem municipalInsuranceRequiresServiceAndRegistration (registered volunteered : Bool) :
    qualifiesForMunicipalInsurance registered volunteered = true ↔
      registered = true ∧ volunteered = true := by
  cases registered <;> cases volunteered <;> decide

example : qualifiesForMunicipalInsurance true true = true := by decide
example : qualifiesForMunicipalInsurance true false = false := by decide
example : qualifiesForMunicipalInsurance false true = false := by decide

/- 原文 · 第四十九条（全条）
第四十九条　志愿服务组织伪造志愿服务记录、出具虚假记录证明的，由民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。
-/

inductive RecordViolationStage where
  | noViolation
  | warningAndCorrectionOrder
  | stopActivityAndMayNotify
  deriving DecidableEq

/-- 结果表示当前触发的处置阶段。逾期未改正以前阶段已责令限期改正为前提。 -/
def recordViolationStage (forgedRecord issuedFalseProof overdueUncorrected : Bool) :
    RecordViolationStage :=
  if forgedRecord || issuedFalseProof then
    if overdueUncorrected then .stopActivityAndMayNotify else .warningAndCorrectionOrder
  else
    .noViolation

theorem overdueViolationEscalation (forged issuedFalse overdue : Bool)
    (violation : (forged || issuedFalse) = true) :
    recordViolationStage forged issuedFalse overdue = .stopActivityAndMayNotify ↔
      overdue = true := by
  cases overdue <;> simp [recordViolationStage, violation]

example : recordViolationStage true false true = .stopActivityAndMayNotify := by decide
example : recordViolationStage false true false = .warningAndCorrectionOrder := by decide
example : recordViolationStage false false true = .noViolation := by decide

end LocalLaw.«北京市».«北京市志愿服务促进条例»
