import Std

/- 《克孜勒苏柯尔克孜自治州乡村环境治理条例》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2020-12-18，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176999c0d132cf2
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州乡村环境治理条例»

/- 原文
第七条　任何单位和个人都有义务维护乡村环境治理成果，有权劝阻、举报影响乡村环境治理的行为。
县级以上人民政府有关主管部门应当在本行政区域建立投诉举报制度，设立举报信箱，公布投诉电话和其他联系方式，及时查处影响乡村环境治理的行为。
-/

/- 第二款。将投诉举报机制、举报信箱、联系方式公开及及时查处作为主管部门的并列义务。 -/
def complaintAdministration (system mailbox phone otherContact promptHandling : Bool) : Bool :=
  system && mailbox && phone && otherContact && promptHandling

theorem complaint_phone_required (system mailbox otherContact promptHandling : Bool) :
    complaintAdministration system mailbox false otherContact promptHandling = false := by
  simp [complaintAdministration]

example : complaintAdministration true true true true true = true := by decide
example : complaintAdministration true true true false true = false := by decide

/- 原文
第十一条　县（市）人民政府自然资源主管部门组织编制村庄规划，应当明确乡村环境治理内容，经本级人民政府批准后实施。
-/

/- 村庄规划内容和批准程序。将明确乡村环境治理内容、获本级人民政府批准且批准先于实施作为两项要求。 -/
def villagePlanImplementation
    (environmentContent sameLevelApproval approvalBeforeImplementation : Bool) : Bool :=
  environmentContent && sameLevelApproval && approvalBeforeImplementation

theorem approval_must_precede_implementation (content approved : Bool) :
    villagePlanImplementation content approved false = false := by
  cases content <;> cases approved <;> decide

example : villagePlanImplementation true true true = true := by decide
example : villagePlanImplementation true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州乡村环境治理条例»


/- 《克孜勒苏柯尔克孜自治州乡村环境治理条例》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2020-12-18，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176999c0d132cf2
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州乡村环境治理条例».Extra1

/- 原文
第一条　为了加强乡村环境治理，有效改善和保护乡村环境，持续推进乡村生态文明建设，根据有关法律、法规，结合自治州实际，制定本条例。
-/

/- 乡村环境条例制定目的。改善保护乡村环境并推进乡村生态文明建设 -/
def villageEnvironmentalPurposes (environmentalGovernance improvesAndProtectsVillageEnvironment advancesEcologicalDevelopment : Bool) : Bool :=
  environmentalGovernance && improvesAndProtectsVillageEnvironment && advancesEcologicalDevelopment

theorem villageEnvironmentalPurposesBoundary :
    villageEnvironmentalPurposes true true true = true ∧ villageEnvironmentalPurposes true true false = false := by decide

example : villageEnvironmentalPurposes true true true = true := by decide
example : villageEnvironmentalPurposes true true false = false := by decide

/- 原文
第二条　自治州行政区域内乡村环境治理及其有关管理活动，适用本条例。
本条例所称乡村环境治理是指以乡村垃圾、生活污水、农业面源污染治理和提升村容乡貌为主要内容，对乡村环境进行规划、建设、管理和监督的活动。
-/

/- 管理活动和地域适用。州域内乡村垃圾、生活污水、农业面源污染治理和村容提升相关规划建设管理监督适用 -/
def villageEnvironmentalScope (withinPrefecture ruralArea waste sewage diffusePollution villageAppearance : Bool) : Bool :=
  withinPrefecture && ruralArea && (waste || sewage || diffusePollution || villageAppearance)

theorem villageEnvironmentalScopeBoundary :
    villageEnvironmentalScope true true true true true true = true ∧ villageEnvironmentalScope true false true true true true = false := by decide

example : villageEnvironmentalScope true true true true true true = true := by decide
example : villageEnvironmentalScope true false true true true true = false := by decide

/- 原文
第三条　乡村环境治理坚持政府引导、村（居）民主体、因地制宜、统筹规划、示范引领、建设和管理并重的原则。
-/

/- 工作原则。实行政府引导村居民主体、因地制宜统筹规划、示范引领并建管并重 -/
def villageEnvironmentalPrinciples (governmentGuidance villagersPrimary locallyAdapted coordinatedPlanning demonstration buildingAndManagement : Bool) : Bool :=
  governmentGuidance && villagersPrimary && locallyAdapted && coordinatedPlanning && demonstration && buildingAndManagement

theorem villageEnvironmentalPrinciplesBoundary :
    villageEnvironmentalPrinciples true true true true true true = true ∧ villageEnvironmentalPrinciples true true true true true false = false := by decide

example : villageEnvironmentalPrinciples true true true true true true = true := by decide
example : villageEnvironmentalPrinciples true true true true true false = false := by decide

/- 原文
第四条　县级以上人民政府组织领导本行政区域内乡村环境治理工作，建立乡村环境治理议事协调机制，及时处理有关重大事项。
乡（镇）人民政府负责本行政区域内乡村环境治理具体工作。
村（居）民委员会应当依法将乡村环境治理纳入村规民约，并组织村（居）民开展乡村环境治理活动。
县级以上人民政府农业农村、生态环境、自然资源、住房和城乡建设、林业和草原、发展与改革、财政、民政、公安、教育、司法、水利、文化和旅游、扶贫、卫生与健康、科学与技术、交通运输、畜牧兽医等主管部门，按照各自职责，负责乡村环境治理的相关工作。
-/

