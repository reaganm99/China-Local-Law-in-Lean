import Std

/- 《天津市实施《中华人民共和国国防动员法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2014-12-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国国防动员法》办法»

/- 原文
第一条　为了贯彻实施《中华人民共和国国防动员法》，加强国防建设，增强国防动员力量，保障国防动员工作顺利进行，结合本市实际情况，制定本办法。
-/

/- 贯彻上位法的立法目的。制定本办法贯彻实施国防动员法，并保障相关工作顺利进行 -/
def civilMobilisationLegislativePurpose (implementsNationalStatute ensuresOrderlyWork: Bool) : Bool :=
  implementsNationalStatute && ensuresOrderlyWork

theorem civilMobilisationLegislativePurposeRequires1 (implementsNationalStatute ensuresOrderlyWork: Bool)
    (h : civilMobilisationLegislativePurpose implementsNationalStatute ensuresOrderlyWork = true) : (implementsNationalStatute) = true := by
  cases implementsNationalStatute <;> cases ensuresOrderlyWork <;> simp_all [civilMobilisationLegislativePurpose]

example : civilMobilisationLegislativePurpose true true = true := by decide
example : civilMobilisationLegislativePurpose true false = false := by decide

/- 原文
第二条　本市国防动员的准备、实施以及相关活动，适用本办法。
-/

/- 地域及活动适用范围。本市范围内的准备、实施或相关活动受本办法调整 -/
def civilMobilisationTerritorialScope (insideCity preparation implementation relatedActivity: Bool) : Bool :=
  insideCity && (preparation || implementation || relatedActivity)

theorem civilMobilisationTerritorialScopeRequires2 (insideCity preparation implementation relatedActivity: Bool)
    (h : civilMobilisationTerritorialScope insideCity preparation implementation relatedActivity = true) : (insideCity) = true := by
  cases insideCity <;> cases preparation <;> cases implementation <;> cases relatedActivity <;> simp_all [civilMobilisationTerritorialScope]

example : civilMobilisationTerritorialScope true true true true = true := by decide
example : civilMobilisationTerritorialScope true false false false = false := by decide

/- 原文
第三条　国防动员坚持平战结合、军民结合、寓军于民的方针，遵循统一领导、全民参与、长期准备、重点建设、统筹兼顾、有序高效的原则。
-/

/- 行政工作原则。统一领导、全民参与、统筹兼顾及有序高效均是条文明列的原则 -/
def civilMobilisationGovernancePrinciples (unifiedLeadership publicParticipation balancedCoordination orderlyAndEfficient: Bool) : Bool :=
  unifiedLeadership && publicParticipation && balancedCoordination && orderlyAndEfficient

theorem civilMobilisationGovernancePrinciplesRequires3 (unifiedLeadership publicParticipation balancedCoordination orderlyAndEfficient: Bool)
    (h : civilMobilisationGovernancePrinciples unifiedLeadership publicParticipation balancedCoordination orderlyAndEfficient = true) : (unifiedLeadership && publicParticipation) = true := by
  cases unifiedLeadership <;> cases publicParticipation <;> cases balancedCoordination <;> cases orderlyAndEfficient <;> simp_all [civilMobilisationGovernancePrinciples]

example : civilMobilisationGovernancePrinciples true true true true = true := by decide
example : civilMobilisationGovernancePrinciples true true true false = false := by decide

/- 原文
第五条　鼓励企业事业单位、社会团体、其他组织和公民为国防动员活动提供支持和协助。
-/

/- 鼓励参与的主体。鼓励企事业单位、社会团体、其他组织及公民提供支持协助 -/
def civilMobilisationEncouragedSupport (enterpriseOrInstitution communityAssociation otherOrganisation citizen providesSupportOrAssistance: Bool) : Bool :=
  (enterpriseOrInstitution || communityAssociation || otherOrganisation || citizen) && providesSupportOrAssistance

theorem civilMobilisationEncouragedSupportRequires5 (enterpriseOrInstitution communityAssociation otherOrganisation citizen providesSupportOrAssistance: Bool)
    (h : civilMobilisationEncouragedSupport enterpriseOrInstitution communityAssociation otherOrganisation citizen providesSupportOrAssistance = true) : (providesSupportOrAssistance) = true := by
  cases enterpriseOrInstitution <;> cases communityAssociation <;> cases otherOrganisation <;> cases citizen <;> cases providesSupportOrAssistance <;> simp_all [civilMobilisationEncouragedSupport]

