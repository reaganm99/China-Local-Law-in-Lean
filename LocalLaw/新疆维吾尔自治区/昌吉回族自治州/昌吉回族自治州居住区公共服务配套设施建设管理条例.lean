import Std

/- 《昌吉回族自治州居住区公共服务配套设施建设管理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2025-09-01，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181994cc0a101994cdd545d0091
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居住区公共服务配套设施建设管理条例»

/- 原文
第十九条　产权属于政府的居住区公共服务配套设施，建设单位应当在建设项目竣工验收合格后三个月内，按照移交标准以及配建协议办理居住区公共服务配套设施移交手续。
-/

/- 政府产权设施的移交。项目竣工验收合格后，建设单位应在三个月内按移交标准和配建协议办理设施移交手续。模型只处理已验收合格的政府产权设施，以布尔值表示是否在三个月内办理。 -/
def art19TransferCompliant (withinThreeMonths conformsStandard conformsAgreement : Bool) : Bool :=
  withinThreeMonths && conformsStandard && conformsAgreement

theorem art19LateTransferFails (conformsStandard conformsAgreement : Bool) :
    art19TransferCompliant false conformsStandard conformsAgreement = false := by
  simp [art19TransferCompliant]

example : art19TransferCompliant true true true = true := by decide
example : art19TransferCompliant false true true = false := by decide
example : art19TransferCompliant true true false = false := by decide

/- 原文
第二十一条　任何单位和个人有权对违反本条例的行为进行投诉与举报，接收和管理居住区公共服务配套设施的有关部门、乡（镇）人民政府、街道办事处应当公布举报、投诉方式。属于职责范围内的，应当及时处理；不属于职责范围内的，应当及时转交有权处理的部门，并告知举报人或者投诉人。
-/

/- 举报投诉的分流办理。已收到举报或投诉时，职责范围内须及时处理，职责范围外须及时转交有权处理的部门并告知提出人。 -/
def art21HandlingCompliant
    (withinDuties handledPromptly referredPromptlyToCompetentDept notifiedComplainant : Bool) :
    Bool :=
  if withinDuties then handledPromptly
  else referredPromptlyToCompetentDept && notifiedComplainant

theorem art21OutsideDutiesRequiresReferralAndNotice
    (handledPromptly referredPromptlyToCompetentDept notifiedComplainant : Bool) :
    art21HandlingCompliant false handledPromptly referredPromptlyToCompetentDept
        notifiedComplainant = true ↔
      referredPromptlyToCompetentDept = true ∧ notifiedComplainant = true := by
  simp [art21HandlingCompliant]

example : art21HandlingCompliant true true false false = true := by decide
example : art21HandlingCompliant false false true true = true := by decide
example : art21HandlingCompliant false true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居住区公共服务配套设施建设管理条例»


/- 《昌吉回族自治州居住区公共服务配套设施建设管理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2025-09-01，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181994cc0a101994cdd545d0091
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居住区公共服务配套设施建设管理条例».Extra1

/- 原文
第一条　为了规范居住区公共服务配套设施建设管理，改善居住环境，根据《中华人民共和国城乡规划法》等法律、法规，结合自治州实际，制定本条例。
-/

/- 立法目的和依据。依法规范居住区配套设施建设管理并改善居住环境 -/
def residentialServicesLegislativePurpose (regulatesServiceFacilityDevelopment improvesResidentialEnvironment underPlanningLaw : Bool) : Bool :=
  regulatesServiceFacilityDevelopment && improvesResidentialEnvironment && underPlanningLaw

theorem residentialServicesLegislativePurposeBoundary :
    residentialServicesLegislativePurpose true true true = true ∧ residentialServicesLegislativePurpose true true false = false := by decide

example : residentialServicesLegislativePurpose true true true = true := by decide
example : residentialServicesLegislativePurpose true true false = false := by decide

/- 原文
第二条　自治州行政区域内县（市）中心城区居住区公共服务配套设施的规划、建设、移交和监督管理活动，适用本条例。
-/

/- 适用地域设施及事项。州内县市中心城区居住区配套设施规划建设移交和监管适用条例 -/
def residentialServiceRegulationScope (withinPrefecture countyCityCentralUrbanArea residentialServiceFacility planning construction transfer supervision : Bool) : Bool :=
  withinPrefecture && countyCityCentralUrbanArea && residentialServiceFacility && (planning || construction || transfer || supervision)

