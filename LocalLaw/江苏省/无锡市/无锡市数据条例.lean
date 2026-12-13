import Std

/- 《无锡市数据条例》
无锡市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市数据条例»

/- 原文
第十三条　财政资金保障运行的公共管理和服务机构因履行法定职责、提供公共服务需要，按照有关规定采购公共数据以外的数据的，由数据主管部门会同有关部门统筹采购。
统筹采购的数据可以共享的，不得重复采购。
-/

/- 非公共数据采购统筹。财政资金保障运行的公共管理和服务机构按规定因履职或服务需要采购非公共数据时，由数据主管部门会同有关部门统筹采购。已统筹采购的数据可共享时不得重复采购。 -/
def requiresCoordinatedPurchase (fiscallySupported publicBody statutoryDuty publicService compliant nonPublic : Bool) : Bool :=
  fiscallySupported && publicBody && (statutoryDuty || publicService) && compliant && nonPublic

def repeatPurchaseBarred (alreadyCoordinated shareable : Bool) : Bool :=
  alreadyCoordinated && shareable

theorem sharedCoordinatedDataBarsRepeatPurchase :
    repeatPurchaseBarred true true = true := by decide

example : requiresCoordinatedPurchase true true false true true true = true := by decide
example : requiresCoordinatedPurchase true true true false true false = false := by decide
example : repeatPurchaseBarred true false = false := by decide

/- 原文
第四十三条　市、县级市、区人民政府应当设立由有关部门、科研机构、高等学校、企业等方面专家组成的数据专家委员会，为数据相关活动提供决策咨询。
-/

/- 数据专家委员会设置及咨询。市、县级市、区人民政府应当设立由有关部门、科研机构、高等学校、企业等方面专家组成的数据专家委员会，为数据相关活动提供决策咨询。 -/
inductive GovernmentTier where
  | city | countyLevelCity | district | township

def committeeRequired : GovernmentTier → Bool
  | .city | .countyLevelCity | .district => true
  | .township => false

def performsCommitteeDuty (tier : GovernmentTier)
    (established consultingOnData : Bool) : Bool :=
  !committeeRequired tier || (established && consultingOnData)

theorem districtGovernmentHasCommitteeDuty (established consultingOnData : Bool) :
    performsCommitteeDuty .district established consultingOnData = (established && consultingOnData) := rfl

example : performsCommitteeDuty .countyLevelCity true true = true := by decide
example : performsCommitteeDuty .city true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市数据条例»


/- 《无锡市数据条例》
无锡市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市数据条例».Extra19

/- 原文
第十九条　数据主管部门依托公共数据平台实施公共数据的统一管理，依法、安全、有序开展公共数据共享开放活动。
-/

/- 公共数据管理。主管部门依托公共数据平台统一管理，依法、安全、有序共享开放。 -/
def publicDataPlatformGovernance (competentDataAuthority reliesOnPublicDataPlatform unifiedManagement lawfulSharingAndOpening safeSharingAndOpening orderlySharingAndOpening : Bool) : Bool :=
  competentDataAuthority && reliesOnPublicDataPlatform && unifiedManagement && lawfulSharingAndOpening && safeSharingAndOpening && orderlySharingAndOpening

theorem publicDataPlatformGovernanceIff (competentDataAuthority reliesOnPublicDataPlatform unifiedManagement lawfulSharingAndOpening safeSharingAndOpening orderlySharingAndOpening : Bool) :
    publicDataPlatformGovernance competentDataAuthority reliesOnPublicDataPlatform unifiedManagement lawfulSharingAndOpening safeSharingAndOpening orderlySharingAndOpening = true ↔ competentDataAuthority = true ∧ reliesOnPublicDataPlatform = true ∧ unifiedManagement = true ∧ lawfulSharingAndOpening = true ∧ safeSharingAndOpening = true ∧ orderlySharingAndOpening = true := by
  simp [publicDataPlatformGovernance, Bool.and_eq_true, and_assoc]

example : publicDataPlatformGovernance true true true true true true = true := by decide
example : publicDataPlatformGovernance false true true true true true = false := by decide
example : publicDataPlatformGovernance true false true true true true = false := by decide
example : publicDataPlatformGovernance true true false true true true = false := by decide
example : publicDataPlatformGovernance true true true false true true = false := by decide
example : publicDataPlatformGovernance true true true true false true = false := by decide
example : publicDataPlatformGovernance true true true true true false = false := by decide

/- 原文
第二十九条　数据流通主体通过合法使用开发数据资源、转让数据权益、经营数据产品获得收益的权利依法受到保护。
-/

/- 收益权保护条件。数据主体合法使用开发、转让权益或经营产品所获收益权依法保护。 -/
def dataIncomeProtection (dataCirculationParticipant lawfulActivity incomeFromResourceUseDevelopmentTransferOrProductBusiness : Bool) : Bool :=
  dataCirculationParticipant && lawfulActivity && incomeFromResourceUseDevelopmentTransferOrProductBusiness

theorem dataIncomeProtectionIff (dataCirculationParticipant lawfulActivity incomeFromResourceUseDevelopmentTransferOrProductBusiness : Bool) :
    dataIncomeProtection dataCirculationParticipant lawfulActivity incomeFromResourceUseDevelopmentTransferOrProductBusiness = true ↔ dataCirculationParticipant = true ∧ lawfulActivity = true ∧ incomeFromResourceUseDevelopmentTransferOrProductBusiness = true := by
  simp [dataIncomeProtection, Bool.and_eq_true, and_assoc]

example : dataIncomeProtection true true true = true := by decide
example : dataIncomeProtection false true true = false := by decide
example : dataIncomeProtection true false true = false := by decide
example : dataIncomeProtection true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市数据条例».Extra19
