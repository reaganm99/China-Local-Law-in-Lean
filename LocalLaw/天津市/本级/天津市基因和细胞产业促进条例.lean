import Std

/- 《天津市基因和细胞产业促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
-/

namespace LocalLaw.«天津市».«本级».«天津市基因和细胞产业促进条例»

/- 原文
第一条　为了促进基因和细胞技术及产品在医学上的研究、应用和产业化，推动医疗卫生事业和健康产业高质量发展，满足人民群众对健康的需求，根据有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。推动医疗卫生事业与健康产业高质量发展并满足群众健康需求 -/
def geneIndustryLegislativePurposes (advancesHealthServices advancesHealthIndustry addressesPublicNeeds: Bool) : Bool :=
  advancesHealthServices && advancesHealthIndustry && addressesPublicNeeds

theorem geneIndustryLegislativePurposesRequires1 (advancesHealthServices advancesHealthIndustry addressesPublicNeeds: Bool)
    (h : geneIndustryLegislativePurposes advancesHealthServices advancesHealthIndustry addressesPublicNeeds = true) : (addressesPublicNeeds) = true := by
  cases advancesHealthServices <;> cases advancesHealthIndustry <;> cases addressesPublicNeeds <;> simp_all [geneIndustryLegislativePurposes]

example : geneIndustryLegislativePurposes true true true = true := by decide
example : geneIndustryLegislativePurposes true true false = false := by decide

/- 原文
第五条　市发展改革、科技、工业和信息化、卫生健康、市场监管、人力资源和社会保障、药品监管、知识产权等部门应当按照各自职责采取有力措施，做好促进基因和细胞产业发展的相关工作。
中国（天津）自由贸易试验区管理委员会以及天津经济技术开发区、天津港保税区、天津国家自主创新示范区的管理机构，按照国家有关规定制定和实施本区域促进基因和细胞产业发展的相关措施。
-/

/- 区域管理机构职责。所列区域管理机构依国家规定制定并实施辖区促进措施 -/
def geneZonePolicyAdministration (observesNationalRules adoptsLocalMeasures implementsLocalMeasures: Bool) : Bool :=
  observesNationalRules && adoptsLocalMeasures && implementsLocalMeasures

theorem geneZonePolicyAdministrationRequires5 (observesNationalRules adoptsLocalMeasures implementsLocalMeasures: Bool)
    (h : geneZonePolicyAdministration observesNationalRules adoptsLocalMeasures implementsLocalMeasures = true) : (implementsLocalMeasures) = true := by
  cases observesNationalRules <;> cases adoptsLocalMeasures <;> cases implementsLocalMeasures <;> simp_all [geneZonePolicyAdministration]

example : geneZonePolicyAdministration true true true = true := by decide
example : geneZonePolicyAdministration true true false = false := by decide

/- 原文
第六条　市和区卫生健康、药品监管、科技、市场监管等部门按照各自职责和分类（级）管理权限，对基因和细胞技术及产品的研发、生产和服务进行监督管理。
-/

/- 监管权限。市区有关部门按职责及分类分级管理权限开展监管 -/
def geneAdministrativeScope (withinDepartmentsDuties withinClassifiedAuthority: Bool) : Bool :=
  withinDepartmentsDuties && withinClassifiedAuthority

theorem geneAdministrativeScopeRequires6 (withinDepartmentsDuties withinClassifiedAuthority: Bool)
    (h : geneAdministrativeScope withinDepartmentsDuties withinClassifiedAuthority = true) : (withinClassifiedAuthority) = true := by
  cases withinDepartmentsDuties <;> cases withinClassifiedAuthority <;> simp_all [geneAdministrativeScope]

example : geneAdministrativeScope true true = true := by decide
example : geneAdministrativeScope true false = false := by decide

/- 原文
第七条　从事基因和细胞技术及产品研发、生产和服务的单位，应当对本单位基因和细胞技术及产品研发、生产和服务的安全负责，采取符合规定的生物安全风险防控措施，制定生物安全培训、跟踪检查、定期报告等工作制度，强化全过程管理。
从事基因和细胞技术及产品的研发、生产和服务涉及人类遗传资源的，应当遵守法律、行政法规的规定。
-/

/- 单位内部管理制度。有关单位建立培训、跟踪检查及定期报告制度 -/
def geneOrganisationGovernance (hasTrainingSystem hasFollowupInspectionSystem hasPeriodicReports: Bool) : Bool :=
  hasTrainingSystem && hasFollowupInspectionSystem && hasPeriodicReports

theorem geneOrganisationGovernanceRequires7 (hasTrainingSystem hasFollowupInspectionSystem hasPeriodicReports: Bool)
    (h : geneOrganisationGovernance hasTrainingSystem hasFollowupInspectionSystem hasPeriodicReports = true) : (hasPeriodicReports) = true := by
  cases hasTrainingSystem <;> cases hasFollowupInspectionSystem <;> cases hasPeriodicReports <;> simp_all [geneOrganisationGovernance]