theorem residentialServiceRegulationScopeBoundary :
    residentialServiceRegulationScope true true true true true true true = true ∧ residentialServiceRegulationScope true true false true true true true = false := by decide

example : residentialServiceRegulationScope true true true true true true true = true := by decide
example : residentialServiceRegulationScope true true false true true true true = false := by decide

/- 原文
第三条　本条例所称居住区，是指县（市）中心城区居民生活和城市治理的基本单元，包括新建居住区和既有居住区。
本条例所称居住区公共服务配套设施，是指居民步行5分钟至10分钟范围内，与居住人口规模或者住宅建筑面积规模相匹配，能满足居民基本生活需求的配套设施，主要包括：教育设施、养老设施、文化设施、体育设施、卫生健康设施、社区服务设施、商业服务设施、物业管理与服务设施、停车及充电设施、通讯设施、无障碍设施以及其他配套设施。
-/

/- 配套设施步行服务范围与规模需求。配套设施步行五至十分钟、规模匹配居住人口或住宅建筑面积并满足基本生活需要 -/
def residentialServiceFacilityDefinition (atLeastFiveMinutes atMostTenMinutes matchesPopulation matchesFloorArea meetsBasicNeeds : Bool) : Bool :=
  atLeastFiveMinutes && atMostTenMinutes && (matchesPopulation || matchesFloorArea) && meetsBasicNeeds

theorem residentialServiceFacilityDefinitionBoundary :
    residentialServiceFacilityDefinition true true true true true = true ∧ residentialServiceFacilityDefinition true true true true false = false := by decide

example : residentialServiceFacilityDefinition true true true true true = true := by decide
example : residentialServiceFacilityDefinition true true true true false = false := by decide

/- 原文
第四条　居住区公共服务配套设施的配置应当符合国土空间规划，遵循以人为本、因地制宜、合理布局、节能省地的原则。
-/

/- 设施配置原则。符合国土空间规划，以人为本因地制宜布局合理节能省地 -/
def residentialFacilityPlanningPrinciples (agreesWithSpatialPlan residentCentered locallyAdapted reasonableLayout energyAndLandEfficient : Bool) : Bool :=
  agreesWithSpatialPlan && residentCentered && locallyAdapted && reasonableLayout && energyAndLandEfficient

theorem residentialFacilityPlanningPrinciplesBoundary :
    residentialFacilityPlanningPrinciples true true true true true = true ∧ residentialFacilityPlanningPrinciples true true true true false = false := by decide

example : residentialFacilityPlanningPrinciples true true true true true = true := by decide
example : residentialFacilityPlanningPrinciples true true true true false = false := by decide

/- 原文
第五条　州、县（市）人民政府应当加强对居住区公共服务配套设施规划、建设、移交和监督管理工作的领导，建立统筹、高效、协调的工作机制和资金投入保障机制，决策重大事项、解决突出问题。
乡（镇）人民政府、街道办事处承担本辖区内居住区公共服务配套设施的接收以及管理等相关工作。
-/

/- 基层政府及街道接收管理职责。乡镇政府和街道承担本辖区设施接收及管理相关工作 -/
def residentialFacilityAcceptanceAuthority (townshipGovernmentOrStreetOffice localJurisdiction acceptance management : Bool) : Bool :=
  townshipGovernmentOrStreetOffice && localJurisdiction && (acceptance || management)

theorem residentialFacilityAcceptanceAuthorityBoundary :
    residentialFacilityAcceptanceAuthority true true true true = true ∧ residentialFacilityAcceptanceAuthority true false true true = false := by decide

example : residentialFacilityAcceptanceAuthority true true true true = true := by decide
example : residentialFacilityAcceptanceAuthority true false true true = false := by decide

/- 原文
第六条　州、县（市）住房和城乡建设部门会同自然资源部门对本行政区域内的居住区公共服务配套设施建设活动实施统一监督管理。
发展和改革、财政、教育、民政、文化和旅游、卫生健康、市场监管、商务、工业和信息化等部门，按照各自职责负责居住区公共服务配套设施建设管理的相关工作。
-/

/- 住建和自然资源部门共同监督。州县市住建部门会同自然资源部门统一监督辖区内建设活动 -/
def jointResidentialConstructionSupervision (prefectureCountyHousingDepartment joinedNaturalResourcesDepartment withinJurisdiction constructionSupervision : Bool) : Bool :=
  prefectureCountyHousingDepartment && joinedNaturalResourcesDepartment && withinJurisdiction && constructionSupervision

