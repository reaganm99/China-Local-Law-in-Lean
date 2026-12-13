import Std

/- 《洛阳市旅游条例》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284bcdaa0aa0
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市旅游条例»

/- 原文
第一条　为了保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，有效保护、合理开发和综合利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》以及有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。立法保护旅游者和旅游经营者合法权益并规范旅游市场秩序 -/
def tourismPurpose (protectsTourismRights regulatesMarket : Bool) : Bool :=
  protectsTourismRights && regulatesMarket

theorem tourismPurposeRequiresProtectsTourismRights (protectsTourismRights regulatesMarket : Bool)
    (h : tourismPurpose protectsTourismRights regulatesMarket = true) : protectsTourismRights = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismPurpose true true = true := rfl
example : tourismPurpose false true = false := rfl

/- 原文
第二条　本市行政区域内的旅游活动以及旅游开发、经营、管理、服务等活动，适用本条例。
-/

/- 适用范围。本市行政区域内的旅游及相关活动适用本条例 -/
def tourismScope (withinCity tourismOrRelatedActivity : Bool) : Bool :=
  withinCity && tourismOrRelatedActivity

theorem tourismScopeRequiresWithinCity (withinCity tourismOrRelatedActivity : Bool)
    (h : tourismScope withinCity tourismOrRelatedActivity = true) : withinCity = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismScope true true = true := rfl
example : tourismScope false true = false := rfl

/- 原文
第三条　市、县（市、区）人民政府应当加强对旅游工作的组织和领导，把旅游业发展纳入国民经济和社会发展规划，建立健全旅游综合协调机制，组织制定和实施促进旅游业持续健康发展的政策措施，统筹解决旅游业发展的重大问题，推动旅游业与相关产业的协调、融合发展。
-/

/- 政府组织协调。市或县级政府应将旅游纳入发展规划并建立健全综合协调机制 -/
def tourismGovernmentPlanning (includesTourismInDevelopmentPlan maintainsCoordinationMechanism : Bool) : Bool :=
  includesTourismInDevelopmentPlan && maintainsCoordinationMechanism

theorem tourismGovernmentPlanningRequiresIncludesTourismInDevelopmentPlan (includesTourismInDevelopmentPlan maintainsCoordinationMechanism : Bool)
    (h : tourismGovernmentPlanning includesTourismInDevelopmentPlan maintainsCoordinationMechanism = true) : includesTourismInDevelopmentPlan = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismGovernmentPlanning true true = true := rfl
example : tourismGovernmentPlanning false true = false := rfl

/- 原文
第五条　市、县（市、区）人民政府应当按照本行政区域国民经济和社会发展规划的要求，组织编制旅游发展规划，对本行政区域的旅游资源保护、旅游基础设施和公共服务设施建设、旅游市场开发、旅游形象推广等进行统筹安排。重点旅游资源开发利用应当编制专项规划，对特定区域内的旅游资源保护以及旅游项目、设施、服务功能配套提出具体要求。
-/

/- 重点旅游资源专项规划。重点资源开发利用应编制专项规划，提出区域内保护及配套要求 -/
def priorityResourcePlan (hasSpecialPlan specifiesProtectionAndSupport : Bool) : Bool :=
  hasSpecialPlan && specifiesProtectionAndSupport

theorem priorityResourcePlanRequiresHasSpecialPlan (hasSpecialPlan specifiesProtectionAndSupport : Bool)
    (h : priorityResourcePlan hasSpecialPlan specifiesProtectionAndSupport = true) : hasSpecialPlan = true :=
  (Bool.and_eq_true_iff.mp h).1

example : priorityResourcePlan true true = true := rfl
example : priorityResourcePlan false true = false := rfl

/- 原文
第七条　市、县（市、区）人民政府应当将乡村旅游纳入新农村建设的整体布局，完善乡村旅游服务体系。
旅游主管部门应当逐步引导乡村旅游转型升级，开展乡村旅游标准化评审工作，提升乡村旅游服务质量。
-/

/- 乡村旅游。市或县级政府应将乡村旅游纳入新农村建设布局并完善服务体系 -/
def ruralTourismPlanning (integratedInRuralDevelopment improvesServiceSystem : Bool) : Bool :=
  integratedInRuralDevelopment && improvesServiceSystem

theorem ruralTourismPlanningRequiresIntegratedInRuralDevelopment (integratedInRuralDevelopment improvesServiceSystem : Bool)
    (h : ruralTourismPlanning integratedInRuralDevelopment improvesServiceSystem = true) : integratedInRuralDevelopment = true :=
  (Bool.and_eq_true_iff.mp h).1