example : geneOrganisationGovernance true true true = true := by decide
example : geneOrganisationGovernance true true false = false := by decide

/- 原文
第八条　本市统筹整合优势资源，完善政产学研医协同创新体系，鼓励社会力量投入基因和细胞领域的创新和产业发展，支持强强联合，促进产业集聚，推动形成上下游协同发展的产业链。
-/

/- 产业协同政策。统筹优势资源、完善协同创新体系并推动上下游协同 -/
def geneInnovationCoordination (coordinatesResources improvesInnovationCollaboration promotesSupplyChainCooperation: Bool) : Bool :=
  coordinatesResources && improvesInnovationCollaboration && promotesSupplyChainCooperation

theorem geneInnovationCoordinationRequires8 (coordinatesResources improvesInnovationCollaboration promotesSupplyChainCooperation: Bool)
    (h : geneInnovationCoordination coordinatesResources improvesInnovationCollaboration promotesSupplyChainCooperation = true) : (promotesSupplyChainCooperation) = true := by
  cases coordinatesResources <;> cases improvesInnovationCollaboration <;> cases promotesSupplyChainCooperation <;> simp_all [geneInnovationCoordination]

example : geneInnovationCoordination true true true = true := by decide
example : geneInnovationCoordination true true false = false := by decide

/- 原文
第九条　本市支持和推动基因和细胞产业的国际国内合作，支持以多种形式开展科技研发和产业发展交流，鼓励参与相关规则研究和制定，促进产业创新发展。
-/

/- 产业合作与交流。支持国内外产业合作，并以多种形式支持交流 -/
def geneIndustryCooperationPolicy (supportsDomesticCooperation supportsInternationalCooperation supportsMultipleExchangeFormats: Bool) : Bool :=
  supportsDomesticCooperation && supportsInternationalCooperation && supportsMultipleExchangeFormats

theorem geneIndustryCooperationPolicyRequires9 (supportsDomesticCooperation supportsInternationalCooperation supportsMultipleExchangeFormats: Bool)
    (h : geneIndustryCooperationPolicy supportsDomesticCooperation supportsInternationalCooperation supportsMultipleExchangeFormats = true) : (supportsDomesticCooperation && supportsInternationalCooperation) = true := by
  cases supportsDomesticCooperation <;> cases supportsInternationalCooperation <;> cases supportsMultipleExchangeFormats <;> simp_all [geneIndustryCooperationPolicy]

example : geneIndustryCooperationPolicy true true true = true := by decide
example : geneIndustryCooperationPolicy true true false = false := by decide

/- 原文
第十一条　开展细胞采集和储存业务的单位，应当建立符合国家规定的管理制度、质量控制体系和标准操作规程，配备符合规定的人员、场所、设施、设备和仪器，制定相应的应急处理预案。
开展细胞采集和储存业务，应当严格执行符合规定的技术操作规程和管理制度。
-/

/- 采集储存单位制度建设。开展相关业务的单位应有符合国家规定的管理制度和质量控制体系 -/
def cellServiceGovernance (nationallyCompliantManagement nationallyCompliantQualitySystem: Bool) : Bool :=
  nationallyCompliantManagement && nationallyCompliantQualitySystem

theorem cellServiceGovernanceRequires11 (nationallyCompliantManagement nationallyCompliantQualitySystem: Bool)
    (h : cellServiceGovernance nationallyCompliantManagement nationallyCompliantQualitySystem = true) : (nationallyCompliantQualitySystem) = true := by
  cases nationallyCompliantManagement <;> cases nationallyCompliantQualitySystem <;> simp_all [cellServiceGovernance]

example : cellServiceGovernance true true = true := by decide
example : cellServiceGovernance true false = false := by decide

/- 原文
第十三条　本市支持标准化、规范化的细胞储存平台和大数据建设，为开展相关研究、开发活动提供支持和服务。
鼓励企业、科研机构、高等学校、医疗机构根据自身条件和研发活动需要开展细胞保藏工作，并为其他单位开展相关研发活动提供便利。
-/

/- 公共支持目标。本市支持标准化规范化平台和大数据建设 -/
def cellStorageSupportPolicy (supportsStandardisedPlatform supportsDataDevelopment: Bool) : Bool :=
  supportsStandardisedPlatform && supportsDataDevelopment

theorem cellStorageSupportPolicyRequires13 (supportsStandardisedPlatform supportsDataDevelopment: Bool)
    (h : cellStorageSupportPolicy supportsStandardisedPlatform supportsDataDevelopment = true) : (supportsStandardisedPlatform) = true := by
  cases supportsStandardisedPlatform <;> cases supportsDataDevelopment <;> simp_all [cellStorageSupportPolicy]

example : cellStorageSupportPolicy true true = true := by decide
example : cellStorageSupportPolicy true false = false := by decide

/- 原文
第十五条　本市支持开展基因和细胞领域的基础研究，鼓励企业、科研机构、高等学校、医疗机构以及科研人员加强基因和细胞领域重大原创性研究和前沿交叉研究。
-/