example : civilMobilisationEncouragedSupport true true true true true = true := by decide
example : civilMobilisationEncouragedSupport true true true true false = false := by decide

/- 原文
第六条　市人民政府和天津警备区领导本市的国防动员工作。
-/

/- 领导职责。市人民政府与天津警备区领导本市国防动员工作 -/
def civilMobilisationCityLeadership (ledByMunicipalGovernment ledByTianjinGarrison: Bool) : Bool :=
  ledByMunicipalGovernment && ledByTianjinGarrison

theorem civilMobilisationCityLeadershipRequires6 (ledByMunicipalGovernment ledByTianjinGarrison: Bool)
    (h : civilMobilisationCityLeadership ledByMunicipalGovernment ledByTianjinGarrison = true) : (ledByMunicipalGovernment) = true := by
  cases ledByMunicipalGovernment <;> cases ledByTianjinGarrison <;> simp_all [civilMobilisationCityLeadership]

example : civilMobilisationCityLeadership true true = true := by decide
example : civilMobilisationCityLeadership true false = false := by decide

/- 原文
第七条　市和区县国防动员委员会在上级国防动员委员会、本级人民政府和同级军事机关的领导下，负责组织、指导、协调本行政区域内国防动员工作。
市和区县国防动员委员会成员单位在本级国防动员委员会的统一组织、指导、协调下，负责具体承办国防动员工作。
-/

/- 市及区县委员会工作职责。有关委员会负责组织指导协调，成员单位在其统一安排下具体承办 -/
def civilMobilisationCommitteeCoordination (organises guides coordinates memberUnitsImplement: Bool) : Bool :=
  organises && guides && coordinates && memberUnitsImplement

theorem civilMobilisationCommitteeCoordinationRequires7 (organises guides coordinates memberUnitsImplement: Bool)
    (h : civilMobilisationCommitteeCoordination organises guides coordinates memberUnitsImplement = true) : (coordinates && memberUnitsImplement) = true := by
  cases organises <;> cases guides <;> cases coordinates <;> cases memberUnitsImplement <;> simp_all [civilMobilisationCommitteeCoordination]

example : civilMobilisationCommitteeCoordination true true true true = true := by decide
example : civilMobilisationCommitteeCoordination true true true false = false := by decide

/- 原文
第八条　市和区县国防动员委员会办事机构，承担本级国防动员委员会的日常工作。
-/

/- 办事机构的同级关系。市和区县委员会办事机构承担本级委员会日常工作 -/
def civilMobilisationCommitteeRoutineWork (committeeOffice sameLevelRoutineWork: Bool) : Bool :=
  committeeOffice && sameLevelRoutineWork

theorem civilMobilisationCommitteeRoutineWorkRequires8 (committeeOffice sameLevelRoutineWork: Bool)
    (h : civilMobilisationCommitteeRoutineWork committeeOffice sameLevelRoutineWork = true) : (sameLevelRoutineWork) = true := by
  cases committeeOffice <;> cases sameLevelRoutineWork <;> simp_all [civilMobilisationCommitteeRoutineWork]

example : civilMobilisationCommitteeRoutineWork true true = true := by decide
example : civilMobilisationCommitteeRoutineWork true false = false := by decide

/- 原文
第九条　乡镇人民政府、街道办事处，在区县国防动员委员会的指导下，完成相应的国防动员任务。
-/

/- 乡镇及街道的指导关系。乡镇政府或街道办完成相应任务须受区县委员会指导 -/
def civilMobilisationLocalGuidance (townGovernment subdistrictOffice districtOrCountyCommitteeGuides: Bool) : Bool :=
  (townGovernment || subdistrictOffice) && districtOrCountyCommitteeGuides

theorem civilMobilisationLocalGuidanceRequires9 (townGovernment subdistrictOffice districtOrCountyCommitteeGuides: Bool)
    (h : civilMobilisationLocalGuidance townGovernment subdistrictOffice districtOrCountyCommitteeGuides = true) : (districtOrCountyCommitteeGuides) = true := by
  cases townGovernment <;> cases subdistrictOffice <;> cases districtOrCountyCommitteeGuides <;> simp_all [civilMobilisationLocalGuidance]