example : ruralTourismPlanning true true = true := rfl
example : ruralTourismPlanning false true = false := rfl

/- 原文
第八条　市、县（市、区）人民政府应当加强旅游公共服务体系建设，完善旅游交通标识、旅游导向标识等旅游标识系统和旅游停车场、自驾车营地、旅游公厕等旅游公共服务设施。
-/

/- 旅游公共服务。市或县级政府应完善旅游标识系统和旅游公共服务设施 -/
def publicTourismFacilities (improvesSignage improvesPublicFacilities : Bool) : Bool :=
  improvesSignage && improvesPublicFacilities

theorem publicTourismFacilitiesRequiresImprovesSignage (improvesSignage improvesPublicFacilities : Bool)
    (h : publicTourismFacilities improvesSignage improvesPublicFacilities = true) : improvesSignage = true :=
  (Bool.and_eq_true_iff.mp h).1

example : publicTourismFacilities true true = true := rfl
example : publicTourismFacilities false true = false := rfl

/- 原文
第九条　市、县（市、区）人民政府应当在公共交通枢纽、商业中心、旅游景区、车站、机场、码头等旅游者集中场所设置公益性的旅游咨询机构或者导览设施，为旅游者提供本地及周边区域相关旅游信息。
市、县（市、区）人民政府应当建立旅游监测和旅游公共信息数据服务平台，在开放、共享、有效、安全的原则下，采集和发布旅游公共信息数据、产业运行监测分析数据、旅游者群体行为数据等。统计、公安、工商、交通、民航、铁路、通信等部门应当支持并与旅游主管部门实现涉旅信息共享。
旅游经营者和其他相关组织应当如实制作和保存完整的业务档案，按照有关规定及时向旅游主管部门报送真实、准确、完整的统计信息。
-/

/- 公益咨询与导览。在旅游者集中场所须设置公益性旅游咨询机构或导览设施并提供相关旅游信息 -/
def visitorInformation (publicConsultationOrGuide providesRegionalInformation : Bool) : Bool :=
  publicConsultationOrGuide && providesRegionalInformation

theorem visitorInformationRequiresPublicConsultationOrGuide (publicConsultationOrGuide providesRegionalInformation : Bool)
    (h : visitorInformation publicConsultationOrGuide providesRegionalInformation = true) : publicConsultationOrGuide = true :=
  (Bool.and_eq_true_iff.mp h).1

example : visitorInformation true true = true := rfl
example : visitorInformation false true = false := rfl

/- 原文
第十条　旅游资源开发利用应当符合旅游发展规划并按照规定办理有关手续；有关行政管理部门在项目审批前，应当征求同级旅游主管部门的意见。
对公民、法人和其他组织的生产、生活可能产生重大影响的，以及其他建设项目对旅游资源保护有重大影响的，应当听取有关利害关系人的意见；涉及公共利益的重大事项，应当向社会公告，并举行听证会，听取各方面的意见。
-/

/- 规划与审批。资源开发利用应符合旅游发展规划，项目审批前须征求同级旅游主管部门意见 -/
def developmentApproval (conformsToTourismPlan consultedPeerTourismAuthorityBeforeApproval : Bool) : Bool :=
  conformsToTourismPlan && consultedPeerTourismAuthorityBeforeApproval

theorem developmentApprovalRequiresConformsToTourismPlan (conformsToTourismPlan consultedPeerTourismAuthorityBeforeApproval : Bool)
    (h : developmentApproval conformsToTourismPlan consultedPeerTourismAuthorityBeforeApproval = true) : conformsToTourismPlan = true :=
  (Bool.and_eq_true_iff.mp h).1

example : developmentApproval true true = true := rfl
example : developmentApproval false true = false := rfl

/- 原文
第十三条　旅游经营者应当遵循诚实信用原则，不得编造、发布虚假旅游信息，向旅游者隐瞒真实情况，降低服务标准。
-/

/- 诚信信息义务。旅游经营者不得编造发布虚假旅游信息或隐瞒真实情况 -/
def tourismDisclosure (noFabricatedInformation noConcealment : Bool) : Bool :=
  noFabricatedInformation && noConcealment

theorem tourismDisclosureRequiresNoFabricatedInformation (noFabricatedInformation noConcealment : Bool)
    (h : tourismDisclosure noFabricatedInformation noConcealment = true) : noFabricatedInformation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismDisclosure true true = true := rfl