/- 支持与鼓励的政策内容。支持基础研究并鼓励原创和交叉研究 -/
def geneResearchSupportScope (supportsBasicResearch encouragesOriginalResearch encouragesInterdisciplinaryResearch: Bool) : Bool :=
  supportsBasicResearch && encouragesOriginalResearch && encouragesInterdisciplinaryResearch

theorem geneResearchSupportScopeRequires15 (supportsBasicResearch encouragesOriginalResearch encouragesInterdisciplinaryResearch: Bool)
    (h : geneResearchSupportScope supportsBasicResearch encouragesOriginalResearch encouragesInterdisciplinaryResearch = true) : (supportsBasicResearch) = true := by
  cases supportsBasicResearch <;> cases encouragesOriginalResearch <;> cases encouragesInterdisciplinaryResearch <;> simp_all [geneResearchSupportScope]

example : geneResearchSupportScope true true true = true := by decide
example : geneResearchSupportScope true true false = false := by decide

/- 原文
第十七条　本市支持开展基因和细胞领域的应用研究。引导和鼓励产学研医合作开展以注册药品、医疗器械为目的的基因和细胞产品的临床试验。
-/

/- 应用研究政策。支持应用研究并引导鼓励产学研医合作开展面向注册的临床试验 -/
def geneClinicalCollaborationPolicy (supportsAppliedResearch encouragesRegistrationCollaboration: Bool) : Bool :=
  supportsAppliedResearch && encouragesRegistrationCollaboration

theorem geneClinicalCollaborationPolicyRequires17 (supportsAppliedResearch encouragesRegistrationCollaboration: Bool)
    (h : geneClinicalCollaborationPolicy supportsAppliedResearch encouragesRegistrationCollaboration = true) : (supportsAppliedResearch) = true := by
  cases supportsAppliedResearch <;> cases encouragesRegistrationCollaboration <;> simp_all [geneClinicalCollaborationPolicy]

example : geneClinicalCollaborationPolicy true true = true := by decide
example : geneClinicalCollaborationPolicy true false = false := by decide

/- 原文
第十八条　基因和细胞技术及产品的临床研究、临床试验，应当在三级医疗机构开展；国家另有规定的，从其规定。
市卫生健康、药品监管部门应当按照国家卫生健康、药品监管部门的要求，支持本市医疗机构申报备案，推动本市符合条件的医疗机构成为基因和细胞技术及产品的临床研究、临床试验的机构。
支持符合条件的医疗机构开展基因和细胞技术及产品的临床研究、临床试验。
-/

/- 临床机构等级。一般规则下为三级医疗机构，国家另有规定时须符合其规定 -/
def geneClinicalInstitutionRequirement (nationalException appliesNationalException tertiaryMedicalInstitution: Bool) : Bool :=
  (nationalException && appliesNationalException) || (!nationalException && tertiaryMedicalInstitution)

theorem geneClinicalInstitutionRequirementRequires18 (nationalException appliesNationalException tertiaryMedicalInstitution: Bool)
    (h : geneClinicalInstitutionRequirement nationalException appliesNationalException tertiaryMedicalInstitution = true) : (nationalException || tertiaryMedicalInstitution) = true := by
  cases nationalException <;> cases appliesNationalException <;> cases tertiaryMedicalInstitution <;> simp_all [geneClinicalInstitutionRequirement]

example : geneClinicalInstitutionRequirement true true true = true := by decide
example : geneClinicalInstitutionRequirement true false true = false := by decide

/- 原文
第十九条　开展基因和细胞技术及产品的临床研究、临床试验，应当事先按照国家和本市有关规定开展学术、伦理审查，严格执行符合规定的操作规程和管理制度，实行全过程质量管理和风险管控。
医疗机构主要负责人应当对相关的临床研究、临床试验工作全面负责。
-/

/- 临床项目事前审查。开展前按规定同时进行学术和伦理审查 -/
def genePriorClinicalReview (priorAcademicReview priorEthicsReview inAccordanceWithRules: Bool) : Bool :=
  priorAcademicReview && priorEthicsReview && inAccordanceWithRules

theorem genePriorClinicalReviewRequires19 (priorAcademicReview priorEthicsReview inAccordanceWithRules: Bool)
    (h : genePriorClinicalReview priorAcademicReview priorEthicsReview inAccordanceWithRules = true) : (priorAcademicReview && priorEthicsReview) = true := by
  cases priorAcademicReview <;> cases priorEthicsReview <;> cases inAccordanceWithRules <;> simp_all [genePriorClinicalReview]

example : genePriorClinicalReview true true true = true := by decide
example : genePriorClinicalReview true true false = false := by decide

/- 原文
第二十条　基因和细胞产品的临床试验应当符合国家关于药物、医疗器械临床试验质量管理的有关规定。基因和细胞技术临床研究中的制剂制备应当符合国家有关规定。
-/

/- 试验的国家规范适用。基因和细胞产品临床试验须符合国家药物及医疗器械临床试验质量管理有关规定 -/
def geneTrialExternalQualityCompliance (isTrialOfCoveredProduct satisfiesApplicableNationalTrialQualityRules: Bool) : Bool :=
  isTrialOfCoveredProduct && satisfiesApplicableNationalTrialQualityRules