example : civilMobilisationLocalGuidance true true true = true := by decide
example : civilMobilisationLocalGuidance true true false = false := by decide

/- 原文
第十条　市和区县国防动员委员会在履行支援保障战争职能的同时，积极参加突发事件预防和处置工作。
市和区县国防动员委员会办事机构，应当根据担负的应急任务，建立与本级政府应急机制相衔接的日常联系、协调会商、信息共享、通用物资联合储备保障等制度，组织国防动员专业应急力量参加应急救援和处置工作。
军事机关和政府有关部门应当加强突发事件信息的沟通交流，建立健全分级对应的信息共享机制。
国防动员专业应急力量，应当将应急处置和救援课目列入训练内容，依照有关法律、法规以及上级命令，参加突发事件的应急救援和处置工作。
-/

/- 突发事件日常联系制度。委员会办事机构依应急任务建立与本级政府应急机制衔接的日常联系及会商制度 -/
def civilMobilisationEmergencyCoordination (routineLiaison consultationSystem connectedToSameLevelEmergencyMechanism: Bool) : Bool :=
  routineLiaison && consultationSystem && connectedToSameLevelEmergencyMechanism

theorem civilMobilisationEmergencyCoordinationRequires10 (routineLiaison consultationSystem connectedToSameLevelEmergencyMechanism: Bool)
    (h : civilMobilisationEmergencyCoordination routineLiaison consultationSystem connectedToSameLevelEmergencyMechanism = true) : (connectedToSameLevelEmergencyMechanism) = true := by
  cases routineLiaison <;> cases consultationSystem <;> cases connectedToSameLevelEmergencyMechanism <;> simp_all [civilMobilisationEmergencyCoordination]

example : civilMobilisationEmergencyCoordination true true true = true := by decide
example : civilMobilisationEmergencyCoordination true true false = false := by decide

/- 原文
第十二条　国防动员总体计划和国防动员总体实施预案，由市和区县国防动员委员会组织编制，报同级人民政府、军事机关审批后，报上一级国防动员委员会备案。
国防动员专项计划和国防动员专项实施预案，由市和区县国防动员委员会办事机构编制，报同级国防动员委员会审批后实施，并报上一级国防动员委员会办事机构备案。
-/

/- 总体文件的审批备案顺序。总体文件经同级政府及军事机关审批后报上一级委员会备案 -/
def civilMobilisationGeneralPlanFiling (sameLevelGovernmentApproval sameLevelMilitaryAuthorityApproval upperCommitteeFilingAfterApprovals: Bool) : Bool :=
  sameLevelGovernmentApproval && sameLevelMilitaryAuthorityApproval && upperCommitteeFilingAfterApprovals

theorem civilMobilisationGeneralPlanFilingRequires12 (sameLevelGovernmentApproval sameLevelMilitaryAuthorityApproval upperCommitteeFilingAfterApprovals: Bool)
    (h : civilMobilisationGeneralPlanFiling sameLevelGovernmentApproval sameLevelMilitaryAuthorityApproval upperCommitteeFilingAfterApprovals = true) : (sameLevelGovernmentApproval && sameLevelMilitaryAuthorityApproval) = true := by
  cases sameLevelGovernmentApproval <;> cases sameLevelMilitaryAuthorityApproval <;> cases upperCommitteeFilingAfterApprovals <;> simp_all [civilMobilisationGeneralPlanFiling]

example : civilMobilisationGeneralPlanFiling true true true = true := by decide
example : civilMobilisationGeneralPlanFiling true true false = false := by decide

/- 原文
第十三条　市和区县国防动员委员会，定期组织国防动员工作综合检查。根据工作需要，市和区县国防动员委员会办事机构组织国防动员工作专项检查。
-/

/- 专项检查职责。办事机构根据工作需要组织专项检查 -/
def civilMobilisationSpecialAdministrativeInspection (requiredForWork organisedByCommitteeOffice: Bool) : Bool :=
  requiredForWork && organisedByCommitteeOffice

