import Std

/- 《南京市技术市场促进条例》
南京市人民代表大会常务委员会 · 索引公布日 2008-07-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
-/

namespace LocalLaw.«江苏省».«南京市».«南京市技术市场促进条例»

/- 原文
第十二条　鼓励设立各类技术交易服务机构，鼓励自然人、法人和其他组织从事技术交易咨询、技术评估、技术经纪、技术信息等服务活动。
设立技术交易服务机构应当有与服务的领域和业务范围相适应的专业人员。
-/

/- 技术交易服务机构的设立。应有专业人员，且其配置应与服务领域和业务范围相适应。 -/
def serviceInstitutionStaffingMet
    (hasProfessionals fitsServiceField fitsBusinessScope : Bool) : Bool :=
  hasProfessionals && fitsServiceField && fitsBusinessScope

theorem fieldFitAloneDoesNotMeetStaffingRequirement :
    serviceInstitutionStaffingMet true true false = false := by
  decide

example : serviceInstitutionStaffingMet true true true = true := by decide
example : serviceInstitutionStaffingMet true false true = false := by decide

/- 原文
第二十条　技术合同成立后，技术开发合同的研究开发人、技术转让合同的让与人、技术咨询或者技术服务合同的受托人，以及技术培训合同的培训人、技术中介合同的中介人，可以向市技术市场管理机构或者其委托的技术合同登记机构提出认定登记申请。
-/

/- 向市技术市场管理机构或其委托的技术合同登记机构提出认定登记申请。技术合同成立后，申请人须为与合同类别对应的法定角色，向两类机构之一申请。 -/
inductive ContractKind where
  | development | transfer | consultation | service | training | intermediation

inductive ApplicantRole where
  | researcher | transferor | entrustedParty | trainer | intermediary | other

inductive RegistrationOffice where
  | municipalAuthority | entrustedRegistrar | other

def eligibleContractApplicant : ContractKind → ApplicantRole → Bool
  | .development, .researcher => true
  | .transfer, .transferor => true
  | .consultation, .entrustedParty => true
  | .service, .entrustedParty => true
  | .training, .trainer => true
  | .intermediation, .intermediary => true
  | _, _ => false

def registrationOfficeCovered : RegistrationOffice → Bool
  | .municipalAuthority | .entrustedRegistrar => true
  | .other => false

def mayApplyForContractRegistration (established : Bool) (kind : ContractKind)
    (role : ApplicantRole) (office : RegistrationOffice) : Bool :=
  established && eligibleContractApplicant kind role && registrationOfficeCovered office

theorem establishedTransferContractAllowsTransferorAtEitherOffice :
    mayApplyForContractRegistration true .transfer .transferor .municipalAuthority = true ∧
    mayApplyForContractRegistration true .transfer .transferor .entrustedRegistrar = true ∧
    mayApplyForContractRegistration true .transfer .other .municipalAuthority = false := by
  decide

example : mayApplyForContractRegistration true .service .entrustedParty .entrustedRegistrar = true := by
  decide
example : mayApplyForContractRegistration false .service .entrustedParty .entrustedRegistrar = false := by
  decide
example : mayApplyForContractRegistration true .service .entrustedParty .other = false := by
  decide

end LocalLaw.«江苏省».«南京市».«南京市技术市场促进条例»