theorem geneTrialExternalQualityComplianceRequires20 (isTrialOfCoveredProduct satisfiesApplicableNationalTrialQualityRules: Bool)
    (h : geneTrialExternalQualityCompliance isTrialOfCoveredProduct satisfiesApplicableNationalTrialQualityRules = true) : (satisfiesApplicableNationalTrialQualityRules) = true := by
  cases isTrialOfCoveredProduct <;> cases satisfiesApplicableNationalTrialQualityRules <;> simp_all [geneTrialExternalQualityCompliance]

example : geneTrialExternalQualityCompliance true true = true := by decide
example : geneTrialExternalQualityCompliance true false = false := by decide

/- 原文
第二十二条　基因和细胞产品临床试验期间，用于防治严重危及生命或者严重影响生存质量的疾病，且尚无有效防治手段或者与现有治疗手段相比有足够证据表明具有明显临床优势的创新药或者改良型新药等，申请人可以按照国家有关规定申请适用突破性治疗药物程序。
-/

/- 特殊程序申请主体与程序。就本条所规定的情形，申请人可按国家有关规定提出突破性程序申请 -/
def geneBreakthroughApplicationSubject (statutoryCase applicationByApplicant followsNationalProcedure: Bool) : Bool :=
  statutoryCase && applicationByApplicant && followsNationalProcedure

theorem geneBreakthroughApplicationSubjectRequires22 (statutoryCase applicationByApplicant followsNationalProcedure: Bool)
    (h : geneBreakthroughApplicationSubject statutoryCase applicationByApplicant followsNationalProcedure = true) : (followsNationalProcedure) = true := by
  cases statutoryCase <;> cases applicationByApplicant <;> cases followsNationalProcedure <;> simp_all [geneBreakthroughApplicationSubject]

example : geneBreakthroughApplicationSubject true true true = true := by decide
example : geneBreakthroughApplicationSubject true true false = false := by decide

/- 原文
第二十三条　基因和细胞产品临床试验期间，治疗严重危及生命且尚无有效治疗手段的疾病的药品，临床试验已有数据证实疗效并能预测其临床价值的，可以按照国家有关规定申请附条件批准。
-/

/- 附条件批准的申请。属于本条所规定的临床试验情形，可按国家有关规定申请附条件批准 -/
def geneConditionalAuthorisationProcedure (statutoryClinicalTrialCase conditionalApprovalApplication followsNationalProcedure: Bool) : Bool :=
  statutoryClinicalTrialCase && conditionalApprovalApplication && followsNationalProcedure

theorem geneConditionalAuthorisationProcedureRequires23 (statutoryClinicalTrialCase conditionalApprovalApplication followsNationalProcedure: Bool)
    (h : geneConditionalAuthorisationProcedure statutoryClinicalTrialCase conditionalApprovalApplication followsNationalProcedure = true) : (followsNationalProcedure) = true := by
  cases statutoryClinicalTrialCase <;> cases conditionalApprovalApplication <;> cases followsNationalProcedure <;> simp_all [geneConditionalAuthorisationProcedure]

example : geneConditionalAuthorisationProcedure true true true = true := by decide
example : geneConditionalAuthorisationProcedure true true false = false := by decide

/- 原文
第二十四条　纳入突破性治疗药物程序或者符合附条件批准的基因和细胞产品，在药品上市许可申请时，可以按照国家有关规定申请适用优先审评审批程序。
-/

/- 优先审评的申请节点。进入突破性治疗程序或符合附条件批准的产品，在上市许可申请时依法提出优先审评申请 -/
def genePriorityReviewApplication (inBreakthroughProcedure qualifiesConditionalApproval duringMarketingApplication followsNationalProcedure: Bool) : Bool :=
  (inBreakthroughProcedure || qualifiesConditionalApproval) && duringMarketingApplication && followsNationalProcedure

theorem genePriorityReviewApplicationRequires24 (inBreakthroughProcedure qualifiesConditionalApproval duringMarketingApplication followsNationalProcedure: Bool)
    (h : genePriorityReviewApplication inBreakthroughProcedure qualifiesConditionalApproval duringMarketingApplication followsNationalProcedure = true) : (duringMarketingApplication && followsNationalProcedure) = true := by
  cases inBreakthroughProcedure <;> cases qualifiesConditionalApproval <;> cases duringMarketingApplication <;> cases followsNationalProcedure <;> simp_all [genePriorityReviewApplication]

example : genePriorityReviewApplication true true true true = true := by decide
example : genePriorityReviewApplication true true true false = false := by decide

/- 原文
第二十五条　对正在开展临床试验的用于治疗严重危及生命且尚无有效治疗手段的疾病的基因和细胞产品，经医学观察可能获益，并且符合伦理原则的，经审查、知情同意后可以在开展临床试验的医疗机构内依法进行拓展性使用，或者开展拓展性临床试验。
-/