theorem civilMobilisationSpecialAdministrativeInspectionRequires13 (requiredForWork organisedByCommitteeOffice: Bool)
    (h : civilMobilisationSpecialAdministrativeInspection requiredForWork organisedByCommitteeOffice = true) : (organisedByCommitteeOffice) = true := by
  cases requiredForWork <;> cases organisedByCommitteeOffice <;> simp_all [civilMobilisationSpecialAdministrativeInspection]

example : civilMobilisationSpecialAdministrativeInspection true true = true := by decide
example : civilMobilisationSpecialAdministrativeInspection true false = false := by decide

/- 原文
第二十条　市和区县人民政府兵役机关，负责组织本行政区域预备役人员的储备工作。
市和区县人民政府应当完善预备役人员储备的相关制度，按照规定提供训练场地、装备器材、物资经费等方面的支持和保障。
-/

/- 相关制度建设职责。市及区县政府在各自层级完善预备役人员储备相关制度 -/
def civilMobilisationReserveAdministration (municipalGovernment districtOrCountyGovernment improvesReservePersonnelSystem: Bool) : Bool :=
  (municipalGovernment || districtOrCountyGovernment) && improvesReservePersonnelSystem

theorem civilMobilisationReserveAdministrationRequires20 (municipalGovernment districtOrCountyGovernment improvesReservePersonnelSystem: Bool)
    (h : civilMobilisationReserveAdministration municipalGovernment districtOrCountyGovernment improvesReservePersonnelSystem = true) : (improvesReservePersonnelSystem) = true := by
  cases municipalGovernment <;> cases districtOrCountyGovernment <;> cases improvesReservePersonnelSystem <;> simp_all [civilMobilisationReserveAdministration]

example : civilMobilisationReserveAdministration true true true = true := by decide
example : civilMobilisationReserveAdministration true true false = false := by decide

/- 原文
第二十二条　预备役人员参加军事演习、军事训练、抢险救灾、战备执勤、大型活动安全保卫等任务时，所在单位应当为其提供条件，并保障相关福利待遇。
从事交通运输的单位和个人，应当优先运送执行任务的人员。
-/

/- 执行所列任务时所在单位的福利义务。预备役人员参加所列任务期间，所在单位应提供条件并保障相关福利待遇 -/
def civilMobilisationEmployeeBenefits (coveredDuty employerProvidesConditions employerProtectsBenefits: Bool) : Bool :=
  coveredDuty && employerProvidesConditions && employerProtectsBenefits

theorem civilMobilisationEmployeeBenefitsRequires22 (coveredDuty employerProvidesConditions employerProtectsBenefits: Bool)
    (h : civilMobilisationEmployeeBenefits coveredDuty employerProvidesConditions employerProtectsBenefits = true) : (employerProtectsBenefits) = true := by
  cases coveredDuty <;> cases employerProvidesConditions <;> cases employerProtectsBenefits <;> simp_all [civilMobilisationEmployeeBenefits]

example : civilMobilisationEmployeeBenefits true true true = true := by decide
example : civilMobilisationEmployeeBenefits true true false = false := by decide

/- 原文
第二十七条　承担战略物资储备任务的单位，依法享受国家规定的补贴和其他政策优惠。
-/

/- 储备任务的国家规定补贴。承担条文所列储备任务的单位依法享有国家规定补贴和其他政策优惠 -/
def civilMobilisationStatutorySubsidy (holdsStatutoryReserveAssignment claimsNationalSubsidy claimsOtherNationalPreference: Bool) : Bool :=
  holdsStatutoryReserveAssignment && (claimsNationalSubsidy || claimsOtherNationalPreference)

theorem civilMobilisationStatutorySubsidyRequires27 (holdsStatutoryReserveAssignment claimsNationalSubsidy claimsOtherNationalPreference: Bool)
    (h : civilMobilisationStatutorySubsidy holdsStatutoryReserveAssignment claimsNationalSubsidy claimsOtherNationalPreference = true) : (holdsStatutoryReserveAssignment) = true := by
  cases holdsStatutoryReserveAssignment <;> cases claimsNationalSubsidy <;> cases claimsOtherNationalPreference <;> simp_all [civilMobilisationStatutorySubsidy]