/- 村居委会纳入村规民约并组织治理。村居委会依法在村规民约纳入乡村环境治理并组织村居民开展 -/
def villageCommitteeEnvironmentalDuty (villageOrResidentCommittee includedInCommunityCovenant organizesResidents : Bool) : Bool :=
  villageOrResidentCommittee && includedInCommunityCovenant && organizesResidents

theorem villageCommitteeEnvironmentalDutyBoundary :
    villageCommitteeEnvironmentalDuty true true true = true ∧ villageCommitteeEnvironmentalDuty true true false = false := by decide

example : villageCommitteeEnvironmentalDuty true true true = true := by decide
example : villageCommitteeEnvironmentalDuty true true false = false := by decide

/- 原文
第五条　县级以上人民政府应当加大乡村环境治理的财政投入，建立政府积极扶持、集体经济投入、社会资金支持、受益主体付费等多元化投入机制。
鼓励社会力量参与乡村环境治理活动。鼓励通过捐资捐物、结对帮扶等形式支持乡村环境治理工作。
-/

/- 县级以上政府多元投入机制。政府加大财政投入并建立政府集体社会和受益主体投入机制 -/
def countyEnvironmentalFunding (atLeastCountyGovernment fiscalInvestment diversifiedFunding : Bool) : Bool :=
  atLeastCountyGovernment && fiscalInvestment && diversifiedFunding

theorem countyEnvironmentalFundingBoundary :
    countyEnvironmentalFunding true true true = true ∧ countyEnvironmentalFunding true true false = false := by decide

example : countyEnvironmentalFunding true true true = true := by decide
example : countyEnvironmentalFunding true true false = false := by decide

/- 原文
第六条　各级人民政府应当加强乡村环境治理宣传工作，提高社会公众参与乡村环境治理的意识，形成全社会共同爱护乡村环境的良好风尚。
新闻媒体应当对乡村环境治理进行公益宣传、舆论监督。
-/

/- 新闻媒体公益宣传与监督。媒体对乡村环境治理作公益宣传和舆论监督 -/
def mediaRuralEnvironmentResponsibility (newsMedia ruralEnvironmentTopic publicServiceCommunication publicOpinionSupervision : Bool) : Bool :=
  newsMedia && ruralEnvironmentTopic && publicServiceCommunication && publicOpinionSupervision

theorem mediaRuralEnvironmentResponsibilityBoundary :
    mediaRuralEnvironmentResponsibility true true true true = true ∧ mediaRuralEnvironmentResponsibility true true true false = false := by decide

example : mediaRuralEnvironmentResponsibility true true true true = true := by decide
example : mediaRuralEnvironmentResponsibility true true true false = false := by decide

/- 原文
第八条　县级以上人民政府应当建立乡村环境治理联合督查机制，定期开展联合督查活动。
乡（镇）人民政府应当发挥网格长、联户长的监督管理和带头示范作用，定期组织村（居）民委员会开展乡村环境治理活动。
-/

/- 联合督查机制。县级以上政府建立联合督查机制并定期联合督查 -/
def jointRuralSupervision (atLeastCountyGovernment jointSupervisionMechanism periodicJointVisits : Bool) : Bool :=
  atLeastCountyGovernment && jointSupervisionMechanism && periodicJointVisits

theorem jointRuralSupervisionBoundary :
    jointRuralSupervision true true true = true ∧ jointRuralSupervision true true false = false := by decide

example : jointRuralSupervision true true true = true := by decide
example : jointRuralSupervision true true false = false := by decide

/- 原文
第九条　县级以上人民政府应当建立科学合理的乡村环境治理工作绩效考核体系，将乡村环境治理工作纳入年度考核工作内容。
-/

/- 年度考核纳入乡村治理。县级以上政府建立乡村环境治理绩效体系并纳入年度考核 -/
def annualEnvironmentalPerformance (atLeastCountyGovernment performanceSystem assessedAnnually : Bool) : Bool :=
  atLeastCountyGovernment && performanceSystem && assessedAnnually

theorem annualEnvironmentalPerformanceBoundary :
    annualEnvironmentalPerformance true true true = true ∧ annualEnvironmentalPerformance true true false = false := by decide

example : annualEnvironmentalPerformance true true true = true := by decide
example : annualEnvironmentalPerformance true true false = false := by decide

/- 原文
第十条　县级以上人民政府对在乡村环境治理中成绩显著的单位和个人,给予表彰和奖励。
-/

/- 突出成绩奖励。县级以上人民政府对乡村环境治理中成绩显著主体给予表彰奖励 -/
def villageEnvironmentAward (atLeastCountyGovernment unitOrIndividual outstandingVillageEnvironmentalWork : Bool) : Bool :=
  atLeastCountyGovernment && unitOrIndividual && outstandingVillageEnvironmentalWork