/- 审查与知情同意。满足条文其他前提时，依法开展所列活动须经审查和知情同意 -/
def geneExpandedAccessConsent (otherStatutoryCriteria reviewed consentInformed: Bool) : Bool :=
  otherStatutoryCriteria && reviewed && consentInformed

theorem geneExpandedAccessConsentRequires25 (otherStatutoryCriteria reviewed consentInformed: Bool)
    (h : geneExpandedAccessConsent otherStatutoryCriteria reviewed consentInformed = true) : (reviewed && consentInformed) = true := by
  cases otherStatutoryCriteria <;> cases reviewed <;> cases consentInformed <;> simp_all [geneExpandedAccessConsent]

example : geneExpandedAccessConsent true true true = true := by decide
example : geneExpandedAccessConsent true true false = false := by decide

/- 原文
第二十六条　市卫生健康、药品监管部门应当按照职责加强对基因和细胞产品拓展性使用和拓展性临床试验的监督管理，保障患者、受试者权益。
-/

/- 市级部门监管理由。卫生健康、药品监管部门按职责加强监管，并保障患者和受试者权益 -/
def geneExpandedAccessOversight (oversightWithinDuties protectsPatients protectsParticipants: Bool) : Bool :=
  oversightWithinDuties && protectsPatients && protectsParticipants

theorem geneExpandedAccessOversightRequires26 (oversightWithinDuties protectsPatients protectsParticipants: Bool)
    (h : geneExpandedAccessOversight oversightWithinDuties protectsPatients protectsParticipants = true) : (protectsPatients && protectsParticipants) = true := by
  cases oversightWithinDuties <;> cases protectsPatients <;> cases protectsParticipants <;> simp_all [geneExpandedAccessOversight]

example : geneExpandedAccessOversight true true true = true := by decide
example : geneExpandedAccessOversight true true false = false := by decide

/- 原文
第二十七条　基因和细胞产品拓展性使用和拓展性临床试验应当符合国家关于药物、医疗器械临床试验质量管理的有关规定。
-/

/- 国家临床试验质量规范适用。拓展性使用或拓展性临床试验均应符合所指国家质量管理规定 -/
def geneExpandedExternalTrialQuality (expandedUse expandedTrial followsNationalTrialQualityRules: Bool) : Bool :=
  (expandedUse || expandedTrial) && followsNationalTrialQualityRules

theorem geneExpandedExternalTrialQualityRequires27 (expandedUse expandedTrial followsNationalTrialQualityRules: Bool)
    (h : geneExpandedExternalTrialQuality expandedUse expandedTrial followsNationalTrialQualityRules = true) : (followsNationalTrialQualityRules) = true := by
  cases expandedUse <;> cases expandedTrial <;> cases followsNationalTrialQualityRules <;> simp_all [geneExpandedExternalTrialQuality]

example : geneExpandedExternalTrialQuality true true true = true := by decide
example : geneExpandedExternalTrialQuality true true false = false := by decide

/- 原文
第二十九条　基因检测机构在检测样本流转和检测信息传递过程中，应当采取去身份化等必要措施，保障基因信息的安全，保护受检者的隐私权。
-/

/- 受检者隐私权保护。样本流转及信息传递过程中，检测机构有采取必要措施保障信息安全与隐私的义务 -/
def genePersonalDataProtection (duringSampleTransfer duringInformationTransfer requiredSafeguards: Bool) : Bool :=
  (duringSampleTransfer || duringInformationTransfer) && requiredSafeguards

theorem genePersonalDataProtectionRequires29 (duringSampleTransfer duringInformationTransfer requiredSafeguards: Bool)
    (h : genePersonalDataProtection duringSampleTransfer duringInformationTransfer requiredSafeguards = true) : (duringSampleTransfer || duringInformationTransfer) = true := by
  cases duringSampleTransfer <;> cases duringInformationTransfer <;> cases requiredSafeguards <;> simp_all [genePersonalDataProtection]

example : genePersonalDataProtection true true true = true := by decide
example : genePersonalDataProtection true true false = false := by decide

/- 原文
第三十二条　支持医疗机构运用基因诊断技术辅助临床诊断。
-/

/- 医疗机构的支持范围。本条支持医疗机构将基因诊断用于辅助临床诊断 -/
def geneDiagnosticPolicyScope (medicalInstitution geneDiagnosisUsed clinicalDiagnosticSupport: Bool) : Bool :=
  medicalInstitution && geneDiagnosisUsed && clinicalDiagnosticSupport

theorem geneDiagnosticPolicyScopeRequires32 (medicalInstitution geneDiagnosisUsed clinicalDiagnosticSupport: Bool)
    (h : geneDiagnosticPolicyScope medicalInstitution geneDiagnosisUsed clinicalDiagnosticSupport = true) : (clinicalDiagnosticSupport) = true := by
  cases medicalInstitution <;> cases geneDiagnosisUsed <;> cases clinicalDiagnosticSupport <;> simp_all [geneDiagnosticPolicyScope]

example : geneDiagnosticPolicyScope true true true = true := by decide
example : geneDiagnosticPolicyScope true true false = false := by decide