example : civilMobilisationStatutorySubsidy true true true = true := by decide
example : civilMobilisationStatutorySubsidy true false false = false := by decide

/- 原文
第二十九条　本市行政区域内承担转产、扩大生产军品和维修保障任务的企业事业单位，应当根据所担负的国防动员任务，做好战时转产、扩大生产各项准备。接到市国防动员委员会命令后，应当按照军事订货合同和转产、扩大生产要求，按时交付订货，协助军队完成维修保障任务。
因承担转产、扩大生产军品任务造成直接经济损失的企业事业单位，应当得到补偿。
-/

/- 承担任务导致直接经济损失的补偿。企事业单位因承担条文规定任务造成直接经济损失时，依法取得补偿 -/
def civilMobilisationDirectLossCompensation (enterpriseOrPublicInstitution lossCausedByStatutoryTask directEconomicLoss: Bool) : Bool :=
  enterpriseOrPublicInstitution && lossCausedByStatutoryTask && directEconomicLoss

theorem civilMobilisationDirectLossCompensationRequires29 (enterpriseOrPublicInstitution lossCausedByStatutoryTask directEconomicLoss: Bool)
    (h : civilMobilisationDirectLossCompensation enterpriseOrPublicInstitution lossCausedByStatutoryTask directEconomicLoss = true) : (directEconomicLoss) = true := by
  cases enterpriseOrPublicInstitution <;> cases lossCausedByStatutoryTask <;> cases directEconomicLoss <;> simp_all [civilMobilisationDirectLossCompensation]

example : civilMobilisationDirectLossCompensation true true true = true := by decide
example : civilMobilisationDirectLossCompensation true true false = false := by decide

/- 原文
第三十条　市和区县人民政府及其有关部门，应当按照国防保密的要求，对军品科研、生产单位采取必要的安全措施。
-/

/- 机关的保密职责。市和区县政府及有关部门履行本条职责时遵守国防保密要求 -/
def civilMobilisationPublicConfidentialityDuty (coveredAuthority followsDefenceConfidentialityRequirements: Bool) : Bool :=
  coveredAuthority && followsDefenceConfidentialityRequirements

theorem civilMobilisationPublicConfidentialityDutyRequires30 (coveredAuthority followsDefenceConfidentialityRequirements: Bool)
    (h : civilMobilisationPublicConfidentialityDuty coveredAuthority followsDefenceConfidentialityRequirements = true) : (followsDefenceConfidentialityRequirements) = true := by
  cases coveredAuthority <;> cases followsDefenceConfidentialityRequirements <;> simp_all [civilMobilisationPublicConfidentialityDuty]

example : civilMobilisationPublicConfidentialityDuty true true = true := by decide
example : civilMobilisationPublicConfidentialityDuty true false = false := by decide

/- 原文
第三十三条　战争灾害发生时，市和区县人民政府应当迅速启动应急救助机制，组织各类专业力量展开抢救抢修行动，发动群众开展自救互救，尽快消除战争灾害后果，减少灾害造成的损失，恢复正常生产生活秩序。
-/

/- 战争灾害应急救助责任。战争灾害发生时，市和区县政府应迅速启动应急救助机制 -/
def civilMobilisationDisasterReliefMechanism (warDisasterOccurs competentLocalGovernment promptlyActivatesRelief: Bool) : Bool :=
  warDisasterOccurs && competentLocalGovernment && promptlyActivatesRelief

theorem civilMobilisationDisasterReliefMechanismRequires33 (warDisasterOccurs competentLocalGovernment promptlyActivatesRelief: Bool)
    (h : civilMobilisationDisasterReliefMechanism warDisasterOccurs competentLocalGovernment promptlyActivatesRelief = true) : (promptlyActivatesRelief) = true := by
  cases warDisasterOccurs <;> cases competentLocalGovernment <;> cases promptlyActivatesRelief <;> simp_all [civilMobilisationDisasterReliefMechanism]

example : civilMobilisationDisasterReliefMechanism true true true = true := by decide
example : civilMobilisationDisasterReliefMechanism true true false = false := by decide

