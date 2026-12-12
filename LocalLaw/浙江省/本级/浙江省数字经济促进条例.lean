import Std

/- 《浙江省数字经济促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-12-24，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
-/

namespace LocalLaw.«浙江省».«本级».«浙江省数字经济促进条例»

/- 原文
第三十七条　县级以上人民政府及其有关部门应当深化"最多跑一次"改革，按照整体智治的要求，推动数字技术与政府履职全面深度融合，推进政务服务、政府办公全流程网上办理、掌上办理，实现数据共享和业务协同，推进政府数字化转型。
前款规定以外的公共管理和服务机构，应当按照高水平推进省域治理现代化的要求，加强数字化建设和应用，提升治理效能。
-/

/- 政务服务和政府办公全流程网上办理、掌上办理。县级以上人民政府及其有关部门推进两类业务的网上和掌上办理，其他公共管理和服务机构负有加强数字化建设和应用的要求 -/
inductive PublicInstitution where
  | countyOrHigherGovernment
  | departmentOfCountyOrHigherGovernment
  | otherPublicManagementOrServiceInstitution
  deriving DecidableEq

def promotesOnlineAndMobileGovernmentWork : PublicInstitution → Bool
  | .countyOrHigherGovernment | .departmentOfCountyOrHigherGovernment => true
  | .otherPublicManagementOrServiceInstitution => false

def strengthensDigitalConstructionAndUseUnderSecondParagraph (institution : PublicInstitution) : Bool :=
  institution == .otherPublicManagementOrServiceInstitution

theorem digitalDutiesByInstitution :
    promotesOnlineAndMobileGovernmentWork .departmentOfCountyOrHigherGovernment = true ∧
    strengthensDigitalConstructionAndUseUnderSecondParagraph .otherPublicManagementOrServiceInstitution = true := by decide

example : promotesOnlineAndMobileGovernmentWork .countyOrHigherGovernment = true := by decide
example : promotesOnlineAndMobileGovernmentWork .otherPublicManagementOrServiceInstitution = false := by decide

/- 原文
第五十八条　促进数字经济发展工作中出现失误，但同时符合下列条件的，对有关单位和个人不作负面评价：
（一）符合国家和省确定的改革方向；
（二）未违反法律、法规禁止性、义务性规定；
（三）决策程序符合法律、法规规定；
（四）勤勉尽责、未牟取私利；
（五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。
-/

/- 促进数字经济发展工作失误的评价。工作出现失误且各项条件同时满足时不作负面评价，第五项允许三种替代条件 -/
structure DigitalReformEvaluation where
  mistakeInPromotionWork : Bool
  followsNationalAndProvincialReformDirection : Bool
  respectsProhibitionsAndObligations : Bool
  lawfulDecisionProcedure : Bool
  diligent : Bool
  noPrivateGain : Bool
  activelyRecoveredLoss : Bool
  eliminatedAdverseImpact : Bool
  effectivelyPreventedHarm : Bool

def noNegativeEvaluation (facts : DigitalReformEvaluation) : Bool :=
  facts.mistakeInPromotionWork && facts.followsNationalAndProvincialReformDirection &&
  facts.respectsProhibitionsAndObligations && facts.lawfulDecisionProcedure &&
  facts.diligent && facts.noPrivateGain &&
  (facts.activelyRecoveredLoss || facts.eliminatedAdverseImpact || facts.effectivelyPreventedHarm)

theorem preventedHarmSatisfiesFinalCondition (recovered eliminated : Bool) :
    noNegativeEvaluation ⟨true, true, true, true, true, true, recovered, eliminated, true⟩ = true := by
  cases recovered <;> cases eliminated <;> decide

example : noNegativeEvaluation ⟨true, true, true, true, true, true, false, true, false⟩ = true := by decide
example : noNegativeEvaluation ⟨true, true, true, true, true, false, true, true, true⟩ = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省数字经济促进条例»