theorem villageEnvironmentAwardBoundary :
    villageEnvironmentAward true true true = true ∧ villageEnvironmentAward true true false = false := by decide

example : villageEnvironmentAward true true true = true := by decide
example : villageEnvironmentAward true true false = false := by decide

/- 原文
第十二条　各级人民政府应当加强下列乡村基础设施建设：
（一）生活饮用水、燃气、供热、排水设施；
（二）公共厕所和生活垃圾、建筑垃圾、生活污水处理设施；
（三）道路、公园、广场、园林绿化设施；
（四）农用薄膜、粪污、农药（兽药）包装物、屠宰废弃物处理设施；
（五）其他乡村基础设施。
-/

/- 各级政府建设范围。加强条列供排水燃气等乡村基础设施建设 -/
def governmentRuralInfrastructureDuty (government ruralInfrastructure utilities sanitation publicSpace agriculturalWasteManagement : Bool) : Bool :=
  government && ruralInfrastructure && (utilities || sanitation || publicSpace || agriculturalWasteManagement)

theorem governmentRuralInfrastructureDutyBoundary :
    governmentRuralInfrastructureDuty true true true true true true = true ∧ governmentRuralInfrastructureDuty true false true true true true = false := by decide

example : governmentRuralInfrastructureDuty true true true true true true = true := by decide
example : governmentRuralInfrastructureDuty true false true true true true = false := by decide

/- 原文
第十三条　乡村基础设施建设应当依法履行有关审批手续，符合国家和自治区相关行业标准和技术规范，实行共建共享，避免重复建设，降低治理成本。
-/

/- 依法审批和共建共享。农村基础设施建设依法办理审批并符合国家自治区标准，实行共建共享 -/
def ruralInfrastructureApproval (ruralInfrastructureConstruction lawfulApproval applicableStandards jointDevelopmentAndSharing : Bool) : Bool :=
  ruralInfrastructureConstruction && lawfulApproval && applicableStandards && jointDevelopmentAndSharing

theorem ruralInfrastructureApprovalBoundary :
    ruralInfrastructureApproval true true true true = true ∧ ruralInfrastructureApproval true true true false = false := by decide

example : ruralInfrastructureApproval true true true true = true := by decide
example : ruralInfrastructureApproval true true true false = false := by decide

/- 原文
第十四条　乡村基础设施的所有权人应当加强对基础设施的管理和维护，也可以依法委托其他机构和自然人管理和维护。
县级以上人民政府有关主管部门应当对乡村基础设施运行、管理和维护定期进行监督检查。
-/

/- 所有权人及受托管理维护。乡村基础设施所有权人管理维护或依法委托其他机构个人管理维护 -/
def infrastructureDelegation (ruralInfrastructure ownerMaintenance lawfulDelegation : Bool) : Bool :=
  ruralInfrastructure && (ownerMaintenance || lawfulDelegation)

theorem infrastructureDelegationBoundary :
    infrastructureDelegation true true true = true ∧ infrastructureDelegation false true true = false := by decide

example : infrastructureDelegation true true true = true := by decide
example : infrastructureDelegation false true true = false := by decide

/- 原文
第十五条　各级人民政府应当加强乡村煤改电工作,支持农村推广使用天然气、太阳能、电能等清洁能源，提高农村清洁能源普及率。
-/

/- 政府乡村清洁能源推广职责。推进农村煤改电并支持使用条列清洁能源 -/
def cleanEnergyPromotion (government ruralArea cleanEnergyPromotion : Bool) : Bool :=
  government && ruralArea && cleanEnergyPromotion

theorem cleanEnergyPromotionBoundary :
    cleanEnergyPromotion true true true = true ∧ cleanEnergyPromotion true true false = false := by decide

example : cleanEnergyPromotion true true true = true := by decide
example : cleanEnergyPromotion true true false = false := by decide

/- 原文
第十六条　县级以上人民政府住房和城乡建设主管部门应当科学确定农村垃圾分类、收集、转运、处置模式，逐步实现农村垃圾分类减量和资源化利用。
-/

/- 住建部门的垃圾处理模式确定。县级以上住建主管部门科学确定农村垃圾分类收集转运处置模式 -/
def ruralWasteManagementPlanning (atLeastCountyHousingDepartment ruralWaste modeForSortingCollectionTransferDisposal : Bool) : Bool :=
  atLeastCountyHousingDepartment && ruralWaste && modeForSortingCollectionTransferDisposal

theorem ruralWasteManagementPlanningBoundary :
    ruralWasteManagementPlanning true true true = true ∧ ruralWasteManagementPlanning true true false = false := by decide

example : ruralWasteManagementPlanning true true true = true := by decide
example : ruralWasteManagementPlanning true true false = false := by decide

/- 原文
第十七条　距县城垃圾无害化处理设施较近的，或者位于环境敏感区域的乡村，应当采用城乡一体化处理模式。距县城垃圾无害化处理设施较远的乡村，应当采用乡镇集中处理模式。偏远乡村应当采用自建或者与附近乡村就近就地建设垃圾处理设施的处理模式。
-/