/- 原文
第三十四条　国家决定实施国防动员后，市和区县人民政府应当根据支援军队作战、预防与救助战争灾害以及协助维护社会秩序等国防勤务的需要，明确担负国防勤务公民和组织的数量规模、专业种类、组织方式、具体任务和相关保障。
被确定担负国防勤务的组织和人员，应当按照政府和军事机关明确的任务，积极参加国防勤务。担负国防勤务人员的所在单位应当给予支持和协助。
-/

/- 担负国防勤务人员所在单位的协助责任。人员被确定担负勤务时，其所在单位应给予支持及协助 -/
def civilMobilisationEmployerAssistance (assignedCivilDuty employerSupports employerAssists: Bool) : Bool :=
  assignedCivilDuty && employerSupports && employerAssists

theorem civilMobilisationEmployerAssistanceRequires34 (assignedCivilDuty employerSupports employerAssists: Bool)
    (h : civilMobilisationEmployerAssistance assignedCivilDuty employerSupports employerAssists = true) : (employerSupports && employerAssists) = true := by
  cases assignedCivilDuty <;> cases employerSupports <;> cases employerAssists <;> simp_all [civilMobilisationEmployerAssistance]

example : civilMobilisationEmployerAssistance true true true = true := by decide
example : civilMobilisationEmployerAssistance true true false = false := by decide

/- 原文
第三十六条　市和区县国防动员委员会办事机构，根据上级要求和国防动员任务需要，编制专业保障队伍的组建计划，报本级国防动员委员会批准后实施。
-/

/- 组建计划的批准程序。办事机构编制组建计划并在本级委员会批准后实施 -/
def civilMobilisationCommitteePlanApproval (preparedByCommitteeOffice sameLevelCommitteeApproved approvalBeforeImplementation: Bool) : Bool :=
  preparedByCommitteeOffice && sameLevelCommitteeApproved && approvalBeforeImplementation

theorem civilMobilisationCommitteePlanApprovalRequires36 (preparedByCommitteeOffice sameLevelCommitteeApproved approvalBeforeImplementation: Bool)
    (h : civilMobilisationCommitteePlanApproval preparedByCommitteeOffice sameLevelCommitteeApproved approvalBeforeImplementation = true) : (sameLevelCommitteeApproved && approvalBeforeImplementation) = true := by
  cases preparedByCommitteeOffice <;> cases sameLevelCommitteeApproved <;> cases approvalBeforeImplementation <;> simp_all [civilMobilisationCommitteePlanApproval]

example : civilMobilisationCommitteePlanApproval true true true = true := by decide
example : civilMobilisationCommitteePlanApproval true true false = false := by decide

/- 原文
第三十八条　被征用的物资器材需要进行军事改造的，由市和区县人民政府会同军事机关组织承担改造任务的单位，按照使用需求进行改造。
被征用民用资源的返还和补偿工作，由区县人民政府组织落实。
-/

/- 民用资源返还补偿职责。区县政府组织落实被征用民用资源的返还和补偿工作 -/
def civilMobilisationCivilResourceRestitution (districtOrCountyOrganises returnArranged compensationArranged: Bool) : Bool :=
  districtOrCountyOrganises && returnArranged && compensationArranged

theorem civilMobilisationCivilResourceRestitutionRequires38 (districtOrCountyOrganises returnArranged compensationArranged: Bool)
    (h : civilMobilisationCivilResourceRestitution districtOrCountyOrganises returnArranged compensationArranged = true) : (returnArranged && compensationArranged) = true := by
  cases districtOrCountyOrganises <;> cases returnArranged <;> cases compensationArranged <;> simp_all [civilMobilisationCivilResourceRestitution]

example : civilMobilisationCivilResourceRestitution true true true = true := by decide
example : civilMobilisationCivilResourceRestitution true true false = false := by decide

/- 原文
第四十条　国防动员委员会领导成员，国防动员委员会办事机构、成员单位的负责人，与国防密切相关的企业事业单位负责人，应当增强国防意识，履行国防教育职责。
民兵、预备役人员、兵员征集对象，应当按照规定定期接受国防动员教育。
-/

/- 负责人教育职责。所列组织机构或有关企事业单位负责人应履行国防教育职责 -/
def civilMobilisationEducationResponsibility (coveredLeader nationalDefenceAwareness fulfilsEducationDuties: Bool) : Bool :=
  coveredLeader && nationalDefenceAwareness && fulfilsEducationDuties