example : tourismDisclosure false true = false := rfl

/- 原文
第十五条　旅行社设立的专门招徕旅游者、提供旅游咨询的服务网点应当接受旅行社的统一管理，不得自行聘用、委派导游和领队人员，不得再设立分支，不得以服务网点名义对外签订合同或者从事招徕、咨询以外的活动。
-/

/- 服务网点管理。网点接受旅行社统一管理且不得再设分支 -/
def agencyOutletManagement (managedByAgency noAdditionalBranches : Bool) : Bool :=
  managedByAgency && noAdditionalBranches

theorem agencyOutletManagementRequiresManagedByAgency (managedByAgency noAdditionalBranches : Bool)
    (h : agencyOutletManagement managedByAgency noAdditionalBranches = true) : managedByAgency = true :=
  (Bool.and_eq_true_iff.mp h).1

example : agencyOutletManagement true true = true := rfl
example : agencyOutletManagement false true = false := rfl

/- 原文
第十六条　旅行社应当按照国家和省有关规定缴纳旅游服务质量保证金或者提供银行担保。
旅游服务质量保证金实行专项管理，不得挪作他用。
-/

/- 质量保证金及银行担保。按照国家和省有关规定缴纳旅游服务质量保证金或提供银行担保 -/
def agencyQualitySecurity (followsNationalAndProvincialRules depositOrBankGuarantee : Bool) : Bool :=
  followsNationalAndProvincialRules && depositOrBankGuarantee

theorem agencyQualitySecurityRequiresFollowsNationalAndProvincialRules (followsNationalAndProvincialRules depositOrBankGuarantee : Bool)
    (h : agencyQualitySecurity followsNationalAndProvincialRules depositOrBankGuarantee = true) : followsNationalAndProvincialRules = true :=
  (Bool.and_eq_true_iff.mp h).1

example : agencyQualitySecurity true true = true := rfl
example : agencyQualitySecurity false true = false := rfl

/- 原文
第十七条　旅行社组织旅游活动，应当与旅游者订立书面旅游合同。书面旅游合同的格式可以参照国务院旅游主管部门和工商行政管理部门联合推荐的示范合同文本。
旅行社使用自制格式合同的，应当在使用前将合同告知当地旅游主管部门和工商行政管理部门。
-/

/- 书面合同。旅行社组织旅游活动时须与旅游者订立书面旅游合同 -/
def organizedTravelContract (agencyOrganizesTour writtenAgreementWithTourist : Bool) : Bool :=
  agencyOrganizesTour && writtenAgreementWithTourist

theorem organizedTravelContractRequiresAgencyOrganizesTour (agencyOrganizesTour writtenAgreementWithTourist : Bool)
    (h : organizedTravelContract agencyOrganizesTour writtenAgreementWithTourist = true) : agencyOrganizesTour = true :=
  (Bool.and_eq_true_iff.mp h).1

example : organizedTravelContract true true = true := rfl
example : organizedTravelContract false true = false := rfl

/- 原文
第十八条　通过网络经营旅行社业务的，应当依法取得旅行社经营许可，并在其网站主页的显著位置加贴营业执照的电子链接标识，标明其旅行社经营许可证信息。
代理其他旅行社旅游产品的，应当核实旅游产品实际提供商的营业执照和经营许可，并在旅游产品页面的显著位置标明旅游产品实际提供商的旅行社经营许可证信息，并表明其代理旅行社身份。
第三方交易平台为旅行社提供交易服务的，应当核实旅行社的营业执照和经营许可，并在旅游产品页面的显著位置标明旅游产品实际提供商的旅行社经营许可证信息。
-/

/- 网络经营主页公示。主页显著位置加贴营业执照电子链接标识并标明旅行社经营许可证信息 -/
def onlineAgencyHomepage (prominentElectronicBusinessLicenseLink displaysTravelAgencyPermitInformation : Bool) : Bool :=
  prominentElectronicBusinessLicenseLink && displaysTravelAgencyPermitInformation

theorem onlineAgencyHomepageRequiresProminentElectronicBusinessLicenseLink (prominentElectronicBusinessLicenseLink displaysTravelAgencyPermitInformation : Bool)
    (h : onlineAgencyHomepage prominentElectronicBusinessLicenseLink displaysTravelAgencyPermitInformation = true) : prominentElectronicBusinessLicenseLink = true :=
  (Bool.and_eq_true_iff.mp h).1

example : onlineAgencyHomepage true true = true := rfl
example : onlineAgencyHomepage false true = false := rfl