/- 原文
第三十三条　经批准取得药品、医疗器械注册证书后，基因和细胞产品依法上市。
-/

/- 注册证书和上市程序。相关产品取得依法批准的注册证书后才依法上市 -/
def geneProductMarketAuthorisation (approvedRegistrationCertificate certificateBeforeMarketing legallyMarketed: Bool) : Bool :=
  approvedRegistrationCertificate && certificateBeforeMarketing && legallyMarketed

theorem geneProductMarketAuthorisationRequires33 (approvedRegistrationCertificate certificateBeforeMarketing legallyMarketed: Bool)
    (h : geneProductMarketAuthorisation approvedRegistrationCertificate certificateBeforeMarketing legallyMarketed = true) : (certificateBeforeMarketing) = true := by
  cases approvedRegistrationCertificate <;> cases certificateBeforeMarketing <;> cases legallyMarketed <;> simp_all [geneProductMarketAuthorisation]

example : geneProductMarketAuthorisation true true true = true := by decide
example : geneProductMarketAuthorisation true true false = false := by decide

/- 原文
第三十九条　市卫生健康、药品监管等部门按照职责组建市级专家委员会和伦理委员会，对基因和细胞技术及产品的临床研究、临床试验、制剂制备、质量控制、监督管理等提供专业支持。
-/

/- 市级委员会设立。有关部门按职责组建市级专家委员会和伦理委员会 -/
def geneExpertAndEthicsCommittees (withinDepartmentDuties establishesCityExpertCommittee establishesCityEthicsCommittee: Bool) : Bool :=
  withinDepartmentDuties && establishesCityExpertCommittee && establishesCityEthicsCommittee

theorem geneExpertAndEthicsCommitteesRequires39 (withinDepartmentDuties establishesCityExpertCommittee establishesCityEthicsCommittee: Bool)
    (h : geneExpertAndEthicsCommittees withinDepartmentDuties establishesCityExpertCommittee establishesCityEthicsCommittee = true) : (establishesCityExpertCommittee && establishesCityEthicsCommittee) = true := by
  cases withinDepartmentDuties <;> cases establishesCityExpertCommittee <;> cases establishesCityEthicsCommittee <;> simp_all [geneExpertAndEthicsCommittees]

example : geneExpertAndEthicsCommittees true true true = true := by decide
example : geneExpertAndEthicsCommittees true true false = false := by decide

/- 原文
第四十条　市级专家委员会按照市卫生健康、药品监管等部门对基因和细胞技术及产品研发的日常监管需要，及时了解发展状况和存在问题，提出政策建议，提供技术支撑；根据监管工作需要对机构已备案的基因和细胞研究项目按照国家有关规定进行审查和检查。
-/

/- 已备案项目的行政审查。专家委员会根据监管工作需要，按照国家规定审查检查已备案项目 -/
def geneFiledResearchProjectReview (oversightRequires reviewOfFiledProject followsNationalRules: Bool) : Bool :=
  oversightRequires && reviewOfFiledProject && followsNationalRules

theorem geneFiledResearchProjectReviewRequires40 (oversightRequires reviewOfFiledProject followsNationalRules: Bool)
    (h : geneFiledResearchProjectReview oversightRequires reviewOfFiledProject followsNationalRules = true) : (reviewOfFiledProject) = true := by
  cases oversightRequires <;> cases reviewOfFiledProject <;> cases followsNationalRules <;> simp_all [geneFiledResearchProjectReview]

example : geneFiledResearchProjectReview true true true = true := by decide
example : geneFiledResearchProjectReview true true false = false := by decide

/- 原文
第四十一条　市级伦理委员会针对本市基因和细胞技术及产品研发中的伦理问题进行研究；推动伦理审查规范化；根据监管工作需要对本市医疗机构伦理委员会工作进行检查，提出改进意见；接受本市医疗机构伦理委员会的咨询并提供工作指导；对从事伦理审查工作的人员进行培训。
-/

/- 伦理委员会咨询指导。市级伦理委员会接受本市医疗机构伦理委员会咨询并提供工作指导 -/
def geneEthicsOversightConsultation (receivesLocalCommitteeConsultation providesGuidance: Bool) : Bool :=
  receivesLocalCommitteeConsultation && providesGuidance

theorem geneEthicsOversightConsultationRequires41 (receivesLocalCommitteeConsultation providesGuidance: Bool)
    (h : geneEthicsOversightConsultation receivesLocalCommitteeConsultation providesGuidance = true) : (providesGuidance) = true := by
  cases receivesLocalCommitteeConsultation <;> cases providesGuidance <;> simp_all [geneEthicsOversightConsultation]

example : geneEthicsOversightConsultation true true = true := by decide
example : geneEthicsOversightConsultation true false = false := by decide

/- 原文
第四十三条　推动建立本市医疗机构伦理委员会协作审查机制，开展多中心临床研究、临床试验协作伦理审查，探索对多中心临床研究、临床试验实行伦理审查结果互认。
-/

