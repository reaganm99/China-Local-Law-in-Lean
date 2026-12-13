import Std

/- 《大同市人民防空工程建设和管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民防空工程建设和管理条例»

/- 原文
第十九条　申请办理《人民防空工程平时使用证》，使用单位或个人应当向人民防空主管部门提出申请，并提交下列资料：
（一）使用申请书；
（二）使用单位法定代表人的合法证件；
（三）《人民防空工程基本情况登记表》；
（四）与工程隶属单位签订的《人民防空工程租赁合同》；
（五）与工程隶属单位签订的《人民防空工程消防安全责任书》。
-/

/- 平时使用证申请资料。逐项检查向主管部门申请时应提交的五项资料 -/
structure ApplicationDocuments where
  useApplication : Prop
  representativeCredential : Prop
  registrationForm : Prop
  signedLease : Prop
  signedFireResponsibilityStatement : Prop

def documentsComplete (d : ApplicationDocuments) : Prop :=
  d.useApplication ∧ d.representativeCredential ∧ d.registrationForm ∧
    d.signedLease ∧ d.signedFireResponsibilityStatement

theorem completeIncludesSignedDocuments (d : ApplicationDocuments)
    (h : documentsComplete d) : d.signedLease ∧ d.signedFireResponsibilityStatement :=
  h.2.2.2

example : documentsComplete ⟨True, True, True, True, True⟩ := by
  change True ∧ True ∧ True ∧ True ∧ True
  decide
example : ¬ documentsComplete ⟨True, True, True, False, True⟩ := by
  change ¬ (True ∧ True ∧ True ∧ False ∧ True)
  decide

/- 原文
第三十条　违反本条例，《人民防空工程平时使用证》审验不合格的，由县级以上人民政府人民防空主管部门责令限期整改，整改后仍不合格的，不得继续使用。
-/

/- 平时使用证审验整改。区分审验合格、初次不合格和整改后仍不合格的结果 -/
inductive ReviewOutcome where
  | passed | failedInitialReview | failedAfterRectification

inductive ReviewConsequence where
  | noMeasureUnderThisArticle | orderCorrectionByDeadline | continuedUseProhibited

def reviewConsequence : ReviewOutcome → ReviewConsequence
  | .passed => .noMeasureUnderThisArticle
  | .failedInitialReview => .orderCorrectionByDeadline
  | .failedAfterRectification => .continuedUseProhibited

theorem failedRectificationBarsContinuedUse :
    reviewConsequence .failedAfterRectification = .continuedUseProhibited := rfl

example : reviewConsequence .failedInitialReview = .orderCorrectionByDeadline := rfl
example : reviewConsequence .passed = .noMeasureUnderThisArticle := rfl

end LocalLaw.«山西省».«大同市».«大同市人民防空工程建设和管理条例»


/- 《大同市人民防空工程建设和管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民防空工程建设和管理条例».Extra1

/- 原文
第一条　为了加强人民防空工程建设，规范人民防空工程建设和管理，增强城市整体防护能力，保护人民生命和财产安全，根据《中华人民共和国国防法》《中华人民共和国人民防空法》《山西省实施〈中华人民共和国人民防空法〉办法》《山西省人民防空工程建设条例》等法律法规，结合本市实际，制定本条例。
-/

/- 制定依据和地方实际。制定依据和地方实际 -/
def hasCivilDefenseLegalBasis (nationalDefenseLaw civilDefenseLaw provincialMeasures provincialRegulation localCircumstances : Bool) : Bool := nationalDefenseLaw && civilDefenseLaw && provincialMeasures && provincialRegulation && localCircumstances
theorem hasCivilDefenseLegalBasisRequiresNationalDefenseLaw (nationalDefenseLaw civilDefenseLaw provincialMeasures provincialRegulation localCircumstances : Bool) (h : hasCivilDefenseLegalBasis nationalDefenseLaw civilDefenseLaw provincialMeasures provincialRegulation localCircumstances = true) :
    nationalDefenseLaw = true := by
  cases nationalDefenseLaw <;> simp_all [hasCivilDefenseLegalBasis]