/- 城乡一体化处理适用。近县城垃圾处理设施或处于环境敏感区的乡村采用城乡一体化模式 -/
def integratedUrbanRuralWasteTreatment (ruralArea closeToCountyTreatmentPlant environmentallySensitiveArea : Bool) : Bool :=
  ruralArea && (closeToCountyTreatmentPlant || environmentallySensitiveArea)

theorem integratedUrbanRuralWasteTreatmentBoundary :
    integratedUrbanRuralWasteTreatment true true true = true ∧ integratedUrbanRuralWasteTreatment false true true = false := by decide

example : integratedUrbanRuralWasteTreatment true true true = true := by decide
example : integratedUrbanRuralWasteTreatment false true true = false := by decide

/- 原文
第十八条　建筑垃圾、医疗垃圾等应当按照国家和自治区的有关规定妥善处置，不得混入生活垃圾收集站、收集容器和垃圾处置场。
-/

/- 建筑医疗垃圾禁止混入生活垃圾设施。建筑医疗等垃圾依法妥善处理，禁止混入生活垃圾设施 -/
def constructionMedicalWasteMixingProhibited (constructionWaste medicalWaste otherCoveredWaste mixedIntoHouseholdWasteFacility : Bool) : Bool :=
  (constructionWaste || medicalWaste || otherCoveredWaste) && mixedIntoHouseholdWasteFacility

theorem constructionMedicalWasteMixingProhibitedBoundary :
    constructionMedicalWasteMixingProhibited true true true true = true ∧ constructionMedicalWasteMixingProhibited true true true false = false := by decide

example : constructionMedicalWasteMixingProhibited true true true true = true := by decide
example : constructionMedicalWasteMixingProhibited true true true false = false := by decide

/- 原文
第十九条　农村垃圾清扫、投放实行责任人制度。责任人按照下列规定确定：
（一）村（居）民的宅基地、承包地，村（居）民为责任人；
（二）村（社区）范围内的道路、河流、林地、湿地、水塘、沟渠等公共区域，村（居）民委员会为责任人；
（三）集市、农贸市场，管理者为责任人；
（四）旅游、餐饮、娱乐等经营场所，经营者为责任人；
（五）公园、广场、公共绿地等公共场所，管理者为责任人；
（六）机关、企事业单位、社会团体以及其他组织的办公、生产经营场所，该单位为责任人；
（七）公路、铁路、车站，管理者为责任人；
（八）施工现场，施工单位为责任人。
除前款规定外，其他区域无法确定责任人的，由所在地乡（镇）人民政府确定。
-/

/- 无法确定垃圾责任人的认定。其他区域无法确定责任人的由当地乡镇政府确定 -/
def ruralWasteResidualAssignment (outsideListedCases responsibleActorUnidentifiable localTownshipGovernment : Bool) : Bool :=
  outsideListedCases && responsibleActorUnidentifiable && localTownshipGovernment

theorem ruralWasteResidualAssignmentBoundary :
    ruralWasteResidualAssignment true true true = true ∧ ruralWasteResidualAssignment true true false = false := by decide

example : ruralWasteResidualAssignment true true true = true := by decide
example : ruralWasteResidualAssignment true true false = false := by decide

/- 原文
第二十条　县（市）人民政府应当建设废旧物资集中回收点，按照有关规定对废旧物资进行收集、贮存、运输和处理。
-/

/- 县市政府建设集中回收点。县市政府设集中回收点并依规处理废旧物资 -/
def countyRecyclableCollectionPoints (countyCityGovernment centralizedCollectionPoint compliantWasteMaterialManagement : Bool) : Bool :=
  countyCityGovernment && centralizedCollectionPoint && compliantWasteMaterialManagement

theorem countyRecyclableCollectionPointsBoundary :
    countyRecyclableCollectionPoints true true true = true ∧ countyRecyclableCollectionPoints true true false = false := by decide

example : countyRecyclableCollectionPoints true true true = true := by decide
example : countyRecyclableCollectionPoints true true false = false := by decide

/- 原文
第二十一条　任何单位和个人不得实施下列行为：
（一）随意堆放、弃置、倾倒、焚烧垃圾；
（二）擅自将城市建筑垃圾、医疗垃圾、生活垃圾、工业废物等向农村转移、倾倒、填埋；
（三）擅自拆除、关闭、停用农村垃圾收集、转运、处置设施、场所或者改变其用途；
（四）法律、法规规定的其他行为。
-/

/- 城市废物向农村转移处置的禁止。未经许可不得向农村转移倾倒填埋所列城市废物 -/
def unauthorizedTransferOfUrbanWaste (listedUrbanWaste towardRuralArea transferring tipping burying authorized : Bool) : Bool :=
  listedUrbanWaste && towardRuralArea && (transferring || tipping || burying) && !authorized

theorem unauthorizedTransferOfUrbanWasteBoundary :
    unauthorizedTransferOfUrbanWaste true true true true true false = true ∧ unauthorizedTransferOfUrbanWaste true true true true true true = false := by decide

example : unauthorizedTransferOfUrbanWaste true true true true true false = true := by decide
example : unauthorizedTransferOfUrbanWaste true true true true true true = false := by decide