/- 多中心伦理协作。推动收录的多中心事项开展协作伦理审查，并探索结果互认 -/
def geneMultiCentreEthicsReview (multiCentreResearch multiCentreTrial collaborativeEthicsReview: Bool) : Bool :=
  (multiCentreResearch || multiCentreTrial) && collaborativeEthicsReview

theorem geneMultiCentreEthicsReviewRequires43 (multiCentreResearch multiCentreTrial collaborativeEthicsReview: Bool)
    (h : geneMultiCentreEthicsReview multiCentreResearch multiCentreTrial collaborativeEthicsReview = true) : (multiCentreResearch || multiCentreTrial) = true := by
  cases multiCentreResearch <;> cases multiCentreTrial <;> cases collaborativeEthicsReview <;> simp_all [geneMultiCentreEthicsReview]

example : geneMultiCentreEthicsReview true true true = true := by decide
example : geneMultiCentreEthicsReview true true false = false := by decide

/- 原文
第四十九条　市发展改革、卫生健康、药品监管等部门应当采取必要措施，在各自职责范围内提高行政审批效率。
-/

/- 行政审批职责。相关市级部门在各自职责范围采取必要措施提高行政审批效率 -/
def geneApprovalEfficiencyDuty (withinDepartmentMandate necessaryMeasures improvesApprovalEfficiency: Bool) : Bool :=
  withinDepartmentMandate && necessaryMeasures && improvesApprovalEfficiency

theorem geneApprovalEfficiencyDutyRequires49 (withinDepartmentMandate necessaryMeasures improvesApprovalEfficiency: Bool)
    (h : geneApprovalEfficiencyDuty withinDepartmentMandate necessaryMeasures improvesApprovalEfficiency = true) : (withinDepartmentMandate) = true := by
  cases withinDepartmentMandate <;> cases necessaryMeasures <;> cases improvesApprovalEfficiency <;> simp_all [geneApprovalEfficiencyDuty]

example : geneApprovalEfficiencyDuty true true true = true := by decide
example : geneApprovalEfficiencyDuty true true false = false := by decide

/- 原文
第五十二条　鼓励金融机构为基因和细胞产业发展提供金融支持，加大信贷支持力度，降低企业的融资成本。
-/

/- 金融机构鼓励范围。鼓励提供产业金融支持，加大信贷支持并降低融资成本 -/
def geneFinancialSupportPolicy (financialSector supportsIndustry expandsCredit cutsFinancingCosts: Bool) : Bool :=
  financialSector && supportsIndustry && expandsCredit && cutsFinancingCosts

theorem geneFinancialSupportPolicyRequires52 (financialSector supportsIndustry expandsCredit cutsFinancingCosts: Bool)
    (h : geneFinancialSupportPolicy financialSector supportsIndustry expandsCredit cutsFinancingCosts = true) : (expandsCredit && cutsFinancingCosts) = true := by
  cases financialSector <;> cases supportsIndustry <;> cases expandsCredit <;> cases cutsFinancingCosts <;> simp_all [geneFinancialSupportPolicy]

example : geneFinancialSupportPolicy true true true true = true := by decide
example : geneFinancialSupportPolicy true true true false = false := by decide

/- 原文
第五十三条　鼓励保险公司开发基因和细胞产业相关的临床研究、临床试验责任保险、产品责任保险和商业健康保险等保险产品。
-/

/- 相关保险产品鼓励范围。鼓励保险公司开发临床研究或试验责任险、产品责任险和商业健康险等 -/
def geneLiabilityInsurancePolicy (insurer clinicalLiability productLiability commercialHealth: Bool) : Bool :=
  insurer && (clinicalLiability || productLiability || commercialHealth)

theorem geneLiabilityInsurancePolicyRequires53 (insurer clinicalLiability productLiability commercialHealth: Bool)
    (h : geneLiabilityInsurancePolicy insurer clinicalLiability productLiability commercialHealth = true) : (insurer) = true := by
  cases insurer <;> cases clinicalLiability <;> cases productLiability <;> cases commercialHealth <;> simp_all [geneLiabilityInsurancePolicy]

example : geneLiabilityInsurancePolicy true true true true = true := by decide
example : geneLiabilityInsurancePolicy true false false false = false := by decide

/- 原文
第五十四条　本市加强基因和细胞产业知识产权保护，强化部门协同配合，严厉打击侵犯知识产权行为，依法保障知识产权权利人的权益。
天津市滨海新区知识产权保护中心，按照国家有关规定对生物医药领域的专利提供专利预审服务。
鼓励金融、保险、投资等服务机构为基因和细胞企业提供知识产权质押融资、保险等知识产权金融服务。
-/

/- 专利预审服务。滨海新区知识产权保护中心依国家规定为生物医药专利提供预审 -/
def genePatentPreExamination (binhaiProtectionCentre biomedicalPatent followsNationalRules: Bool) : Bool :=
  binhaiProtectionCentre && biomedicalPatent && followsNationalRules