example : hasCivilDefenseLegalBasis true true true true true = true := by decide
example : hasCivilDefenseLegalBasis false true true true true = false := by decide

/- 原文
第六条　人民防空工程平时由投资者使用管理，收益归投资者所有，战时由人民政府根据需要统一安排使用。
-/

/- 平时投资者权益。平时投资者使用管理并享有收益。 -/
def hasPeacetimeInvestorEntitlements (investorManagement investorUse investorRevenue : Bool) : Bool := investorManagement && investorUse && investorRevenue
theorem hasPeacetimeInvestorEntitlementsRequiresInvestorManagement (investorManagement investorUse investorRevenue : Bool) (h : hasPeacetimeInvestorEntitlements investorManagement investorUse investorRevenue = true) :
    investorManagement = true := by
  cases investorManagement <;> simp_all [hasPeacetimeInvestorEntitlements]
example : hasPeacetimeInvestorEntitlements true true true = true := by decide
example : hasPeacetimeInvestorEntitlements false true true = false := by decide

/- 原文
第七条　人民防空指挥通信等涉密工程、公用人员掩蔽工程和疏散干道工程的建设，由人民防空主管部门负责组织建设，建设经费列入同级政府财政预算，建设用地应当依法予以保障。
用于防空专业队、医疗救护、物资储备等专用工程，由防空专业队的组建部门和有关单位投资建设。
-/

/- 组织建设项目的预算和用地保障。仅表示本条所列主管部门组织建设项目的预算及依法用地保障。 -/
def hasPublicProjectSupport (sameLevelBudget lawfulLandProvision : Bool) : Bool := sameLevelBudget && lawfulLandProvision
theorem hasPublicProjectSupportRequiresSameLevelBudget (sameLevelBudget lawfulLandProvision : Bool) (h : hasPublicProjectSupport sameLevelBudget lawfulLandProvision = true) :
    sameLevelBudget = true := by
  cases sameLevelBudget <;> simp_all [hasPublicProjectSupport]
example : hasPublicProjectSupport true true = true := by decide
example : hasPublicProjectSupport false true = false := by decide

/- 原文
第八条　工矿企业、科研基地、交通枢纽、通信枢纽、桥梁、水库、仓库、电站（厂）等重要经济目标规划建设，应当服从人民防空需求。并征求有关军事机关和人民防空主管部门的意见。
-/

/- 相关规划的征求意见程序。仅表示规划阶段征求两类机关意见。 -/
def requestedPlanningOpinions (militaryAuthority civilDefenseAuthority : Bool) : Bool := militaryAuthority && civilDefenseAuthority
theorem requestedPlanningOpinionsRequiresMilitaryAuthority (militaryAuthority civilDefenseAuthority : Bool) (h : requestedPlanningOpinions militaryAuthority civilDefenseAuthority = true) :
    militaryAuthority = true := by
  cases militaryAuthority <;> simp_all [requestedPlanningOpinions]
example : requestedPlanningOpinions true true = true := by decide
example : requestedPlanningOpinions false true = false := by decide

/- 原文
第十条　依法修建民用建筑防空地下室的，确因地质、地形、施工等条件限制，不能结合地面建筑修建防空地下室的，经市、县人民防空主管部门批准，建设单位应在办理建设工程规划许可证前，依法依规向人民防空主管部门一次性足额缴纳易地建设费。
-/

/- 易地建设费前置手续。将不能结合地面建筑修建作为外部事实，费用在规划许可证办理前一次缴足。 -/
def compliesAlternativeFeeProcedure (technicalConstraint approved beforePlanningPermit paidOnceInFull : Bool) : Bool := technicalConstraint && approved && beforePlanningPermit && paidOnceInFull
theorem compliesAlternativeFeeProcedureRequiresTechnicalConstraint (technicalConstraint approved beforePlanningPermit paidOnceInFull : Bool) (h : compliesAlternativeFeeProcedure technicalConstraint approved beforePlanningPermit paidOnceInFull = true) :
    technicalConstraint = true := by
  cases technicalConstraint <;> simp_all [compliesAlternativeFeeProcedure]
example : compliesAlternativeFeeProcedure true true true true = true := by decide
example : compliesAlternativeFeeProcedure false true true true = false := by decide

