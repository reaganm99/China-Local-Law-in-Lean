import Std

/- 《深圳市公用事业特许经营条例》
深圳市人民代表大会常务委员会 · 索引公布日 2005-12-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市公用事业特许经营条例»

/- 原文
第七条　特许经营权的授权主体是市政府。
-/

/- 特许经营权授权主体。特许经营权由市政府授权。 -/
inductive Article7Grantor where
  | municipalGovernment | regulator | operator
def isConcessionGrantor : Article7Grantor → Bool
  | .municipalGovernment => true
  | .regulator | .operator => false
theorem regulatorIsNotGrantor : isConcessionGrantor .regulator = false := by decide
example : isConcessionGrantor .municipalGovernment = true := by decide
example : isConcessionGrantor .operator = false := by decide

/- 原文
第三十四条　市政府因公共利益需要可以依法征用公用设施或者指令经营者承担公益服务，经营者应当予以配合，市政府应当给予经营者合理补偿。
-/

/- 公共利益下的配合和补偿。市政府因公共利益依法征用公用设施或指令公益服务时，经营者应配合且市政府应合理补偿。 -/
def dutiesAfterPublicInterestMeasure
    (publicInterest lawful requisition serviceOrder : Bool) : Bool × Bool :=
  let triggered := publicInterest && lawful && (requisition || serviceOrder)
  (triggered, triggered)
theorem lawfulServiceOrderTriggersDuties :
    dutiesAfterPublicInterestMeasure true true false true = (true, true) := by decide
example : dutiesAfterPublicInterestMeasure true true true false = (true, true) := by decide
example : dutiesAfterPublicInterestMeasure false true true true = (false, false) := by decide

/- 原文
第四十九条　监管部门对经营者进行监督管理，履行下列职责；
（一）组织制定公共产品和服务质量标准；
（二）监督经营者履行授权书和特许经营协议规定的义务；
（三）受理公众对经营者的投诉；
（四）依法查处经营者的违法行为；
（五）对经营者的五年及年度经营计划提出意见和建议，并监督实施；
（六）监督检查经营者提供的公共产品和服务质量；
（七）协助价格主管部门制定价格方案；
（八）审查经营者的年度报告；
（九）向市政府提交对经营者的年度监督检查报告；
（十）紧急情况时组织临时接管公用事业经营；
（十一）法律、法规规定的其他职责。
-/

/- 监管部门职责与年度监管报告。监管部门按列举事项及其他法定职责监督管理经营者，第十项以紧急情况为条件。 -/
inductive Article49Responsibility where
  | organizeQualityStandards
  | overseeAuthorizationAndAgreement
  | receivePublicComplaints
  | handleViolations
  | adviseAndOverseeOperatingPlans
  | inspectProductAndServiceQuality
  | assistWithPricePlans
  | reviewOperatorAnnualReports
  | submitAnnualInspectionReport
  | organizeTemporaryTakeover
  | otherDuty
def isAssignedArticle49Responsibility
    (duty : Article49Responsibility) (emergency legallyAssigned : Bool) : Bool :=
  match duty with
  | .organizeTemporaryTakeover => emergency
  | .otherDuty => legallyAssigned
  | .organizeQualityStandards | .overseeAuthorizationAndAgreement | .receivePublicComplaints |
    .handleViolations | .adviseAndOverseeOperatingPlans | .inspectProductAndServiceQuality |
    .assistWithPricePlans | .reviewOperatorAnnualReports | .submitAnnualInspectionReport => true
example : isAssignedArticle49Responsibility .receivePublicComplaints false false = true := by decide
example : isAssignedArticle49Responsibility .organizeTemporaryTakeover false true = false := by decide

inductive Article49AnnualReport where
  | operatorReport | regulatorInspectionReport
def fulfillsAnnualInspectionSubmission
    (report : Article49AnnualReport) (toMunicipalGovernment : Bool) : Bool :=
  match report with
  | .regulatorInspectionReport => toMunicipalGovernment
  | .operatorReport => false
theorem operatorReportDoesNotFulfillRegulatorDuty (toMunicipalGovernment : Bool) :
    fulfillsAnnualInspectionSubmission .operatorReport toMunicipalGovernment = false := by
  cases toMunicipalGovernment <;> decide
example : fulfillsAnnualInspectionSubmission .regulatorInspectionReport true = true := by decide
example : fulfillsAnnualInspectionSubmission .regulatorInspectionReport false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市公用事业特许经营条例»