theorem genePatentPreExaminationRequires54 (binhaiProtectionCentre biomedicalPatent followsNationalRules: Bool)
    (h : genePatentPreExamination binhaiProtectionCentre biomedicalPatent followsNationalRules = true) : (followsNationalRules) = true := by
  cases binhaiProtectionCentre <;> cases biomedicalPatent <;> cases followsNationalRules <;> simp_all [genePatentPreExamination]

example : genePatentPreExamination true true true = true := by decide
example : genePatentPreExamination true true false = false := by decide

/- 原文
第五十七条　市卫生健康、药品监管、科技等部门应当按照职责，对医疗机构开展的基因和细胞技术及产品的临床研究、临床试验项目进行监督检查，对监督检查中发现的风险和问题及时处理，并督促指导整改。
-/

/- 监督发现问题后的处理。相关主管部门按职责及时处理监督检查发现的风险问题，并督促指导整改 -/
def geneSupervisionRectification (withinMandate timelyHandling supervisesRectification: Bool) : Bool :=
  withinMandate && timelyHandling && supervisesRectification

theorem geneSupervisionRectificationRequires57 (withinMandate timelyHandling supervisesRectification: Bool)
    (h : geneSupervisionRectification withinMandate timelyHandling supervisesRectification = true) : (timelyHandling && supervisesRectification) = true := by
  cases withinMandate <;> cases timelyHandling <;> cases supervisesRectification <;> simp_all [geneSupervisionRectification]

example : geneSupervisionRectification true true true = true := by decide
example : geneSupervisionRectification true true false = false := by decide

/- 原文
第五十八条　本市加强药品法定检验机构检验检测能力建设，按照有关规定开展基因和细胞产品的质量检验检测工作。
鼓励引进和建设具有资质的第三方检验检测机构，承担基因和细胞产品的质量检验检测工作。
-/

/- 第三方机构资质。本条鼓励建设和引进具有资质的第三方检验检测机构 -/
def geneQualityInstitutionQualification (thirdParty broughtInOrBuilt qualified: Bool) : Bool :=
  thirdParty && broughtInOrBuilt && qualified

theorem geneQualityInstitutionQualificationRequires58 (thirdParty broughtInOrBuilt qualified: Bool)
    (h : geneQualityInstitutionQualification thirdParty broughtInOrBuilt qualified = true) : (qualified) = true := by
  cases thirdParty <;> cases broughtInOrBuilt <;> cases qualified <;> simp_all [geneQualityInstitutionQualification]

example : geneQualityInstitutionQualification true true true = true := by decide
example : geneQualityInstitutionQualification true true false = false := by decide

/- 原文
第五十九条　各级人民政府及其有关部门、行业协会、新闻媒体等应当加强生物安全、药品安全宣传教育，开展生物安全、药品安全法律法规和相关知识宣传普及工作。
-/

/- 法治教育。有关单位开展生物安全和药品安全宣传教育，普及相关法律法规知识 -/
def geneLegalEducationTopics (biologicalSafetyLegalOutreach drugSafetyLegalOutreach: Bool) : Bool :=
  biologicalSafetyLegalOutreach && drugSafetyLegalOutreach

theorem geneLegalEducationTopicsRequires59 (biologicalSafetyLegalOutreach drugSafetyLegalOutreach: Bool)
    (h : geneLegalEducationTopics biologicalSafetyLegalOutreach drugSafetyLegalOutreach = true) : (drugSafetyLegalOutreach) = true := by
  cases biologicalSafetyLegalOutreach <;> cases drugSafetyLegalOutreach <;> simp_all [geneLegalEducationTopics]

example : geneLegalEducationTopics true true = true := by decide
example : geneLegalEducationTopics true false = false := by decide

/- 原文
第六十条　有关部门工作人员、科研人员、医护人员、管理人员在推动基因和细胞产业发展中，履职尽责、担当作为、锐意创新，但未能实现预期目标或者出现偏差失误，其工作未违反法律法规禁止性、义务性规定的，按照有关规定予以减轻或者免除责任。
-/

/- 履职创新中的责任减免。所列人员尽责履职等而未达预期或出现偏差时，须未违反禁止性义务性规定，依法减免 -/
def geneInnovationResponsibilityRelief (diligent innovative unmetGoals deviationOrMistake noViolation underApplicableRules: Bool) : Bool :=
  diligent && innovative && (unmetGoals || deviationOrMistake) && noViolation && underApplicableRules

theorem geneInnovationResponsibilityReliefRequires60 (diligent innovative unmetGoals deviationOrMistake noViolation underApplicableRules: Bool)
    (h : geneInnovationResponsibilityRelief diligent innovative unmetGoals deviationOrMistake noViolation underApplicableRules = true) : (noViolation && underApplicableRules) = true := by
  cases diligent <;> cases innovative <;> cases unmetGoals <;> cases deviationOrMistake <;> cases noViolation <;> cases underApplicableRules <;> simp_all [geneInnovationResponsibilityRelief]

example : geneInnovationResponsibilityRelief true true true true true true = true := by decide
example : geneInnovationResponsibilityRelief true true true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市基因和细胞产业促进条例»