/- 原文
第十九条　俱乐部、车友会以及其他召集旅游者的单位和个人未取得旅行社经营许可的，不得从事旅行社业务。
-/

/- 无许可不得经营。召集旅游者的俱乐部未取得旅行社经营许可时不得经营旅行社业务 -/
def clubAgencyProhibition (clubGathersTourists lacksTravelAgencyPermit : Bool) : Bool :=
  clubGathersTourists && lacksTravelAgencyPermit

theorem clubAgencyProhibitionRequiresClubGathersTourists (clubGathersTourists lacksTravelAgencyPermit : Bool)
    (h : clubAgencyProhibition clubGathersTourists lacksTravelAgencyPermit = true) : clubGathersTourists = true :=
  (Bool.and_eq_true_iff.mp h).1

example : clubAgencyProhibition true true = true := rfl
example : clubAgencyProhibition false true = false := rfl

/- 原文
第二十一条　导游人员不得有下列行为：
（一）向旅游者兜售物品或者购买旅游者的物品；
（二）以明示或者暗示的方式向旅游者索要小费；
（三）欺骗、胁迫旅游者消费；
（四）向执业旅行社以外的其他旅游经营者索要业务促销费用；
（五）其他违反法律法规的行为。
-/

/- 第二项索要小费。导游不得以明示或暗示方式要求旅游者给付小费 -/
def guideTipProhibition (guideRequestsGratuity requestExplicitOrImplicit : Bool) : Bool :=
  guideRequestsGratuity && requestExplicitOrImplicit

theorem guideTipProhibitionRequiresGuideRequestsGratuity (guideRequestsGratuity requestExplicitOrImplicit : Bool)
    (h : guideTipProhibition guideRequestsGratuity requestExplicitOrImplicit = true) : guideRequestsGratuity = true :=
  (Bool.and_eq_true_iff.mp h).1

example : guideTipProhibition true true = true := rfl
example : guideTipProhibition false true = false := rfl

/- 原文
第二十二条　旅游景区开放，应当具备《中华人民共和国旅游法》规定的条件。
旅游景区经营者在景区开放经营前，应当听取旅游主管部门的意见。
-/

/- 景区开放条件。旅游景区开放前须具备旅游法规定的条件 -/
def scenicSiteOpening (opensScenicSite meetsTourismLawConditions : Bool) : Bool :=
  opensScenicSite && meetsTourismLawConditions

theorem scenicSiteOpeningRequiresOpensScenicSite (opensScenicSite meetsTourismLawConditions : Bool)
    (h : scenicSiteOpening opensScenicSite meetsTourismLawConditions = true) : opensScenicSite = true :=
  (Bool.and_eq_true_iff.mp h).1

example : scenicSiteOpening true true = true := rfl
example : scenicSiteOpening false true = false := rfl

/- 原文
第二十三条　旅游景区应当建立安全管理责任制，设置内部安全管理机构或者专门人员，落实安全措施，定期组织救援演练，提高应急救援能力。
旅游景区应当对危险性区域和危险性项目，设立明显的安全警示标志，并采取必要的防护措施。
旅游景区应当公布景区主管部门核定的景区最大承载量。旅游者人数达到或者接近核定最大承载量的百分之八十时，应当提前公告并同时向当地人民政府报告，景区和当地人民政府应当及时进行疏导，采取分时段进入或者限制进入等措施。
-/

/- 景区责任安排。景区建立安全管理责任制并设置内部管理机构或专门人员 -/
def scenicSiteResponsibleStaff (hasResponsibilitySystem hasInternalUnitOrDedicatedStaff : Bool) : Bool :=
  hasResponsibilitySystem && hasInternalUnitOrDedicatedStaff

theorem scenicSiteResponsibleStaffRequiresHasResponsibilitySystem (hasResponsibilitySystem hasInternalUnitOrDedicatedStaff : Bool)
    (h : scenicSiteResponsibleStaff hasResponsibilitySystem hasInternalUnitOrDedicatedStaff = true) : hasResponsibilitySystem = true :=
  (Bool.and_eq_true_iff.mp h).1

example : scenicSiteResponsibleStaff true true = true := rfl
example : scenicSiteResponsibleStaff false true = false := rfl

/- 原文
第二十五条　旅游景区应当按照国家或者行业标准，统一规划，合理设置停车、环卫、通讯、医疗和紧急救援等必要的配套服务设施。
旅游景区应当设置符合国家标准的游览引导标识系统，并在明显位置公示旅游咨询、投诉和救助电话。
-/