/- 原文
第二十二条　县级以上人民政府生态环境主管部门应当根据农村的人口密度、自然资源和经济条件，科学确定农村生活污水处理模式。
-/

/- 生态环境部门确定污水处理模式。县级以上生态环境主管部门结合人口密度、自然资源和经济条件确定模式 -/
def ruralSewageModeDetermination (atLeastCountyEnvironmentalDepartment populationDensityConsidered resourcesConsidered economyConsidered : Bool) : Bool :=
  atLeastCountyEnvironmentalDepartment && populationDensityConsidered && resourcesConsidered && economyConsidered

theorem ruralSewageModeDeterminationBoundary :
    ruralSewageModeDetermination true true true true = true ∧ ruralSewageModeDetermination true true true false = false := by decide

example : ruralSewageModeDetermination true true true true = true := by decide
example : ruralSewageModeDetermination true true true false = false := by decide

/- 原文
第二十三条　与中心城区生活污水处理设施相邻的乡村，应当将生活污水纳入城镇管网集中处理；人口比较集中、经济条件较好的乡村，应当建设集中污水处理设施；居住分散、地形条件复杂、人口较少或者不具备管网建设条件的乡村，应当采用以户、联户为单位建设小型污水处理设施，或者利用就近污水处置设施进行处理。
-/

/- 邻近城区设施纳入管网。与中心城区生活污水设施相邻的乡村将生活污水纳入城镇管网集中处置 -/
def urbanSewageNetworkConnection (ruralArea adjacentToCentralCityFacility domesticSewage connectedToTownNetwork : Bool) : Bool :=
  ruralArea && adjacentToCentralCityFacility && domesticSewage && connectedToTownNetwork

theorem urbanSewageNetworkConnectionBoundary :
    urbanSewageNetworkConnection true true true true = true ∧ urbanSewageNetworkConnection true true true false = false := by decide

example : urbanSewageNetworkConnection true true true true = true := by decide
example : urbanSewageNetworkConnection true true true false = false := by decide

/- 原文
第二十四条　县（市）人民政府应当按照经济适用、村（居）民接受、方便维护的要求，科学确定农村厕所建设改造标准，合理选择改造模式。
县级以上人民政府卫生与健康主管部门应当加强农村厕所建设改造的技术规范指导，推进卫生厕所普及。
-/

/- 县市改厕标准与选择。县市政府按经济适用、村居民接受及维护便利确定建设改造标准 -/
def ruralToiletRenovationStandards (countyCityGovernment economicallySuitable acceptableToResidents easyMaintenance : Bool) : Bool :=
  countyCityGovernment && economicallySuitable && acceptableToResidents && easyMaintenance

theorem ruralToiletRenovationStandardsBoundary :
    ruralToiletRenovationStandards true true true true = true ∧ ruralToiletRenovationStandards true true true false = false := by decide

example : ruralToiletRenovationStandards true true true true = true := by decide
example : ruralToiletRenovationStandards true true true false = false := by decide

/- 原文
第二十五条　乡（镇）人民政府应当组织对农村河塘、沟渠定期实施清淤疏浚，采取综合措施恢复水生态，消除农村黑臭水体。
-/

/- 乡镇政府水环境治理。乡镇政府组织定期治理农村河塘沟渠并采取措施恢复水生态 -/
def ruralWaterRestorationDuty (townshipGovernment ruralPondRiverOrChannel periodicMaintenance ecologicalRestoration : Bool) : Bool :=
  townshipGovernment && ruralPondRiverOrChannel && periodicMaintenance && ecologicalRestoration

theorem ruralWaterRestorationDutyBoundary :
    ruralWaterRestorationDuty true true true true = true ∧ ruralWaterRestorationDuty true true true false = false := by decide

example : ruralWaterRestorationDuty true true true true = true := by decide
example : ruralWaterRestorationDuty true true true false = false := by decide

/- 原文
第二十六条　任何单位和个人不得实施下列行为：
（一）向河道、湖泊、湿地、水库、池塘、沟渠等倾倒垃圾和其他废弃物；
（二）损毁污水管网、处理设施或者向其倾倒垃圾、渣土、施工泥浆等废弃物；
（三）法律、法规规定的其他行为。
-/

/- 乡村水体的禁倒废弃物义务。禁止向列举水体倾倒垃圾及其他废弃物 -/
def ruralWaterWasteDisposalBan (listedWaterBody waste dumping : Bool) : Bool :=
  listedWaterBody && waste && dumping

theorem ruralWaterWasteDisposalBanBoundary :
    ruralWaterWasteDisposalBan true true true = true ∧ ruralWaterWasteDisposalBan true true false = false := by decide

example : ruralWaterWasteDisposalBan true true true = true := by decide
example : ruralWaterWasteDisposalBan true true false = false := by decide

/- 原文
第二十七条　县（市）人民政府应当推广使用有机肥、生物农药和标准农用薄膜,鼓励使用生物可降解农用薄膜，实现农业绿色发展。
-/