theorem jointResidentialConstructionSupervisionBoundary :
    jointResidentialConstructionSupervision true true true true = true ∧ jointResidentialConstructionSupervision true true true false = false := by decide

example : jointResidentialConstructionSupervision true true true true = true := by decide
example : jointResidentialConstructionSupervision true true true false = false := by decide

/- 原文
第七条　居住区公共服务配套设施按照下列规定确定投资建设主体：
（一）符合划拨用地条件的居住区公共服务配套设施，由政府或者政府相关部门投资建设，鼓励社会资本参与投资建设，法律、法规另有规定的，从其规定。
（二）符合出让用地条件的居住区公共服务配套设施，按照国家和自治区有关规定进行投资建设。
-/

/- 划拨用地的投资建设主体。符合划拨用地条件由政府或政府有关部门投资建设，法律法规另有规定的从其规定 -/
def publicInvestmentOnAllocatedLand (residentialServiceFacility allocationEligibility otherLegalProvision governmentInvestor governmentDepartmentInvestor : Bool) : Bool :=
  residentialServiceFacility && allocationEligibility && !otherLegalProvision && (governmentInvestor || governmentDepartmentInvestor)

theorem publicInvestmentOnAllocatedLandBoundary :
    publicInvestmentOnAllocatedLand true true false true true = true ∧ publicInvestmentOnAllocatedLand true true true true true = false := by decide

example : publicInvestmentOnAllocatedLand true true false true true = true := by decide
example : publicInvestmentOnAllocatedLand true true true true true = false := by decide

/- 原文
第八条　住房和城乡建设、教育、工业和信息化、民政、商务、文化和旅游、卫生健康等部门编制的有关专项规划应当按照国家和自治区有关规定统筹居住区公共服务配套设施内容，经依法批准后实施。相关专项规划应当遵循国土空间总体规划，不得违反总体规划强制性内容，其主要内容纳入详细规划。
县（市）自然资源部门编制国土空间详细规划时，应当载明居住区公共服务配套设施的具体地块、建设类型、规模和控制要求，并征求有关部门和所在行政区域乡（镇）人民政府、街道办事处的意见。
县（市）自然资源部门在出让或者划拨国有土地使用权前应当依据国土空间详细规划提出规划条件，规划条件应当具有居住区公共服务配套设施的配建类型、建设规模、设置要求等内容，并在土地出让合同或者土地划拨审批文件中载明。
建设单位不得擅自变更已确定的规划条件。确需变更的，应当依法向县（市）自然资源部门提出申请。
-/

/- 建设单位规划条件变更程序。建设单位不得擅自变更规划条件，确需变更依法申请县市自然资源部门 -/
def planningConditionChangeApplication (constructionEntity establishedPlanningCondition amendmentNeeded lawfulApplicationToCountyNaturalResources : Bool) : Bool :=
  constructionEntity && establishedPlanningCondition && amendmentNeeded && lawfulApplicationToCountyNaturalResources

theorem planningConditionChangeApplicationBoundary :
    planningConditionChangeApplication true true true true = true ∧ planningConditionChangeApplication true true true false = false := by decide

example : planningConditionChangeApplication true true true true = true := by decide
example : planningConditionChangeApplication true true true false = false := by decide

/- 原文
第九条　建设单位在签订国有建设用地使用权出让合同时，或者取得国有建设用地划拨决定书后，应当与县（市）有关部门或者本辖区乡（镇）人民政府、街道办事处签订居住区公共服务配套设施配建协议，明确建设内容、建设标准、开（竣）工期限、产权归属、移交方式以及时间、保修责任、违约责任等。
县（市）自然资源部门审查修建性详细规划和建设工程设计方案时，应当对居住区公共服务配套设施的内容是否符合规划条件进行审核，与配建协议一并征求有关部门意见。
建设单位不得擅自变更配建协议的内容。确需变更的，应当取得签订协议部门的同意，并签订变更协议。
-/

/- 配建协议的变更条件。建设单位确需变更配建协议时取得原签订部门同意并签变更协议 -/
def ancillaryAgreementChangeProcedure (constructionEntity necessaryAgreementAmendment originalAgencyConsent signedAmendment : Bool) : Bool :=
  constructionEntity && necessaryAgreementAmendment && originalAgencyConsent && signedAmendment