/- 配套设施规划。旅游景区按照国家或行业标准统一规划并合理设置必要的配套设施 -/
def scenicSiteFacilityPlanning (followsStateOrIndustryStandards plannedSupportingFacilities : Bool) : Bool :=
  followsStateOrIndustryStandards && plannedSupportingFacilities

theorem scenicSiteFacilityPlanningRequiresFollowsStateOrIndustryStandards (followsStateOrIndustryStandards plannedSupportingFacilities : Bool)
    (h : scenicSiteFacilityPlanning followsStateOrIndustryStandards plannedSupportingFacilities = true) : followsStateOrIndustryStandards = true :=
  (Bool.and_eq_true_iff.mp h).1

example : scenicSiteFacilityPlanning true true = true := rfl
example : scenicSiteFacilityPlanning false true = false := rfl

/- 原文
第二十六条　国有旅游景区根据情况，每年应当安排一定的时间对公众免费开放。
国有旅游景区应当加入洛阳旅游年票系统，并按照服务标准为游客提供优质服务。
鼓励非国有旅游景区每年安排一定的时间对公众免费开放，加入洛阳旅游年票系统。
旅游主管部门应当加强对旅游年票系统的监督和管理。
-/

/- 国有景区免费开放。国有旅游景区每年根据情况安排一定时间免费向公众开放 -/
def annualFreeAccess (stateOwnedScenicSite providesAnnualFreePublicAccess : Bool) : Bool :=
  stateOwnedScenicSite && providesAnnualFreePublicAccess

theorem annualFreeAccessRequiresStateOwnedScenicSite (stateOwnedScenicSite providesAnnualFreePublicAccess : Bool)
    (h : annualFreeAccess stateOwnedScenicSite providesAnnualFreePublicAccess = true) : stateOwnedScenicSite = true :=
  (Bool.and_eq_true_iff.mp h).1

example : annualFreeAccess true true = true := rfl
example : annualFreeAccess false true = false := rfl

/- 原文
第二十七条　旅游景区应当加强对讲解人员的培训，为旅游者提供优质服务。国家A级旅游景区还应当利用现代信息技术，为游客提供自助讲解服务。
旅游景区不得阻碍随团导游的讲解。
国家和省对博物馆、纪念馆、陈列馆讲解人员管理另有规定的，从其规定。
-/

/- 国家A级景区讲解服务。国家A级景区提供使用现代信息技术的自助讲解服务 -/
def ratedSiteGuideService (nationalARatedSite techEnabledSelfGuidedService : Bool) : Bool :=
  nationalARatedSite && techEnabledSelfGuidedService

theorem ratedSiteGuideServiceRequiresNationalARatedSite (nationalARatedSite techEnabledSelfGuidedService : Bool)
    (h : ratedSiteGuideService nationalARatedSite techEnabledSelfGuidedService = true) : nationalARatedSite = true :=
  (Bool.and_eq_true_iff.mp h).1

example : ratedSiteGuideService true true = true := rfl
example : ratedSiteGuideService false true = false := rfl

/- 原文
第二十九条　从事旅游客车（船）经营的企业，应当具有旅游客运资质，并依法取得相关证照。
旅游客车（船）应当符合国家有关服务质量标准。
-/

/- 旅游客运经营条件。企业须有旅游客运资质且依法取得相关证照 -/
def touristTransportCredentials (qualifiedForTouristTransport hasRequiredLicenses : Bool) : Bool :=
  qualifiedForTouristTransport && hasRequiredLicenses

theorem touristTransportCredentialsRequiresQualifiedForTouristTransport (qualifiedForTouristTransport hasRequiredLicenses : Bool)
    (h : touristTransportCredentials qualifiedForTouristTransport hasRequiredLicenses = true) : qualifiedForTouristTransport = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristTransportCredentials true true = true := rfl
example : touristTransportCredentials false true = false := rfl

/- 原文
第三十条　旅游客车（船）经营者应当按照与旅行社签订的书面旅游运输合同提供服务，不得擅自变更旅游运输线路、更换运输工具、搭载与旅游团队无关的人员。
旅游客车（船）经营者有权拒绝不符合安全运行规定的旅游行程计划。
-/

/- 旅游运输履约。按书面合同提供服务，不得擅自变更线路 -/
def touristTransportContractCompliance (followsWrittenTransportContract noUnauthorizedRouteChange : Bool) : Bool :=
  followsWrittenTransportContract && noUnauthorizedRouteChange