/- 县市推广绿色农用投入。县市政府应推广条列绿色农用投入品并鼓励使用可降解农膜 -/
def greenAgriculturalInputsPromotion (countyCityGovernment organicFertilizer biologicalPesticide standardAgriculturalFilm : Bool) : Bool :=
  countyCityGovernment && (organicFertilizer || biologicalPesticide || standardAgriculturalFilm)

theorem greenAgriculturalInputsPromotionBoundary :
    greenAgriculturalInputsPromotion true true true true = true ∧ greenAgriculturalInputsPromotion false true true true = false := by decide

example : greenAgriculturalInputsPromotion true true true true = true := by decide
example : greenAgriculturalInputsPromotion false true true true = false := by decide

/- 原文
第二十八条　鼓励农作物秸秆有效利用，弃用秸秆应当就地粉碎还田。支持农作物秸秆综合利用企业运用市场化模式处理秸秆。鼓励秸秆打捆、青贮（黄贮）进入养殖场、养殖户。
鼓励集中建设堆肥场，有效利用养殖（厕所）粪污、过剩秸秆、蔬果菜叶和生活垃圾中的可堆肥物。
-/

/- 秸秆有效利用及企业市场化。鼓励有效利用农作物秸秆并支持企业市场化处理 -/
def strawUtilizationEncouraged (cropStraw effectiveUtilization commercialUtilizationEnterprise : Bool) : Bool :=
  cropStraw && (effectiveUtilization || commercialUtilizationEnterprise)

theorem strawUtilizationEncouragedBoundary :
    strawUtilizationEncouraged true true true = true ∧ strawUtilizationEncouraged false true true = false := by decide

example : strawUtilizationEncouraged true true true = true := by decide
example : strawUtilizationEncouraged false true true = false := by decide

/- 原文
第二十九条　县级以上人民政府应当按照统筹规划、合理布局的原则，组织建设病死动物无害化处理公共设施，按照国家、自治区有关规定进行无害化处理。
-/

/- 公共设施建设主管和依据。县级以上政府按统筹规划合理布局建设病死动物无害化处理公共设施 -/
def animalDisposalInfrastructurePlanning (atLeastCountyGovernment publicDisposalFacility coordinatedPlan reasonableLayout : Bool) : Bool :=
  atLeastCountyGovernment && publicDisposalFacility && coordinatedPlan && reasonableLayout

theorem animalDisposalInfrastructurePlanningBoundary :
    animalDisposalInfrastructurePlanning true true true true = true ∧ animalDisposalInfrastructurePlanning true true true false = false := by decide

example : animalDisposalInfrastructurePlanning true true true true = true := by decide
example : animalDisposalInfrastructurePlanning true true true false = false := by decide

/- 原文
第三十条　县级以上人民政府农业农村和生态环境主管部门应当采取多种形式，开展农业投入品包装物、农用薄膜回收处理的宣传和教育，加强农村面源污染防治监督管理。
农业投入品生产者、销售者和使用者应当及时回收农药、化肥、兽药等农业投入品的包装废弃物和农用薄膜，并将农业投入品的包装废弃物交由专门机构或组织进行无害化处理。
-/

/- 农用投入品包装废弃物和农膜回收责任。生产销售使用者须及时回收，包装废弃物交专门机构组织处置 -/
def agriculturalWasteRecoveryResponsibility (producer seller user listedAgriculturalWaste timelyCollection packagingWaste specializedHandover : Bool) : Bool :=
  (producer || seller || user) && listedAgriculturalWaste && timelyCollection && (!packagingWaste || specializedHandover)

theorem agriculturalWasteRecoveryResponsibilityBoundary :
    agriculturalWasteRecoveryResponsibility true true true true true true true = true ∧ agriculturalWasteRecoveryResponsibility true true true true true true false = false := by decide

example : agriculturalWasteRecoveryResponsibility true true true true true true true = true := by decide
example : agriculturalWasteRecoveryResponsibility true true true true true true false = false := by decide

/- 原文
第三十一条　任何单位和个人不得实施下列行为：
（一）露天焚烧秸秆、树枝、落叶和杂草；
（二）随意丢弃、掩埋、焚烧病死畜禽；
（三）随意丢弃农药、化肥、兽药等农业投入品的包装废弃物或者农用薄膜；
（四）法律、法规规定的其他行为。
-/

/- 列明农业废物的随意丢弃禁令。不得随意丢弃农业投入品包装废弃物或农用薄膜 -/
def ruralAgriculturalWasteDisposalBan (arbitraryDisposal agriculturalInputPackaging agriculturalFilm : Bool) : Bool :=
  arbitraryDisposal && (agriculturalInputPackaging || agriculturalFilm)

theorem ruralAgriculturalWasteDisposalBanBoundary :
    ruralAgriculturalWasteDisposalBan true true true = true ∧ ruralAgriculturalWasteDisposalBan false true true = false := by decide

example : ruralAgriculturalWasteDisposalBan true true true = true := by decide
example : ruralAgriculturalWasteDisposalBan false true true = false := by decide

/- 原文
第三十二条　乡村建设应当突出乡土特色和文化民俗，保护传统村落、文化乡村和历史文物、历史建筑等。
乡村道路、庭院应当干净、整洁，沿街建筑物和构筑物外形应当清洁、美观。
-/