theorem ancillaryAgreementChangeProcedureBoundary :
    ancillaryAgreementChangeProcedure true true true true = true ∧ ancillaryAgreementChangeProcedure true true true false = false := by decide

example : ancillaryAgreementChangeProcedure true true true true = true := by decide
example : ancillaryAgreementChangeProcedure true true true false = false := by decide

/- 原文
第十条　产权属于政府的居住区公共服务配套设施，建成后移交给有关部门或者乡（镇）人民政府、街道办事处，统一登记造册，实施编号管理；产权不属于政府的居住区公共服务配套设施，由建设单位建成后，按照规划确定的使用功能进行使用和经营管理，有关部门应当加强日常指导和监督管理。
鼓励社会资本参与居住区公共服务配套设施运营。
-/

/- 政府产权设施的移交编号。政府产权设施建成后向有关部门乡镇政府或街道移交，并统一登记编号 -/
def governmentFacilityTransfer (governmentTitle facilityCompleted transferToEligibleAuthority commonRegistryAndNumber : Bool) : Bool :=
  governmentTitle && facilityCompleted && transferToEligibleAuthority && commonRegistryAndNumber

theorem governmentFacilityTransferBoundary :
    governmentFacilityTransfer true true true true = true ∧ governmentFacilityTransfer true true true false = false := by decide

example : governmentFacilityTransfer true true true true = true := by decide
example : governmentFacilityTransfer true true true false = false := by decide

/- 原文
第十一条　县（市）人民政府制定并向社会公布居住区公共服务配套设施移交标准，对移交方式、接收单位、主管部门、产权归属以及使用管理等进行规范指引。
接收单位应当按照移交标准和配建协议接收，不得提高或者降低标准，不得改变使用功能。确需改变使用功能的，按照国家和自治区有关规定办理。
-/

/- 接收标准及使用功能。依移交标准和协议接收，不得提高或降低标准，也不得擅改使用功能 -/
def facilityReceptionStandard (receivingEntity compliesWithTransferStandard compliesWithAgreement changesFunction followedExceptionProcedure : Bool) : Bool :=
  receivingEntity && compliesWithTransferStandard && compliesWithAgreement && (!changesFunction || followedExceptionProcedure)

theorem facilityReceptionStandardBoundary :
    facilityReceptionStandard true true true true true = true ∧ facilityReceptionStandard true true true true false = false := by decide

example : facilityReceptionStandard true true true true true = true := by decide
example : facilityReceptionStandard true true true true false = false := by decide

/- 原文
第十二条　新建居住区公共服务配套设施应当按照规划条件、配建协议以及相关技术标准实施建设，并遵循下列规定：
（一）规模较小的居住区，应当科学评估周边既有公共服务配套设施的状况后合理配建；
（二）规模较大的居住区，应当合理划分若干区块单元，按照建设标准配建。
新建居住区公共服务配套设施应当与居住区建设项目同步规划、同步建设、同步验收、同步交付使用。
-/

/- 新建项目配套设施四同步。新建居住区配套设施与主体建设项目同步规划、建设、验收及交付 -/
def synchronizedNewResidentialFacilities (newResidentialArea coordinatedPlanning coordinatedConstruction coordinatedAcceptance coordinatedDelivery : Bool) : Bool :=
  newResidentialArea && coordinatedPlanning && coordinatedConstruction && coordinatedAcceptance && coordinatedDelivery

theorem synchronizedNewResidentialFacilitiesBoundary :
    synchronizedNewResidentialFacilities true true true true true = true ∧ synchronizedNewResidentialFacilities true true true true false = false := by decide

example : synchronizedNewResidentialFacilities true true true true true = true := by decide
example : synchronizedNewResidentialFacilities true true true true false = false := by decide

/- 原文
第十三条　县（市）人民政府应当合理划定、公布既有居住区公共服务配套设施建设实施范围，优先对养老、托育、助餐、停车、电动自行车以及电动汽车充电设施等居住区公共服务配套设施进行补建或者改造。
县（市）人民政府在划定居住区公共服务配套设施建设实施范围时可以通过居民会议、问卷调查等方式，收集、听取居民意见。
-/

/- 既有居住区补建改造和优先顺序。县市政府划定公布既有建设实施范围并优先补建改造所列设施 -/
def existingAreaServiceUpgradePriority (countyOrCityGovernment existingResidentialArea implementationAreaAnnounced prioritizesListedFacilities : Bool) : Bool :=
  countyOrCityGovernment && existingResidentialArea && implementationAreaAnnounced && prioritizesListedFacilities