theorem touristTransportContractComplianceRequiresFollowsWrittenTransportContract (followsWrittenTransportContract noUnauthorizedRouteChange : Bool)
    (h : touristTransportContractCompliance followsWrittenTransportContract noUnauthorizedRouteChange = true) : followsWrittenTransportContract = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristTransportContractCompliance true true = true := rfl
example : touristTransportContractCompliance false true = false := rfl

/- 原文
第三十一条　旅游宾馆、饭店按照国家规定实行星级评定制度。评定范围、标准和程序按照国家和本省的有关规定执行。
旅游宾馆、饭店的星级标志，应当置于前厅明显的位置。
-/

/- 星级评定程序。旅游宾馆饭店实行国家规定的星级评定，程序依国家和本省规定执行 -/
def hotelRatingRules (stateHotelRatingSystem followsStateAndProvincialProcedure : Bool) : Bool :=
  stateHotelRatingSystem && followsStateAndProvincialProcedure

theorem hotelRatingRulesRequiresStateHotelRatingSystem (stateHotelRatingSystem followsStateAndProvincialProcedure : Bool)
    (h : hotelRatingRules stateHotelRatingSystem followsStateAndProvincialProcedure = true) : stateHotelRatingSystem = true :=
  (Bool.and_eq_true_iff.mp h).1

example : hotelRatingRules true true = true := rfl
example : hotelRatingRules false true = false := rfl

/- 原文
第三十二条　旅游购物场所经营者应当向旅游者提供有关商品或者服务的真实信息，明码标价，公平交易，不得进行虚假宣传，不得诱骗旅游者消费，不得强制旅游者进行交易。
-/

/- 购物信息和价格。旅游购物场所经营者应提供真实信息并明码标价 -/
def touristShopTransparency (truthfulProductOrServiceInformation clearlyMarkedPrices : Bool) : Bool :=
  truthfulProductOrServiceInformation && clearlyMarkedPrices

theorem touristShopTransparencyRequiresTruthfulProductOrServiceInformation (truthfulProductOrServiceInformation clearlyMarkedPrices : Bool)
    (h : touristShopTransparency truthfulProductOrServiceInformation clearlyMarkedPrices = true) : truthfulProductOrServiceInformation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristShopTransparency true true = true := rfl
example : touristShopTransparency false true = false := rfl

/- 原文
第三十三条　旅游营业性演出和旅游娱乐活动应当遵守法律、法规，尊重民族风俗习惯，禁止宣扬封建迷信，禁止从事淫秽、赌博等违法活动，不得在活动中诱骗、强迫旅游者消费。
-/

/- 旅游营业性演出。旅游营业性演出应守法并尊重民族风俗习惯 -/
def commercialShowConduct (compliesWithLaws respectsEthnicCustoms : Bool) : Bool :=
  compliesWithLaws && respectsEthnicCustoms

theorem commercialShowConductRequiresCompliesWithLaws (compliesWithLaws respectsEthnicCustoms : Bool)
    (h : commercialShowConduct compliesWithLaws respectsEthnicCustoms = true) : compliesWithLaws = true :=
  (Bool.and_eq_true_iff.mp h).1

example : commercialShowConduct true true = true := rfl
example : commercialShowConduct false true = false := rfl

/- 原文
第三十四条　旅游者在旅游活动中享有下列权利：
（一）人身、财产安全得到保障；
（二）人格尊严、民族风俗习惯和宗教信仰受到尊重；
（三）知悉旅游经营者及从业人员资质证件和所提供产品及服务的真实情况；
（四）自主选择旅游经营者及服务方式、服务项目，拒绝强制交易；
（五）按照合同约定，获得质价相符的旅游商品和旅游服务；
（六）自主决定接受或者不接受合同约定以外的服务；
（七）法律、法规规定或者旅游合同约定的其他权利。
-/

/- 第四项自主选择。旅游者有权自主选择经营者和服务并拒绝强制交易 -/
def touristFreedomOfChoice (freeChoiceOfOperatorAndServices canRejectForcedTransaction : Bool) : Bool :=
  freeChoiceOfOperatorAndServices && canRejectForcedTransaction

theorem touristFreedomOfChoiceRequiresFreeChoiceOfOperatorAndServices (freeChoiceOfOperatorAndServices canRejectForcedTransaction : Bool)
    (h : touristFreedomOfChoice freeChoiceOfOperatorAndServices canRejectForcedTransaction = true) : freeChoiceOfOperatorAndServices = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristFreedomOfChoice true true = true := rfl
example : touristFreedomOfChoice false true = false := rfl