/- 乡村建设的风貌保护。乡村建设突出本地文化民俗并保护传统村落、历史文物建筑 -/
def villageHeritageDesignProtection (villageConstruction respectsLocalCulture protectsTraditionalOrHistoricalHeritage : Bool) : Bool :=
  villageConstruction && respectsLocalCulture && protectsTraditionalOrHistoricalHeritage

theorem villageHeritageDesignProtectionBoundary :
    villageHeritageDesignProtection true true true = true ∧ villageHeritageDesignProtection true true false = false := by decide

example : villageHeritageDesignProtection true true true = true := by decide
example : villageHeritageDesignProtection true true false = false := by decide

/- 原文
第三十三条　户外广告设施、招牌、标牌的设置以及语言文字的使用，应当符合有关法律、法规的规定。
设置广告的单位或者个人应当加强广告设施的日常维护管理和安全检查，图案、文字显示不全或者污损的，应当及时修复。
-/

/- 户外广告设置者的修复责任。图案文字显示不全或污损应及时修复 -/
def outdoorAdvertisementRepairDuty (advertisementInstaller incompleteDisplay dirtyOrDamaged repairedPromptly : Bool) : Bool :=
  advertisementInstaller && (incompleteDisplay || dirtyOrDamaged) && repairedPromptly

theorem outdoorAdvertisementRepairDutyBoundary :
    outdoorAdvertisementRepairDuty true true true true = true ∧ outdoorAdvertisementRepairDuty true true true false = false := by decide

example : outdoorAdvertisementRepairDuty true true true true = true := by decide
example : outdoorAdvertisementRepairDuty true true true false = false := by decide

/- 原文
第三十四条　家庭畜禽养殖场所建设应当科学规划，严格实行生活区、养殖区、种植区分离。畜禽养殖区应当整洁、卫生。
-/

/- 家庭畜禽场所布局义务。家庭畜禽养殖场所严格分离生活养殖种植区并保持养殖区卫生 -/
def householdLivestockZoning (householdLivestockVenue separatedLivingBreedingAndPlanting cleanBreedingZone : Bool) : Bool :=
  householdLivestockVenue && separatedLivingBreedingAndPlanting && cleanBreedingZone

theorem householdLivestockZoningBoundary :
    householdLivestockZoning true true true = true ∧ householdLivestockZoning true true false = false := by decide

example : householdLivestockZoning true true true = true := by decide
example : householdLivestockZoning true true false = false := by decide

/- 原文
第三十五条　县（市）、乡（镇）人民政府应当加强农村庭院和屋顶雨水、积水、积雪的科学泄流指导和宣传教育，防止造成房屋坍塌。
-/

/- 庭院屋顶排水积雪的指导宣传义务。县市及乡镇政府加强农村庭院屋顶管理指导和宣传教育 -/
def ruralWaterSnowDrainageEducation (countyCityOrTownshipGovernment ruralRoofOrCourtyard guidanceAndEducation : Bool) : Bool :=
  countyCityOrTownshipGovernment && ruralRoofOrCourtyard && guidanceAndEducation

theorem ruralWaterSnowDrainageEducationBoundary :
    ruralWaterSnowDrainageEducation true true true = true ∧ ruralWaterSnowDrainageEducation true true false = false := by decide

example : ruralWaterSnowDrainageEducation true true true = true := by decide
example : ruralWaterSnowDrainageEducation true true false = false := by decide

/- 原文
第三十六条　县（市）人民政府卫生与健康主管部门应当加强对农村病媒生物防制工作的指导监督。
村（居）民委员会应当定期组织灭杀老鼠、蚊子、苍蝇、蟑螂、跳蚤等活动，消灭病媒生物孳生的条件。
-/

/- 主管部门指导监督职责。县市卫健部门负责农村病媒生物防制的指导监督 -/
def ruralVectorGuidanceResponsibility (countyCityHealthAuthority ruralVectorPrevention guidanceAndOversight : Bool) : Bool :=
  countyCityHealthAuthority && ruralVectorPrevention && guidanceAndOversight

theorem ruralVectorGuidanceResponsibilityBoundary :
    ruralVectorGuidanceResponsibility true true true = true ∧ ruralVectorGuidanceResponsibility true true false = false := by decide

example : ruralVectorGuidanceResponsibility true true true = true := by decide
example : ruralVectorGuidanceResponsibility true true false = false := by decide

/- 原文
第三十七条　县（市）人民政府应当加强殡葬管理，革除丧葬陋习，推行绿色生态殡葬，倡导文明新风。
乡（镇）人民政府应当加强公墓的统一规划和集中管理。
-/

/- 乡镇政府公墓管理职责。乡镇政府加强公墓统一规划及集中管理 -/
def townshipCemeteryGovernance (townshipGovernment cemetery unifiedPlanning centralizedManagement : Bool) : Bool :=
  townshipGovernment && cemetery && unifiedPlanning && centralizedManagement

theorem townshipCemeteryGovernanceBoundary :
    townshipCemeteryGovernance true true true true = true ∧ townshipCemeteryGovernance true true true false = false := by decide