/- 原文
第十一条　对依法应建防空地下室的工程项目，建设单位未提供人民防空主管部门出具的人民防空工程建设审查批准书的；对经批准不修建防空地下室的工程项目，建设单位未提供人民防空主管部门发给的批准文件和足额缴纳易地建设费凭证的，规划和自然资源主管部门不得发给建设工程规划许可证，住房城乡建设主管部门不得发给施工许可证，应急管理部门不得办理相关手续，建设单位不得擅自开工。
-/

/- 审查批准书路径的手续前提。对应依法应建项目，建设单位须提供主管部门出具的审查批准书。 -/
def canProceedWithRequiredConstruction (reviewApproval availableForReview : Bool) : Bool := reviewApproval && availableForReview
theorem canProceedWithRequiredConstructionRequiresReviewApproval (reviewApproval availableForReview : Bool) (h : canProceedWithRequiredConstruction reviewApproval availableForReview = true) :
    reviewApproval = true := by
  cases reviewApproval <;> simp_all [canProceedWithRequiredConstruction]
example : canProceedWithRequiredConstruction true true = true := by decide
example : canProceedWithRequiredConstruction false true = false := by decide

def art11ExemptionDocumentsComplete (approval feeReceipt : Bool) : Bool :=
  approval && feeReceipt
theorem art11MissingFeeReceiptBlocksExemptionPath (approval : Bool) :
    art11ExemptionDocumentsComplete approval false = false := by
  simp [art11ExemptionDocumentsComplete]
example : art11ExemptionDocumentsComplete true true = true := rfl
example : art11ExemptionDocumentsComplete true false = false := rfl


/- 原文
第十二条　除人民防空指挥、通信等涉密工程外，其他人民防空工程设计、施工、监理和防护设备的采购，建设单位应当依法依规实行招标。
-/

/- 招标义务适用场景。涵盖设计、施工、监理和防护设备采购，涉密工程除外。 -/
def requiresProcurementTender (coveredProcurement nonclassified : Bool) : Bool := coveredProcurement && nonclassified
theorem requiresProcurementTenderRequiresCoveredProcurement (coveredProcurement nonclassified : Bool) (h : requiresProcurementTender coveredProcurement nonclassified = true) :
    coveredProcurement = true := by
  cases coveredProcurement <;> simp_all [requiresProcurementTender]
example : requiresProcurementTender true true = true := by decide
example : requiresProcurementTender false true = false := by decide

/- 原文
第十三条　人民防空工程采购和使用的专用设备，应当符合国家规定的标准。
-/

/- 专用设备标准符合性。仅表示采购与使用的专用设备符合国家标准。 -/
def compliesEquipmentStandards (purchasedEquipmentMeetsStandards usedEquipmentMeetsStandards : Bool) : Bool := purchasedEquipmentMeetsStandards && usedEquipmentMeetsStandards
theorem compliesEquipmentStandardsRequiresPurchasedEquipmentMeetsStandards (purchasedEquipmentMeetsStandards usedEquipmentMeetsStandards : Bool) (h : compliesEquipmentStandards purchasedEquipmentMeetsStandards usedEquipmentMeetsStandards = true) :
    purchasedEquipmentMeetsStandards = true := by
  cases purchasedEquipmentMeetsStandards <;> simp_all [compliesEquipmentStandards]
example : compliesEquipmentStandards true true = true := by decide
example : compliesEquipmentStandards false true = false := by decide

/- 原文
第十七条　人民防空工程（包括配套设施及附属工程）建设项目依法享受国防工程和社会公益性建设项目的有关优惠政策。经人民防空主管部门批准建设的人民防空工程免收城市基础设施配套费、散装水泥专项基金、新型墙体材料专项基金等规费。
-/

/- 批准建设项目的规费免收。覆盖城市基础设施配套费、两项基金等原文相应规费。 -/
def hasFeeExemption (authorityApproved coveredFee : Bool) : Bool := authorityApproved && coveredFee
theorem hasFeeExemptionRequiresAuthorityApproved (authorityApproved coveredFee : Bool) (h : hasFeeExemption authorityApproved coveredFee = true) :
    authorityApproved = true := by
  cases authorityApproved <;> simp_all [hasFeeExemption]