/- 原文
第三十五条　旅游者在旅游活动中不得有下列行为：
（一）扰乱公共汽车、电车、火车、船舶、航空器或者其他公共交通工具上的秩序；
（二）破坏公共环境卫生、公共设施；
（三）违反旅游地社会风俗、民族生活习惯；
（四）刻划、涂污或者以其他方式损坏旅游地文物古迹；
（五）参与赌博、色情等活动；
（六）严重扰乱旅游秩序的其他行为。
-/

/- 第二项公共设施与环境。旅游活动中不得破坏公共环境卫生和公共设施 -/
def touristPublicPropertyConduct (preservesPublicSanitation preservesPublicFacilities : Bool) : Bool :=
  preservesPublicSanitation && preservesPublicFacilities

theorem touristPublicPropertyConductRequiresPreservesPublicSanitation (preservesPublicSanitation preservesPublicFacilities : Bool)
    (h : touristPublicPropertyConduct preservesPublicSanitation preservesPublicFacilities = true) : preservesPublicSanitation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristPublicPropertyConduct true true = true := rfl
example : touristPublicPropertyConduct false true = false := rfl

/- 原文
第三十六条　旅游者与旅游经营者发生纠纷或者认为其合法权益受到侵害时，可以通过下列途径解决：
（一）双方协商；
（二）申请旅游行业组织、消费者权益保护组织调解；
（三）向旅游、工商行政管理、价格等有关部门投诉；
（四）旅游合同中约定有仲裁条款或者事后达成书面仲裁协议的，提请仲裁机构仲裁；
（五）向人民法院提起诉讼。
-/

/- 第四项仲裁途径。旅游纠纷或权益受侵害且存在合同仲裁条款或事后书面协议时可申请仲裁 -/
def touristArbitration (tourismDisputeOrRightsInfringement arbitrationClauseOrWrittenAgreement : Bool) : Bool :=
  tourismDisputeOrRightsInfringement && arbitrationClauseOrWrittenAgreement

theorem touristArbitrationRequiresTourismDisputeOrRightsInfringement (tourismDisputeOrRightsInfringement arbitrationClauseOrWrittenAgreement : Bool)
    (h : touristArbitration tourismDisputeOrRightsInfringement arbitrationClauseOrWrittenAgreement = true) : tourismDisputeOrRightsInfringement = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristArbitration true true = true := rfl
example : touristArbitration false true = false := rfl

/- 原文
第三十七条　县（市、区）人民政府应当按照属地管理原则，加强对旅游市场监督管理工作的领导。
县（市、区）人民政府应当指定或者设立统一的旅游投诉受理机构。
-/

/- 统一投诉受理。县级政府应指定或设立统一旅游投诉受理机构 -/
def countyTourismComplaints (singleComplaintOffice designatedOrEstablishedByCounty : Bool) : Bool :=
  singleComplaintOffice && designatedOrEstablishedByCounty

theorem countyTourismComplaintsRequiresSingleComplaintOffice (singleComplaintOffice designatedOrEstablishedByCounty : Bool)
    (h : countyTourismComplaints singleComplaintOffice designatedOrEstablishedByCounty = true) : singleComplaintOffice = true :=
  (Bool.and_eq_true_iff.mp h).1

example : countyTourismComplaints true true = true := rfl
example : countyTourismComplaints false true = false := rfl

/- 原文
第三十八条　市、县（市、区）人民政府应当加强旅游行政执法队伍建设，组织旅游、民族宗教、公安、交通运输、林业、水利、文化、文物、卫生和计划生育、工商行政管理、质量技术监督、安全监管、食品药品监管、价格等有关部门，建立健全旅游联合执法机制，加强对旅游市场和旅游服务质量的监督检查，依法查处旅游违法行为。
-/

/- 联合执法。市或县级政府组织有关部门建立联合执法机制并加强市场和服务质量监督检查 -/
def tourismJointEnforcement (createsJointEnforcementMechanism inspectsMarketAndServiceQuality : Bool) : Bool :=
  createsJointEnforcementMechanism && inspectsMarketAndServiceQuality

theorem tourismJointEnforcementRequiresCreatesJointEnforcementMechanism (createsJointEnforcementMechanism inspectsMarketAndServiceQuality : Bool)
    (h : tourismJointEnforcement createsJointEnforcementMechanism inspectsMarketAndServiceQuality = true) : createsJointEnforcementMechanism = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismJointEnforcement true true = true := rfl
example : tourismJointEnforcement false true = false := rfl