theorem civilMobilisationEducationResponsibilityRequires40 (coveredLeader nationalDefenceAwareness fulfilsEducationDuties: Bool)
    (h : civilMobilisationEducationResponsibility coveredLeader nationalDefenceAwareness fulfilsEducationDuties = true) : (fulfilsEducationDuties) = true := by
  cases coveredLeader <;> cases nationalDefenceAwareness <;> cases fulfilsEducationDuties <;> simp_all [civilMobilisationEducationResponsibility]

example : civilMobilisationEducationResponsibility true true true = true := by decide
example : civilMobilisationEducationResponsibility true true false = false := by decide

/- 原文
第四十一条　国家决定实施国防动员后，国务院、中央军事委员会决定在本市范围内的部分地区实行特别措施的，由市人民政府和天津警备区组织实施。
市人民政府和天津警备区应当将实施特别措施的区域和时限向社会公告。
特别措施实施区域内的组织和个人在规定的时限内，应当服从组织实施特别措施的机关的管理。
-/

/- 特别措施的公众公告。组织实施机关应公告实施区域和时限 -/
def civilMobilisationSpecialMeasuresPublicNotice (municipalityAndGarrison announceArea announceDuration: Bool) : Bool :=
  municipalityAndGarrison && announceArea && announceDuration

theorem civilMobilisationSpecialMeasuresPublicNoticeRequires41 (municipalityAndGarrison announceArea announceDuration: Bool)
    (h : civilMobilisationSpecialMeasuresPublicNotice municipalityAndGarrison announceArea announceDuration = true) : (announceArea && announceDuration) = true := by
  cases municipalityAndGarrison <;> cases announceArea <;> cases announceDuration <;> simp_all [civilMobilisationSpecialMeasuresPublicNotice]

example : civilMobilisationSpecialMeasuresPublicNotice true true true = true := by decide
example : civilMobilisationSpecialMeasuresPublicNotice true true false = false := by decide

/- 原文
第四十二条　国务院、中央军事委员会决定不再需要实行特别措施时，市人民政府和天津警备区应当及时终止。
-/

/- 特别措施的终止程序。国务院、中央军委决定不再实行特别措施时，市政府及天津警备区应及时终止 -/
def civilMobilisationEndSpecialMeasures (nationalDecisionNoLongerNeeded cityAndGarrisonTerminate timely: Bool) : Bool :=
  nationalDecisionNoLongerNeeded && cityAndGarrisonTerminate && timely

theorem civilMobilisationEndSpecialMeasuresRequires42 (nationalDecisionNoLongerNeeded cityAndGarrisonTerminate timely: Bool)
    (h : civilMobilisationEndSpecialMeasures nationalDecisionNoLongerNeeded cityAndGarrisonTerminate timely = true) : (nationalDecisionNoLongerNeeded && timely) = true := by
  cases nationalDecisionNoLongerNeeded <;> cases cityAndGarrisonTerminate <;> cases timely <;> simp_all [civilMobilisationEndSpecialMeasures]

example : civilMobilisationEndSpecialMeasures true true true = true := by decide
example : civilMobilisationEndSpecialMeasures true true false = false := by decide

/- 原文
第四十三条　违反本办法规定，在承建的贯彻国防要求的建设项目中未按照国防要求和技术规范、标准进行设计或者施工、生产的，由市或者区县人民政府责令限期改正；逾期不改的，强制其履行义务，并可按照《天津市建设工程质量管理条例》的有关规定处以罚款。
-/

/- 逾期未改的行政程序。所列违反建设项目规范行为，先由市或区县政府责令限期改正，逾期未改才强制履行 -/
def civilMobilisationCorrectionDeadline (coveredViolation orderedByCityOrDistrict deadlineExpired uncorrected: Bool) : Bool :=
  coveredViolation && orderedByCityOrDistrict && deadlineExpired && uncorrected

theorem civilMobilisationCorrectionDeadlineRequires43 (coveredViolation orderedByCityOrDistrict deadlineExpired uncorrected: Bool)
    (h : civilMobilisationCorrectionDeadline coveredViolation orderedByCityOrDistrict deadlineExpired uncorrected = true) : (orderedByCityOrDistrict && deadlineExpired && uncorrected) = true := by
  cases coveredViolation <;> cases orderedByCityOrDistrict <;> cases deadlineExpired <;> cases uncorrected <;> simp_all [civilMobilisationCorrectionDeadline]