example : hasFeeExemption true true = true := by decide
example : hasFeeExemption false true = false := by decide

/- 原文
第十八条　鼓励平时利用人民防空工程为经济建设和人民生活服务。平时利用人民防空工程，不得影响其防空效能。
使用人民防空工程应当报经人民防空主管部门批准并签订相关责任书。使用人民防空工程的单位或个人应当办理《人民防空工程平时使用证》。
人民防空工程使用权发生变更时，应经工程所在地人民防空主管部门备案。
-/

/- 平时使用的登记手续。使用报批、签责任书并办证，使用权变更另报所在地主管部门备案。 -/
def compliesPeacetimeUsePaperwork (approved responsibilityAgreement useCertificate : Bool) : Bool := approved && responsibilityAgreement && useCertificate
theorem compliesPeacetimeUsePaperworkRequiresApproved (approved responsibilityAgreement useCertificate : Bool) (h : compliesPeacetimeUsePaperwork approved responsibilityAgreement useCertificate = true) :
    approved = true := by
  cases approved <;> simp_all [compliesPeacetimeUsePaperwork]
example : compliesPeacetimeUsePaperwork true true true = true := by decide
example : compliesPeacetimeUsePaperwork false true true = false := by decide

def art18ChangeOfUseRightFiled (changed filedWithLocalAuthority : Bool) : Bool :=
  !changed || filedWithLocalAuthority
theorem art18ChangedRightRequiresLocalFiling :
    art18ChangeOfUseRightFiled true false = false := rfl
example : art18ChangeOfUseRightFiled true true = true := rfl
example : art18ChangeOfUseRightFiled true false = false := rfl


/- 原文
第二十条　平时使用人民防空工程开办工业、商业等经营活动的，应当按照下列规定缴纳人民防空工程使用费：
（一）使用国家投资建设的，按照规定缴纳人民防空工程使用费；
（二）使用经依法批准结合民用建筑修建的防空地下室的，按照国家和省规定的配套建设面积缴纳人民防空工程使用费；
（三）使用以行政划拨方式取得地下空间开发使用权建设的，按照投资比例缴纳人民防空工程使用费。
人民防空工程使用费纳入政府非税收入管理，实行收支两条线。
-/

/- 平时经营使用费的财政管理。使用费按国家投资、结合民用建筑或行政划拨等原文情形计缴，纳入非税收入并实行收支两条线。 -/
def compliesFeeAccounting (managedAsNonTaxRevenue receiptsAndExpendituresSeparate : Bool) : Bool := managedAsNonTaxRevenue && receiptsAndExpendituresSeparate
theorem compliesFeeAccountingRequiresManagedAsNonTaxRevenue (managedAsNonTaxRevenue receiptsAndExpendituresSeparate : Bool) (h : compliesFeeAccounting managedAsNonTaxRevenue receiptsAndExpendituresSeparate = true) :
    managedAsNonTaxRevenue = true := by
  cases managedAsNonTaxRevenue <;> simp_all [compliesFeeAccounting]
example : compliesFeeAccounting true true = true := by decide
example : compliesFeeAccounting false true = false := by decide

inductive Art20ProjectFunding where
  | stateFunding | approvedCivilBuilding | administrativeAllocation

def art20UseFeeBasis : Art20ProjectFunding → String
  | .stateFunding => "规定标准"
  | .approvedCivilBuilding => "国家和省规定的配套建设面积"
  | .administrativeAllocation => "投资比例"
theorem art20AdministrativeAllocationUsesInvestmentShare :
    art20UseFeeBasis .administrativeAllocation = "投资比例" := rfl
example : art20UseFeeBasis .approvedCivilBuilding = "国家和省规定的配套建设面积" := rfl
example : art20UseFeeBasis .administrativeAllocation ≠ "规定标准" := by decide


/- 原文
第二十一条　使用人民防空工程的单位和个人不得擅自拆除和改造人民防空工程，确需拆除改造的，必须经原批准建设的人民防空主管部门批准。
-/