example : townshipCemeteryGovernance true true true true = true := by decide
example : townshipCemeteryGovernance true true true false = false := by decide

/- 原文
第三十八条　任何单位和个人不得实施下列行为：
（一）随地便溺、乱扔杂物；
（二）在公共设施上悬挂物件，刻画、张贴和喷涂小广告；
（三）在农村公路上打草晒粮，堆垛柴草、粪土和建筑残料等杂物，摆摊设点、设置障碍或者挖沟引水，利用边沟灌溉、排放污染物；
（四）违规搭建生产生活用房和畜禽养殖棚圈；
（五）侵占、损毁公共绿地、广场、道路及其配套设施；
（六）在公共场所乱停乱放车辆、农机具；
（七）破坏、损坏农村公路及其附属设施，或者损坏、擅自移动、涂改公路标志；
（八）在公墓之外埋葬或者擅自建造坟墓；
（九）法律、法规规定的其他行为。
-/

/- 公共绿地广场道路侵占损毁禁令。单位或个人不得侵占损毁公共绿地、广场、道路及配套设施 -/
def publicGreenSpaceDamageBan (unitOrPerson publicGreenSpace square roadwayOrAssociatedInfrastructure encroachment damage : Bool) : Bool :=
  unitOrPerson && (publicGreenSpace || square || roadwayOrAssociatedInfrastructure) && (encroachment || damage)

theorem publicGreenSpaceDamageBanBoundary :
    publicGreenSpaceDamageBan true true true true true true = true ∧ publicGreenSpaceDamageBan false true true true true true = false := by decide

example : publicGreenSpaceDamageBan true true true true true true = true := by decide
example : publicGreenSpaceDamageBan false true true true true true = false := by decide

/- 原文
第三十九条　违反本条例规定，有下列行为之一的，由县（市）人民政府住房和城乡建设、生态环境、卫生与健康主管部门按照各自职责责令改正，并按照下列规定予以处罚：
（一）擅自将城市建筑垃圾、医疗垃圾、生活垃圾、工业废物等向农村转移、倾倒、填埋的，处一万元以上五万元以下罚款；
（二）在公共设施上悬挂物件，刻画、张贴和喷涂小广告，处五十元以上二百元以下罚款；
（三）侵占、损毁公共绿地、广场、道路及其配套设施，处二百元以上五百元以下罚款；造成损失的，依法予以赔偿。
-/

/- 三类违法行为的法定罚款区间。擅自向农村转移倾倒填埋条列废物罚一万至五万元，公共设施悬挂刻画张贴小广告等罚五十至二百元，侵占损毁所列公共空间及设施罚二百至五百元 -/
inductive RuralEnvironmentalOffense where
  | unauthorizedWasteTransfer | publicFacilityPosting | publicSpaceDamage

def ruralEnvironmentalFineAllowed (offense : RuralEnvironmentalOffense) (yuan : Nat) : Bool :=
  match offense with
  | .unauthorizedWasteTransfer => decide (10000 ≤ yuan ∧ yuan ≤ 50000)
  | .publicFacilityPosting => decide (50 ≤ yuan ∧ yuan ≤ 200)
  | .publicSpaceDamage => decide (200 ≤ yuan ∧ yuan ≤ 500)

theorem ruralEnvironmentalFineBounds :
    ruralEnvironmentalFineAllowed .unauthorizedWasteTransfer 10000 = true ∧
    ruralEnvironmentalFineAllowed .unauthorizedWasteTransfer 50000 = true ∧
    ruralEnvironmentalFineAllowed .publicFacilityPosting 201 = false ∧
    ruralEnvironmentalFineAllowed .publicSpaceDamage 199 = false := by decide

example : ruralEnvironmentalFineAllowed .publicFacilityPosting 50 = true := by decide
example : ruralEnvironmentalFineAllowed .publicSpaceDamage 501 = false := by decide

/- 原文
第四十条　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规执行。
-/

/- 其他违法行为的处罚法源。违反条例应当予以处罚的其他行为，适用有关法律法规开展处罚 -/
def crossReferencedPenalty (otherRegulationViolation legallyPunishable : Bool) : Bool :=
  otherRegulationViolation && legallyPunishable

theorem crossReferencedPenaltyBoundary :
    crossReferencedPenalty true true = true ∧ crossReferencedPenalty true false = false := by decide

example : crossReferencedPenalty true true = true := by decide
example : crossReferencedPenalty true false = false := by decide

/- 原文
第四十一条　本条例自2021年1月1日起施行。
-/

/- 施行日。自2021年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def ruralEnvironmentalRegulationEffective (date : Nat) : Bool :=
  decide (20210101 ≤ date)

theorem ruralEnvironmentalRegulationEffectiveBoundary :
    ruralEnvironmentalRegulationEffective 20210101 = true ∧ ruralEnvironmentalRegulationEffective 20201231 = false := by decide

example : ruralEnvironmentalRegulationEffective 20210101 = true := by decide
example : ruralEnvironmentalRegulationEffective 20201231 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州乡村环境治理条例».Extra1