theorem existingAreaServiceUpgradePriorityBoundary :
    existingAreaServiceUpgradePriority true true true true = true ∧ existingAreaServiceUpgradePriority true true true false = false := by decide

example : existingAreaServiceUpgradePriority true true true true = true := by decide
example : existingAreaServiceUpgradePriority true true true false = false := by decide

/- 原文
第十四条　县（市）人民政府可以采取补建、购置、置换、租赁、改造等方式完善既有居住区公共服务配套设施，将符合相关配套设施建设条件的闲置空间资源，优先转型为居住区公共服务配套设施。
-/

/- 利用闲置空间完善设施。县市政府可按条示方式完善设施，符合条件的闲置空间优先转型 -/
def idleSpaceConversionPriority (countyOrCityGovernment existingResidentialArea idleSpace eligibleForFacilityConstruction : Bool) : Bool :=
  countyOrCityGovernment && existingResidentialArea && idleSpace && eligibleForFacilityConstruction

theorem idleSpaceConversionPriorityBoundary :
    idleSpaceConversionPriority true true true true = true ∧ idleSpaceConversionPriority true true true false = false := by decide

example : idleSpaceConversionPriority true true true true = true := by decide
example : idleSpaceConversionPriority true true true false = false := by decide

/- 原文
第十五条　县（市）住房和城乡建设部门应当结合城市更新、改造等工作，会同教育、民政、文化和旅游、卫生健康等部门开展既有居住区公共服务配套设施建设情况调查，摸清既有居住区公共服务配套设施状况，合理确定改造类型、改造方案以及建设标准。
-/

/- 既有配套设施的共同调查。县市住建部门会同列明部门结合城市更新改造调查设施并确定改造类型方案标准 -/
def jointResidentialFacilitiesSurvey (countyHousingAuthority cooperatesWithListedAgencies existingFacilitySurvey identifiesRenovationTypePlanStandards : Bool) : Bool :=
  countyHousingAuthority && cooperatesWithListedAgencies && existingFacilitySurvey && identifiesRenovationTypePlanStandards

theorem jointResidentialFacilitiesSurveyBoundary :
    jointResidentialFacilitiesSurvey true true true true = true ∧ jointResidentialFacilitiesSurvey true true true false = false := by decide

example : jointResidentialFacilitiesSurvey true true true true = true := by decide
example : jointResidentialFacilitiesSurvey true true true false = false := by decide

/- 原文
第十六条　建设单位在项目所在地醒目位置公示修建性详细规划、建设工程设计方案总平面图，并注明居住区公共服务配套设施的类型、建设位置、建筑规模等。
-/

/- 项目所在地公示与注明内容。建设单位在醒目位置公示详细规划及设计总平面图，并注明配套设施类型、位置及建设规模 -/
def sitePlanDisplay (constructionEntity prominentProjectSiteDisplay planAndSiteMap facilityType location constructionScale : Bool) : Bool :=
  constructionEntity && prominentProjectSiteDisplay && planAndSiteMap && facilityType && location && constructionScale

theorem sitePlanDisplayBoundary :
    sitePlanDisplay true true true true true true = true ∧ sitePlanDisplay true true true true true false = false := by decide

example : sitePlanDisplay true true true true true true = true := by decide
example : sitePlanDisplay true true true true true false = false := by decide

/- 原文
第十七条　建设单位在报批施工图设计文件时，应当在施工图设计说明中载明居住区公共服务配套设施建设的类型、建设位置、建筑面积等内容。
-/

/- 报批施工图时配建说明。建设单位报批施工图须在设计说明中列明配套设施类型、位置及建筑面积 -/
def constructionDrawingSubmission (submitsDrawingsForApproval identifiesType identifiesLocation identifiesFloorArea : Bool) : Bool :=
  submitsDrawingsForApproval && identifiesType && identifiesLocation && identifiesFloorArea

theorem constructionDrawingSubmissionBoundary :
    constructionDrawingSubmission true true true true = true ∧ constructionDrawingSubmission true true true false = false := by decide

example : constructionDrawingSubmission true true true true = true := by decide
example : constructionDrawingSubmission true true true false = false := by decide

/- 原文
第十八条　建设单位销售房屋时，除依法公示建设工程规划许可证、建筑工程施工许可证等外，应当一并公示居住区公共服务配套设施建设项目清单。
-/