/- 拆改审批手续。确需拆除改造时由原批准建设机关批准。 -/
def hasRequiredAlterationApproval (proposedAlteration originalApprovingAuthorityConsent : Bool) : Bool := proposedAlteration && originalApprovingAuthorityConsent
theorem hasRequiredAlterationApprovalRequiresProposedAlteration (proposedAlteration originalApprovingAuthorityConsent : Bool) (h : hasRequiredAlterationApproval proposedAlteration originalApprovingAuthorityConsent = true) :
    proposedAlteration = true := by
  cases proposedAlteration <;> simp_all [hasRequiredAlterationApproval]
example : hasRequiredAlterationApproval true true = true := by decide
example : hasRequiredAlterationApproval false true = false := by decide

/- 原文
第二十二条　《人民防空工程平时使用证》实行审验制度。使用人应当在审验有效期届满前，接受人民防空主管部门组织的审验。
-/

/- 平时使用证的审验。在审验有效期届满前接受主管部门组织的审验。 -/
def compliesCertificateReview (reviewByCompetentAuthority beforeReviewExpiry : Bool) : Bool := reviewByCompetentAuthority && beforeReviewExpiry
theorem compliesCertificateReviewRequiresReviewByCompetentAuthority (reviewByCompetentAuthority beforeReviewExpiry : Bool) (h : compliesCertificateReview reviewByCompetentAuthority beforeReviewExpiry = true) :
    reviewByCompetentAuthority = true := by
  cases reviewByCompetentAuthority <;> simp_all [compliesCertificateReview]
example : compliesCertificateReview true true = true := by decide
example : compliesCertificateReview false true = false := by decide

/- 原文
第二十三条　人民防空工程维护责任划分：
（一）人民防空主管部门组织建设的人民防空工程（包括配套设施及其附属工程）由隶属的人民防空主管部门负责；
（二）单位和个人投资建设的人民防空工程（包括配套设施及其附属工程），由隶属单位和个人负责；
（三）结合民用建筑修建的防空地下室，由工程所有者负责；
（四）平时已开发利用的人民防空工程由使用者负责。
人民防空工程维护管理应当按照责任划分，建立岗位责任、消防安全管理、维护保养和档案管理制度。
-/

/- 维护管理制度。由归属主管部门、归属单位或个人、工程所有者或平时使用者按原文相应情形负责，建立四项制度。 -/
def hasMaintenanceGovernance (jobResponsibilities fireManagement maintenanceManagement archivesManagement : Bool) : Bool := jobResponsibilities && fireManagement && maintenanceManagement && archivesManagement
theorem hasMaintenanceGovernanceRequiresJobResponsibilities (jobResponsibilities fireManagement maintenanceManagement archivesManagement : Bool) (h : hasMaintenanceGovernance jobResponsibilities fireManagement maintenanceManagement archivesManagement = true) :
    jobResponsibilities = true := by
  cases jobResponsibilities <;> simp_all [hasMaintenanceGovernance]
example : hasMaintenanceGovernance true true true true = true := by decide
example : hasMaintenanceGovernance false true true true = false := by decide

/- 原文
第二十四条　禁止以下危害人民防空工程安全和使用效能的行为：
（一）擅自占用、拆除、改造损毁人民防空工程；
（二）以任何形式阻塞通往人民防空工程口部的道路；
（三）在人民防空工程内生产或存放易燃、易爆、放射性和腐蚀性物品；
（四）在人民防空工程安全范围内取土、采石、爆破、打桩、挖洞等作业。
-/

/- 禁止擅自占用。仅表示禁止擅自占用这一项。 -/
def prohibitedOccupation (occupiesFacility withoutAuthorization : Bool) : Bool := occupiesFacility && withoutAuthorization
theorem prohibitedOccupationRequiresOccupiesFacility (occupiesFacility withoutAuthorization : Bool) (h : prohibitedOccupation occupiesFacility withoutAuthorization = true) :
    occupiesFacility = true := by
  cases occupiesFacility <;> simp_all [prohibitedOccupation]
example : prohibitedOccupation true true = true := by decide
example : prohibitedOccupation false true = false := by decide