example : civilMobilisationCorrectionDeadline true true true true = true := by decide
example : civilMobilisationCorrectionDeadline true true true false = false := by decide

/- 原文
第四十六条　本办法自2015年2月1日起施行。
- 1930 -
- 1929 -
-/

/- 施行日。从2015年2月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def civilMobilisationCommencedBy (date : Nat) : Prop :=
  20150201 ≤ date

theorem civilMobilisationCommencementBoundary :
    civilMobilisationCommencedBy 20150201 ∧ ¬ civilMobilisationCommencedBy 20150131 := by
  unfold civilMobilisationCommencedBy
  decide

example : civilMobilisationCommencedBy 20150201 := by
  unfold civilMobilisationCommencedBy
  decide
example : ¬ civilMobilisationCommencedBy 20150131 := by
  unfold civilMobilisationCommencedBy
  decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国国防动员法》办法»


/- 《天津市实施《中华人民共和国国防动员法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2014-12-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国国防动员法》办法».Extra14

/- 原文
第十四条　市和区县国防动员委员会，应当根据国防动员实施预案，按计划组织国防动员演练。
国防动员演练可以专门进行，也可以结合军队演习和应急演练进行。
市和区县国防动员委员会，应当组织任务单位、保障对象进行供需对接训练。
军队有关部门应当将国防动员实施预案纳入战备计划，按照职责组织实施。
-/

/- 按照预案组织法定演练的行政职责。市区县国防动员委员会依据实施预案按计划组织 -/
def mobilizationCommitteeAdministrativeResponsibility (municipalDistrictCountyCommittee validImplementationPlan scheduledAdministrativeOrganization : Bool) : Bool :=
  municipalDistrictCountyCommittee && validImplementationPlan && scheduledAdministrativeOrganization

theorem mobilizationCommitteeAdministrativeResponsibilityBoundary :
    mobilizationCommitteeAdministrativeResponsibility true true true = true ∧ mobilizationCommitteeAdministrativeResponsibility true true false = false := by decide

example : mobilizationCommitteeAdministrativeResponsibility true true true = true := by decide
example : mobilizationCommitteeAdministrativeResponsibility true true false = false := by decide

/- 原文
第三十二条　市和区县人民政府及军事机关，应当制定人员、物资疏散隐蔽方案，定期组织训练演练。
-/

/- 政府及军事机关法定预案职责。市区县政府及军事机关承担条列人员物资预案的制定与定期组织职责 -/
def governmentCoordinationForPreparedness (municipalDistrictCountyGovernment militaryAuthority preparednessPlan regularAdministrativeReview : Bool) : Bool :=
  (municipalDistrictCountyGovernment || militaryAuthority) && preparednessPlan && regularAdministrativeReview

theorem governmentCoordinationForPreparednessBoundary :
    governmentCoordinationForPreparedness true true true true = true ∧ governmentCoordinationForPreparedness true true true false = false := by decide

example : governmentCoordinationForPreparedness true true true true = true := by decide
example : governmentCoordinationForPreparedness true true true false = false := by decide

/- 原文
第三十五条　交通运输、邮政、电信、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、新闻媒体、国防科研生产和市政设施保障等单位，应当依法担负国防勤务。
前款规定的单位，平时应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，配备相关专业技术装备器材，定期进行训练演练，提高专业保障队伍快速动员和执行国防勤务能力。
-/

/- 承担国防勤务的法定行业主体。条列服务保障单位依法履行法定国防勤务 -/
def civilianEntitiesNationalServiceDuty (listedCivilSupportEntity statutoryNationalServiceDuty : Bool) : Bool :=
  listedCivilSupportEntity && statutoryNationalServiceDuty

theorem civilianEntitiesNationalServiceDutyBoundary :
    civilianEntitiesNationalServiceDuty true true = true ∧ civilianEntitiesNationalServiceDuty true false = false := by decide

example : civilianEntitiesNationalServiceDuty true true = true := by decide
example : civilianEntitiesNationalServiceDuty true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国国防动员法》办法».Extra14