/- 销售房屋时一并公开清单。建设单位销售房屋时除公开相关许可证外，一并公开设施建设项目清单 -/
def salesFacilityListDisclosure (developerSelling permitDisclosure facilityProjectListDisclosed : Bool) : Bool :=
  developerSelling && permitDisclosure && facilityProjectListDisclosed

theorem salesFacilityListDisclosureBoundary :
    salesFacilityListDisclosure true true true = true ∧ salesFacilityListDisclosure true true false = false := by decide

example : salesFacilityListDisclosure true true true = true := by decide
example : salesFacilityListDisclosure true true false = false := by decide

/- 原文
第二十条　县（市）住房和城乡建设部门应当会同有关部门建立联合巡查监督机制，对居住区公共服务配套设施建设项目进行动态监管以及联合竣工验收。对发现违规使用居住区公共服务配套设施的，应当及时纠正，并予以通报。
-/

/- 违规使用的纠正和通报。县市住建部门会同有关部门监督发现违规使用的及时纠正并通报 -/
def unauthorizedFacilityUseCorrection (jointFacilitySupervision unauthorizedUseFound promptCorrection notified : Bool) : Bool :=
  jointFacilitySupervision && unauthorizedUseFound && promptCorrection && notified

theorem unauthorizedFacilityUseCorrectionBoundary :
    unauthorizedFacilityUseCorrection true true true true = true ∧ unauthorizedFacilityUseCorrection true true true false = false := by decide

example : unauthorizedFacilityUseCorrection true true true true = true := by decide
example : unauthorizedFacilityUseCorrection true true true false = false := by decide

/- 原文
第二十二条　负有居住区公共服务配套设施监管职责的行政机关违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 直接责任人员处分条件。监管机关滥用职权玩忽职守或徇私舞弊的，处分直接负责主管人员及其他直接责任人员 -/
def supervisoryMisconductDiscipline (responsibleSupervisoryAuthority abuseOfPower dereliction favoritism directlyResponsible : Bool) : Bool :=
  responsibleSupervisoryAuthority && (abuseOfPower || dereliction || favoritism) && directlyResponsible

theorem supervisoryMisconductDisciplineBoundary :
    supervisoryMisconductDiscipline true true true true true = true ∧ supervisoryMisconductDiscipline true true true true false = false := by decide

example : supervisoryMisconductDiscipline true true true true true = true := by decide
example : supervisoryMisconductDiscipline true true true true false = false := by decide

/- 原文
第二十三条　违反本条例规定，应当承担法律责任的其他行为，依照相关法律、法规执行。
-/

/- 其他应追责行为适用法律法规。违反本条例应承担法律责任的其他行为依相关法律法规处理 -/
def otherRegulatoryLiability (otherRegulationViolation separateLegalLiability : Bool) : Bool :=
  otherRegulationViolation && separateLegalLiability

theorem otherRegulatoryLiabilityBoundary :
    otherRegulatoryLiability true true = true ∧ otherRegulatoryLiability true false = false := by decide

example : otherRegulatoryLiability true true = true := by decide
example : otherRegulatoryLiability true false = false := by decide

/- 原文
第二十四条　园区管委会、县（市）中心城区以外有条件的建制镇可以参照本条例执行。
-/

/- 参照执行的地域与主体。园区管委会和中心城区以外有条件的建制镇可参照执行 -/
def referenceApplicationEligibility (parkManagementCommittee organizedTown outsideCountyCityCenter hasNecessaryConditions : Bool) : Bool :=
  parkManagementCommittee || (organizedTown && outsideCountyCityCenter && hasNecessaryConditions)

theorem referenceApplicationEligibilityBoundary :
    referenceApplicationEligibility true true true true = true ∧ referenceApplicationEligibility false true true false = false := by decide

example : referenceApplicationEligibility true true true true = true := by decide
example : referenceApplicationEligibility false true true false = false := by decide

/- 原文
第二十五条　本条例自2025年9月1日起施行。
-/

/- 施行日。自2025年9月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def changjiResidentialRegulationEffective (date : Nat) : Bool :=
  decide (20250901 ≤ date)

theorem changjiResidentialRegulationEffectiveBoundary :
    changjiResidentialRegulationEffective 20250901 = true ∧ changjiResidentialRegulationEffective 20250831 = false := by decide

example : changjiResidentialRegulationEffective 20250901 = true := by decide
example : changjiResidentialRegulationEffective 20250831 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州居住区公共服务配套设施建设管理条例».Extra1