/- 原文
第三十九条　旅游主管部门在旅游行政执法过程中有权询问有关单位和个人，查阅、复制相关文件和资料。有关单位和个人应当如实提供相关资料和情况，配合相关询问和调查，不得拒绝、阻碍或者隐瞒。
-/

/- 执法调查配合。有关单位和个人应如实提供资料情况并配合询问调查 -/
def tourismInquiryCooperation (providesAccurateMaterials cooperatesWithInquiry : Bool) : Bool :=
  providesAccurateMaterials && cooperatesWithInquiry

theorem tourismInquiryCooperationRequiresProvidesAccurateMaterials (providesAccurateMaterials cooperatesWithInquiry : Bool)
    (h : tourismInquiryCooperation providesAccurateMaterials cooperatesWithInquiry = true) : providesAccurateMaterials = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismInquiryCooperation true true = true := rfl
example : tourismInquiryCooperation false true = false := rfl

/- 原文
第四十二条　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
-/

/- 处罚规则衔接。违反条例且法律法规已有处罚规定时从其规定 -/
def tourismExistingPenalty (violatesLocalRegulation existingLegalPenalty : Bool) : Bool :=
  violatesLocalRegulation && existingLegalPenalty

theorem tourismExistingPenaltyRequiresViolatesLocalRegulation (violatesLocalRegulation existingLegalPenalty : Bool)
    (h : tourismExistingPenalty violatesLocalRegulation existingLegalPenalty = true) : violatesLocalRegulation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismExistingPenalty true true = true := rfl
example : tourismExistingPenalty false true = false := rfl

/- 原文
第四十三条　违反本条例第十三条规定，制作、发布虚假旅游信息，向旅游者隐瞒真实情况的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款。
-/

/- 直接责任人员罚款。直接负责的主管人员及其他直接责任人员罚款五千至二万元 -/
def directFalseInformationFine (yuan : Nat) : Bool :=
  decide (5000 ≤ yuan ∧ yuan ≤ 20000)

theorem directFalseInformationFineBoundary : directFalseInformationFine 5000 = true := by decide

example : directFalseInformationFine 5000 = true := by decide
example : directFalseInformationFine 4999 = false := by decide

/- 原文
第四十四条　违反本条例第十八条第一款、第十九条规定，未经许可经营旅行社业务的，由旅游主管部门或者工商行政管理部门责令改正，没收违法所得，并处二万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上一万元以下罚款。
-/

/- 有关责任人员罚款。未经许可经营旅行社业务的有关责任人员罚款二千至一万元 -/
def unlicensedAgencyPersonnelFine (yuan : Nat) : Bool :=
  decide (2000 ≤ yuan ∧ yuan ≤ 10000)

theorem unlicensedAgencyPersonnelFineBoundary : unlicensedAgencyPersonnelFine 10000 = true := by decide

example : unlicensedAgencyPersonnelFine 10000 = true := by decide
example : unlicensedAgencyPersonnelFine 10001 = false := by decide

/- 原文
第四十七条　本条例所称旅游资源，是指具有旅游开发利用价值，能产生经济效益、社会效益、环境效益的自然资源、人文资源和其他社会资源。
本条例所称旅游业，是指利用旅游资源和设施，为旅游者提供游览、度假、交通、住宿、餐饮、购物、娱乐和旅游商务会展、旅游信息等服务的综合性产业。
本条例所称旅游经营者，是指旅行社、导游服务公司、旅游景区、旅游度假区、旅游饭店、旅游家庭宾馆、旅游车船公司、旅游索道公司、旅游购物场所、旅游休闲娱乐场所、旅游网络公司和旅游线路经营者等从事旅游经营活动的单位和个人。
-/

/- 旅游资源。旅游资源应具有旅游开发利用价值并能产生文本所列效益 -/
def tourismResourceDefinition (tourismDevelopmentValue potentialEconomicSocialEnvironmentalBenefits : Bool) : Bool :=
  tourismDevelopmentValue && potentialEconomicSocialEnvironmentalBenefits

theorem tourismResourceDefinitionRequiresTourismDevelopmentValue (tourismDevelopmentValue potentialEconomicSocialEnvironmentalBenefits : Bool)
    (h : tourismResourceDefinition tourismDevelopmentValue potentialEconomicSocialEnvironmentalBenefits = true) : tourismDevelopmentValue = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismResourceDefinition true true = true := rfl
example : tourismResourceDefinition false true = false := rfl

end LocalLaw.«河南省».«洛阳市».«洛阳市旅游条例»