/- 原文
第二十七条　违反本条例，未足额缴纳易地建设费的，由县级以上人民政府人民防空主管部门责令建设单位限期缴纳；逾期不缴纳的，由县级以上人民政府人民防空主管部门申请法院强制执行。
-/

/- 易地建设费强制执行申请前提。县级以上主管部门责令限期缴纳，逾期不缴则申请法院强制执行。 -/
def canRequestJudicialEnforcement (underpaid paymentOrdered timeLimitExpired remainsUnpaid : Bool) : Bool := underpaid && paymentOrdered && timeLimitExpired && remainsUnpaid
theorem canRequestJudicialEnforcementRequiresUnderpaid (underpaid paymentOrdered timeLimitExpired remainsUnpaid : Bool) (h : canRequestJudicialEnforcement underpaid paymentOrdered timeLimitExpired remainsUnpaid = true) :
    underpaid = true := by
  cases underpaid <;> simp_all [canRequestJudicialEnforcement]
example : canRequestJudicialEnforcement true true true true = true := by decide
example : canRequestJudicialEnforcement false true true true = false := by decide

/- 原文
第二十八条　违反本条例，人民防空工程施工图设计文件未经审查或审查不合格的，建设单位擅自施工或者擅自变更施工图设计文件进行施工的，由县级以上人民政府人民防空主管部门责令限期改正；逾期不改正的，责令停止施工。
-/

/- 擅自施工整改与停止施工。将未经审查或审查不合格擅自施工或擅自变更后施工归为外部事实。 -/
def triggersStopWorkOrder (coveredUnauthorizedConstruction correctionOrdered timeLimitExpired remainsUncorrected : Bool) : Bool := coveredUnauthorizedConstruction && correctionOrdered && timeLimitExpired && remainsUncorrected
theorem triggersStopWorkOrderRequiresCoveredUnauthorizedConstruction (coveredUnauthorizedConstruction correctionOrdered timeLimitExpired remainsUncorrected : Bool) (h : triggersStopWorkOrder coveredUnauthorizedConstruction correctionOrdered timeLimitExpired remainsUncorrected = true) :
    coveredUnauthorizedConstruction = true := by
  cases coveredUnauthorizedConstruction <;> simp_all [triggersStopWorkOrder]
example : triggersStopWorkOrder true true true true = true := by decide
example : triggersStopWorkOrder false true true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市人民防空工程建设和管理条例».Extra1


/- 《大同市人民防空工程建设和管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民防空工程建设和管理条例».Extra3

/- 原文
第三条　本条例所称人民防空工程属于国防工程，包括为战时人员与物资掩蔽、人民防空指挥、医疗救护等需要单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室（以下简称防空地下室）和结合地下空间开发兼顾人民防空功能的地下工程以及与其配套的地下通道、出入口、口部伪装房等附属设施。
-/

/- 工程及附属设施的行政范围节选。独立人防工程、随地面建筑配建工程及结合地下空间开发并兼顾人防功能的工程，连同依法归属的配套附属设施，纳入本条例的人防工程分类。 -/
inductive CivilDefenseProjectClass where
  | standaloneCivilDefenseProject | pairedWithSurfaceDevelopment
  | undergroundDevelopmentWithCivilDefenseFunction | unrelated
  deriving DecidableEq

def classifiedCivilDefenseProject (project : CivilDefenseProjectClass) : Bool :=
  project != .unrelated

def coveredProjectAttachment (project : CivilDefenseProjectClass) (supportsProject : Bool) : Bool :=
  classifiedCivilDefenseProject project && supportsProject

theorem civilDefenseAttachmentScopeIff (project : CivilDefenseProjectClass) (supportsProject : Bool) :
    coveredProjectAttachment project supportsProject = true ↔
      project ≠ .unrelated ∧ supportsProject = true := by
  cases project <;> cases supportsProject <;> decide

example : coveredProjectAttachment .pairedWithSurfaceDevelopment true = true := by decide
example : coveredProjectAttachment .undergroundDevelopmentWithCivilDefenseFunction false = false := by decide
example : coveredProjectAttachment .unrelated true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市人民防空工程建设和管理条例».Extra3
