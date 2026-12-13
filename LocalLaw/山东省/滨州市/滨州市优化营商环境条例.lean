import Std

/- 《滨州市优化营商环境条例》
滨州市人民代表大会常务委员会 · 索引公布日 2023-01-03，施行日 2023-01-03
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市优化营商环境条例»

/- 原文
第十五条　市、县（市、区）人民政府应当建立政务服务中心大厅进驻事项负面清单制度，除场地限制或者涉及国家秘密等情形外，依申请政务服务事项均应纳入政务服务中心大厅集中办理。
-/

/- 政务服务。依申请政务服务事项原则上集中办理，场地限制、国家秘密等情形除外。 -/
def centralProcessingRequired (onApplication spaceLimit stateSecret otherException : Bool) : Bool :=
  onApplication && !(spaceLimit || stateSecret || otherException)

theorem unexceptedApplicationServiceCentralized :
    centralProcessingRequired true false false false = true := rfl

example : centralProcessingRequired true true false false = false := by decide
example : centralProcessingRequired false false false false = false := by decide
example : centralProcessingRequired true false false false = true := by decide

/- 原文
第二十六条　市、县（市、区）人民政府应当公布免申即享惠企政策、静默认证民生政策等事项清单，并依法依规实行动态调整，符合条件的企业和群众免于申请、直接享受政策。
-/

/- 政务服务。对列入适用清单且符合条件的企业和群众，免于申请、直接享受政策。 -/
def directPolicyAccess (listed eligible : Bool) : Bool :=
  listed && eligible

theorem listedPolicyDirectAccessMatchesEligibility (eligible : Bool) :
    directPolicyAccess true eligible = eligible := rfl

example : directPolicyAccess true true = true := by decide
example : directPolicyAccess true false = false := by decide
example : directPolicyAccess false true = false := by decide

end LocalLaw.«山东省».«滨州市».«滨州市优化营商环境条例»


/- 《滨州市优化营商环境条例》
滨州市人民代表大会常务委员会 · 索引公布日 2023-01-03，施行日 2023-01-03
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市优化营商环境条例».Extra16

/- 原文
第十六条　政务服务场所实行前台综合受理、后台分类审批、统一窗口出件的审批服务模式；建立健全一次性告知、首问负责、限时办结等制度，为市场主体提供错时延时、个性化定制等服务。
-/

/- 政务服务场所审批服务。覆盖审批服务模式、列举的办理制度及面向市场主体列举的服务。 -/
structure ServiceCenterPractice where
  comprehensiveFrontDeskIntake : Bool
  classifiedBackOfficeApproval : Bool
  unifiedWindowIssuance : Bool
  oneTimeNotification : Bool
  firstContactResponsibility : Bool
  completionWithinTimeLimit : Bool
  staggeredAndExtendedHoursForBusinesses : Bool
  personalizedServicesForBusinesses : Bool

def listedServiceCenterRequirements (p : ServiceCenterPractice) : Bool :=
  p.comprehensiveFrontDeskIntake && p.classifiedBackOfficeApproval &&
  p.unifiedWindowIssuance && p.oneTimeNotification && p.firstContactResponsibility &&
  p.completionWithinTimeLimit && p.staggeredAndExtendedHoursForBusinesses &&
  p.personalizedServicesForBusinesses

theorem missingUnifiedIssuanceFails (p : ServiceCenterPractice)
    (h : p.unifiedWindowIssuance = false) :
    listedServiceCenterRequirements p = false := by
  simp [listedServiceCenterRequirements, h]

example : listedServiceCenterRequirements ⟨true, true, true, true, true, true, true, true⟩ =
    true := rfl
example : listedServiceCenterRequirements ⟨true, true, true, false, true, true, true, true⟩ =
    false := rfl

/- 原文
第二十七条　在政务服务、惠民惠农补贴发放、就医购药、待遇领取、金融服务、智慧城市等公共服务领域推广社保卡"一卡通"应用，便利群众办事，提高服务效能。
-/

/- 公共服务领域社保卡应用。在明确列举和其他公共服务领域推广社保卡一卡通。 -/
inductive CardServiceArea where
  | governmentService | residentSubsidy | agricultureSubsidy | medicalVisit | medicinePurchase
  | benefitReceipt | financialService | smartCity | otherPublicService | privateNonPublicService

def promotesSocialSecurityCard (area : CardServiceArea) : Bool :=
  match area with
  | .privateNonPublicService => false
  | _ => true

theorem agricultureSubsidyIsIncluded : promotesSocialSecurityCard .agricultureSubsidy = true := rfl

example : promotesSocialSecurityCard .otherPublicService = true := rfl
example : promotesSocialSecurityCard .privateNonPublicService = false := rfl

end LocalLaw.«山东省».«滨州市».«滨州市优化营商环境条例».Extra16
