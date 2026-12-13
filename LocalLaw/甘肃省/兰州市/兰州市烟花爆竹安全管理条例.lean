import Std

/- 《兰州市烟花爆竹安全管理条例》
兰州市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2021-12-02
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市烟花爆竹安全管理条例»

/- 原文
第一条　为了加强烟花爆竹安全管理，改善大气环境质量，保障公共安全和人身、财产安全，根据国家相关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。改善大气环境质量，保障公共安全和人身、财产安全。 -/
def ordinancePurposeApplies (environmentQuality publicSafety personalPropertySafety : Bool) : Bool :=
  environmentQuality && publicSafety && personalPropertySafety
theorem ordinancePurposeTrigger (environmentQuality publicSafety personalPropertySafety : Bool) :
    ordinancePurposeApplies environmentQuality publicSafety personalPropertySafety = true ↔ (environmentQuality = true) ∧ (publicSafety = true) ∧ (personalPropertySafety = true) := by
  cases environmentQuality <;> cases publicSafety <;> cases personalPropertySafety <;> decide
example : ordinancePurposeApplies true true true = true := by decide
example : ordinancePurposeApplies true false true = false := by decide

/- 原文
第三条　本市烟花爆竹安全管理坚持教育引导、严格管控、综合治理的原则。
-/

/- 管理原则。烟花爆竹安全管理坚持教育引导、严格管控及综合治理。 -/
def managementPrinciplesApplies (education strictManagement comprehensiveGovernance : Bool) : Bool :=
  education && strictManagement && comprehensiveGovernance
theorem managementPrinciplesTrigger (education strictManagement comprehensiveGovernance : Bool) :
    managementPrinciplesApplies education strictManagement comprehensiveGovernance = true ↔ (education = true) ∧ (strictManagement = true) ∧ (comprehensiveGovernance = true) := by
  cases education <;> cases strictManagement <;> cases comprehensiveGovernance <;> decide
example : managementPrinciplesApplies true true true = true := by decide
example : managementPrinciplesApplies true true false = false := by decide

/- 原文
第五条　机关、团体、企事业单位和社会组织，社区居民委员会、村民委员会、业主委员会和物业管理企业，应当协助做好本单位或者本区域燃放烟花爆竹的安全管理工作，宣传、教育和引导公民依法、文明、安全燃放烟花爆竹。
-/

/- 部分协助主体。居委会、业委会、物业管理企业均有协助安全管理和宣传教育职责。 -/
def communityAssistanceApplies (communityCommittee ownersCommittee propertyCompany : Bool) : Bool :=
  communityCommittee || ownersCommittee || propertyCompany
theorem communityAssistanceTrigger (communityCommittee ownersCommittee propertyCompany : Bool) :
    communityAssistanceApplies communityCommittee ownersCommittee propertyCompany = true ↔ (communityCommittee = true) ∨ (ownersCommittee = true) ∨ (propertyCompany = true) := by
  cases communityCommittee <;> cases ownersCommittee <;> cases propertyCompany <;> decide
example : communityAssistanceApplies false true false = true := by decide
example : communityAssistanceApplies false false false = false := by decide

/- 原文
第九条　本市允许经营、燃放的烟花爆竹品种和规格由市应急管理部门会同生态环境、公安、市场监管部门确定，并向社会公布产品目录。
禁止经营、储存、运输、燃放未列入前款目录的烟花爆竹产品。
违法生产、经营、储存、运输、燃放烟花爆竹的有关信息，纳入本市公共信用信息服务系统。
-/

/- 目录发布。市应急管理部门会同有关部门确定产品目录并向社会公布。 -/
def catalogPublicationApplies (cityEmergencyDepartment jointlyDetermined : Bool) : Bool :=
  cityEmergencyDepartment && jointlyDetermined
theorem catalogPublicationTrigger (cityEmergencyDepartment jointlyDetermined : Bool) :
    catalogPublicationApplies cityEmergencyDepartment jointlyDetermined = true ↔ (cityEmergencyDepartment = true) ∧ (jointlyDetermined = true) := by
  cases cityEmergencyDepartment <;> cases jointlyDetermined <;> decide
example : catalogPublicationApplies true true = true := by decide
example : catalogPublicationApplies true false = false := by decide

/- 原文
第十二条　本市城关区、七里河区、西固区、安宁区每年农历腊月二十三至正月十五经过批准可以设置烟花爆竹临时零售点，其他时间禁止销售烟花爆竹。
榆中县和平镇、皋兰县忠和镇、九和镇，永登县树屏镇区域内靠近城区和在主要交通沿线的村不得设置烟花爆竹长期零售点，设置临时零售点执行前款规定，具体范围由市人民政府确定并公布。
-/

/- 第二款范围公布。市政府应公布其确定的有关具体村庄范围。 -/
def scopeAnnouncementApplies (municipalGovernment relevantVillageScopeDetermined : Bool) : Bool :=
  municipalGovernment && relevantVillageScopeDetermined
theorem scopeAnnouncementTrigger (municipalGovernment relevantVillageScopeDetermined : Bool) :
    scopeAnnouncementApplies municipalGovernment relevantVillageScopeDetermined = true ↔ (municipalGovernment = true) ∧ (relevantVillageScopeDetermined = true) := by
  cases municipalGovernment <;> cases relevantVillageScopeDetermined <;> decide
example : scopeAnnouncementApplies true true = true := by decide
example : scopeAnnouncementApplies true false = false := by decide

/- 原文
第十三条　任何单位和个人未经许可，不得从事烟花爆竹批发和零售活动。
烟花爆竹经营者应当遵守安全管理规定，在销售场所明显位置悬挂经营许可证，并按照规定的范围、时间和地点销售烟花爆竹。采购、销售的烟花爆竹应当符合国家的安全质量标准和本市规定的品种、规格。
不得向未成年人或者精神异常、行为异常人员销售烟花爆竹。
-/

/- 许可证展示。经营者应在销售场所明显位置悬挂经营许可证。 -/
def licenseDisplayApplies (licensedOperator salesPremises : Bool) : Bool :=
  licensedOperator && salesPremises
theorem licenseDisplayTrigger (licensedOperator salesPremises : Bool) :
    licenseDisplayApplies licensedOperator salesPremises = true ↔ (licensedOperator = true) ∧ (salesPremises = true) := by
  cases licensedOperator <;> cases salesPremises <;> decide
example : licenseDisplayApplies true true = true := by decide
example : licenseDisplayApplies true false = false := by decide

/- 原文
第十五条　烟花爆竹零售点的设置应当符合国家和本市有关规定，实行专店或者专柜销售，由专人负责安全管理。
烟花爆竹零售场所应当配备必要的安全防护措施，其中长期零售场所应当安装视频监控，并定期保存监控数据。
禁止将烟花爆竹零售点与居住场所设置在同一建筑物内。
-/

/- 末款零售场所限制。禁止烟花爆竹零售点与居住场所位于同一建筑。 -/
def residentialCoLocationBanApplies (retailOutlet residence sameBuilding : Bool) : Bool :=
  retailOutlet && residence && sameBuilding
theorem residentialCoLocationBanTrigger (retailOutlet residence sameBuilding : Bool) :
    residentialCoLocationBanApplies retailOutlet residence sameBuilding = true ↔ (retailOutlet = true) ∧ (residence = true) ∧ (sameBuilding = true) := by
  cases retailOutlet <;> cases residence <;> cases sameBuilding <;> decide
example : residentialCoLocationBanApplies true true true = true := by decide
example : residentialCoLocationBanApplies true true false = false := by decide

/- 原文
第十六条　烟花爆竹的批发企业、零售经营者和燃放作业单位应当如实记录烟花爆竹经营、燃放情况，鼓励采取信息化手段记录烟花爆竹流向信息。
本市可以根据公共安全需要，对个人多次购买或者大批量购买烟花爆竹的实行实名制登记等安全管控措施。
-/

/- 第一款如实记录。批发企业、零售经营者和燃放作业单位应如实记录其经营或作业情况。 -/
def recordDutyApplies (wholesaler retailer authorizedOrganizer : Bool) : Bool :=
  wholesaler || retailer || authorizedOrganizer
theorem recordDutyTrigger (wholesaler retailer authorizedOrganizer : Bool) :
    recordDutyApplies wholesaler retailer authorizedOrganizer = true ↔ (wholesaler = true) ∨ (retailer = true) ∨ (authorizedOrganizer = true) := by
  cases wholesaler <;> cases retailer <;> cases authorizedOrganizer <;> decide
example : recordDutyApplies false true false = true := by decide
example : recordDutyApplies false false false = false := by decide

/- 原文
第十七条　禁止携带烟花爆竹搭乘车、船、飞机等公共交通工具。
禁止托运、邮寄、快递烟花爆竹或者在托运、邮寄的行李、包裹和邮件中夹带烟花爆竹。
-/

/- 首款公共交通。禁止携带烟花爆竹乘坐公共交通工具。 -/
def publicCarriageBanApplies (fireworks publicTransport : Bool) : Bool :=
  fireworks && publicTransport
theorem publicCarriageBanTrigger (fireworks publicTransport : Bool) :
    publicCarriageBanApplies fireworks publicTransport = true ↔ (fireworks = true) ∧ (publicTransport = true) := by
  cases fireworks <;> cases publicTransport <;> decide
example : publicCarriageBanApplies true true = true := by decide
example : publicCarriageBanApplies true false = false := by decide

/- 原文
第十八条　除准许经营烟花爆竹的批发企业、零售经营者和燃放作业单位外，禁止其他单位和个人以经营为目的储存烟花爆竹；禁止烟花爆竹零售经营者在经营场所以外储存烟花爆竹。
-/

/- 经营目的储存禁令。获得条例所列准许的主体以外，不得以经营为目的储存烟花爆竹。 -/
def commercialStorageBanApplies (commercialPurpose fireworksStorage authorizedEntity : Bool) : Bool :=
  commercialPurpose && fireworksStorage && !authorizedEntity
theorem commercialStorageBanTrigger (commercialPurpose fireworksStorage authorizedEntity : Bool) :
    commercialStorageBanApplies commercialPurpose fireworksStorage authorizedEntity = true ↔ (commercialPurpose = true) ∧ (fireworksStorage = true) ∧ (authorizedEntity = false) := by
  cases commercialPurpose <;> cases fireworksStorage <;> cases authorizedEntity <;> decide
example : commercialStorageBanApplies true true false = true := by decide
example : commercialStorageBanApplies true true true = false := by decide

/- 原文
第二十条　在本市限制燃放烟花爆竹区域内，农历腊月二十三、除夕、正月初一、初二、初三、初四、初五、十五共计八天，每天从上午七时至晚上二十四时的时间段内可以燃放烟花爆竹，除夕当天可以延长到正月初一的凌晨二时，其余时间禁止燃放烟花爆竹。
-/

/- 法定时段外禁令。限制燃放区域内，法定允许时段外禁止燃放。 -/
def periodRestrictionApplies (restrictionArea statutoryPeriod : Bool) : Bool :=
  restrictionArea && !statutoryPeriod
theorem periodRestrictionTrigger (restrictionArea statutoryPeriod : Bool) :
    periodRestrictionApplies restrictionArea statutoryPeriod = true ↔ (restrictionArea = true) ∧ (statutoryPeriod = false) := by
  cases restrictionArea <;> cases statutoryPeriod <;> decide
example : periodRestrictionApplies true false = true := by decide
example : periodRestrictionApplies true true = false := by decide

/- 原文
第二十一条　需要对限制燃放烟花爆竹的区域和时间临时调整的，城关区、七里河区、西固区、安宁区由市人民政府决定并向社会公告，红古区、榆中县、永登县、皋兰县由县（区）人民政府决定并向社会公告，兰州新区、兰州高新技术开发区由各自的管委会决定并向社会公告。
-/

/- 市政府决定与公告。城关区、七里河区、西固区、安宁区临时调整的，由市人民政府决定并向社会公告。 -/
def municipalNoticeApplies (temporaryAdjustment groupedUrbanDistrict : Bool) : Bool :=
  temporaryAdjustment && groupedUrbanDistrict
theorem municipalNoticeTrigger (temporaryAdjustment groupedUrbanDistrict : Bool) :
    municipalNoticeApplies temporaryAdjustment groupedUrbanDistrict = true ↔ (temporaryAdjustment = true) ∧ (groupedUrbanDistrict = true) := by
  cases temporaryAdjustment <;> cases groupedUrbanDistrict <;> decide
example : municipalNoticeApplies true true = true := by decide
example : municipalNoticeApplies true false = false := by decide

/- 原文
第二十二条　禁止在下列场所燃放烟花爆竹：
（一）国家机关、风景名胜区、文物保护场所；
（二）车站、码头、飞机场等交通枢纽，轨道交通设施以及铁路线路安全保护区内；
（三）加油（气）站、液化气供应站（点）、油库、仓库、输油（气）管道等禁火区或者其他生产、经营、储存易燃、易爆危险物品的场所安全保护区内；
（四）输变电设施安全保护区内；
（五）图书馆、档案馆、医疗机构、幼儿园、中小学校、养老机构、疗养院；
（六）商场、集贸市场、公共文化设施等人员密集场所;
（七）公园、林地、绿地、苗圃等重点防火区范围内；
（八）南北两山绿化区范围内；
（九）立交桥、过街天桥、隧道、地下人行通道；
（十）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他场所。
前款规定单位、场所的所有权人或者管理人，应当配合乡镇人民政府和街道办事处负责做好禁止燃放烟花爆竹的工作，并设置禁止燃放烟花爆竹的警示标识。
-/

/- 第二款警示标识。规定禁放场所的所有权人或管理人应设置禁放警示标识。 -/
def siteSignDutyApplies (prohibitedSite ownerOrManager : Bool) : Bool :=
  prohibitedSite && ownerOrManager
theorem siteSignDutyTrigger (prohibitedSite ownerOrManager : Bool) :
    siteSignDutyApplies prohibitedSite ownerOrManager = true ↔ (prohibitedSite = true) ∧ (ownerOrManager = true) := by
  cases prohibitedSite <;> cases ownerOrManager <;> decide
example : siteSignDutyApplies true true = true := by decide
example : siteSignDutyApplies true false = false := by decide

/- 原文
第二十三条　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当按照危险等级，实行分级管理，依法向市或者区、县公安部门提出申请，取得《焰火燃放许可证》，应当制定安全管理应急预案，并由符合行业标准规定条件的燃放作业单位燃放。
-/

/- 主办单位行政许可。焰火晚会或大型焰火燃放活动的主办单位应依法提出申请取得许可证。 -/
def permitRequirementApplies (eventOrganizer largeFireworksEvent : Bool) : Bool :=
  eventOrganizer && largeFireworksEvent
theorem permitRequirementTrigger (eventOrganizer largeFireworksEvent : Bool) :
    permitRequirementApplies eventOrganizer largeFireworksEvent = true ↔ (eventOrganizer = true) ∧ (largeFireworksEvent = true) := by
  cases eventOrganizer <;> cases largeFireworksEvent <;> decide
example : permitRequirementApplies true true = true := by decide
example : permitRequirementApplies true false = false := by decide

/- 原文
第二十五条　重污染天气期间，本市一律禁止燃放烟花爆竹。
-/

/- 重污染天气禁令。本市重污染天气期间一律禁止燃放烟花爆竹。 -/
def pollutionPeriodBanApplies (withinCity heavyPollutionWeather : Bool) : Bool :=
  withinCity && heavyPollutionWeather
theorem pollutionPeriodBanTrigger (withinCity heavyPollutionWeather : Bool) :
    pollutionPeriodBanApplies withinCity heavyPollutionWeather = true ↔ (withinCity = true) ∧ (heavyPollutionWeather = true) := by
  cases withinCity <;> cases heavyPollutionWeather <;> decide
example : pollutionPeriodBanApplies true true = true := by decide
example : pollutionPeriodBanApplies true false = false := by decide

/- 原文
第二十七条　在本市允许燃放烟花爆竹的时间段，物业服务企业可以在本服务区域内按规定设置燃放烟花爆竹的集中燃放点，并做好燃放安全提醒和相关防范工作。
物业服务组织对于管理区域或者责任范围内违法燃放烟花爆竹的行为，应当当场予以劝阻，劝阻无效的，应当及时向公安部门报告。
-/

/- 第二款报告。物业服务组织对管理范围内违法活动劝阻无效的，应及时向公安部门报告。 -/
def propertyReportApplies (propertyService inManagedArea illegalActivity persuasionFailed : Bool) : Bool :=
  propertyService && inManagedArea && illegalActivity && persuasionFailed
theorem propertyReportTrigger (propertyService inManagedArea illegalActivity persuasionFailed : Bool) :
    propertyReportApplies propertyService inManagedArea illegalActivity persuasionFailed = true ↔ (propertyService = true) ∧ (inManagedArea = true) ∧ (illegalActivity = true) ∧ (persuasionFailed = true) := by
  cases propertyService <;> cases inManagedArea <;> cases illegalActivity <;> cases persuasionFailed <;> decide
example : propertyReportApplies true true true true = true := by decide
example : propertyReportApplies true true true false = false := by decide

/- 原文
第二十八条　在本市限制燃放烟花爆竹的区域内，举办开工、开业、汽车销售、奠基、婚庆、殡葬等事务的，不得燃放烟花爆竹。
承办宴席服务的饭店、酒店、宾馆等经营者，应当提前向宴席举办方告知禁放烟花爆竹的规定。
饭店、酒店、宾馆经营者对在其市容卫生责任区域内违法燃放烟花爆竹的行为应当予以劝阻，劝阻无效的，应当及时向公安部门报告。
-/

/- 第二款宴席告知。承办宴席的经营者应提前向举办方告知禁放规定。 -/
def banNoticeApplies (banquetBusiness banquetOrganizer : Bool) : Bool :=
  banquetBusiness && banquetOrganizer
theorem banNoticeTrigger (banquetBusiness banquetOrganizer : Bool) :
    banNoticeApplies banquetBusiness banquetOrganizer = true ↔ (banquetBusiness = true) ∧ (banquetOrganizer = true) := by
  cases banquetBusiness <;> cases banquetOrganizer <;> decide
example : banNoticeApplies true true = true := by decide
example : banNoticeApplies true false = false := by decide

/- 原文
第二十九条　对没收的非法烟花爆竹以及经营单位弃置的废旧烟花爆竹，由公安部门就地封存并组织销毁、处置。
-/

/- 处置主管机关。没收的非法烟花爆竹及经营单位弃置的废旧烟花爆竹，由公安部门负责处置。 -/
def policeJurisdictionApplies (confiscatedIllegal abandonedByOperator : Bool) : Bool :=
  confiscatedIllegal || abandonedByOperator
theorem policeJurisdictionTrigger (confiscatedIllegal abandonedByOperator : Bool) :
    policeJurisdictionApplies confiscatedIllegal abandonedByOperator = true ↔ (confiscatedIllegal = true) ∨ (abandonedByOperator = true) := by
  cases confiscatedIllegal <;> cases abandonedByOperator <;> decide
example : policeJurisdictionApplies false true = true := by decide
example : policeJurisdictionApplies false false = false := by decide

/- 原文
第三十六条　行政管理部门、乡镇人民政府和街道办事处的工作人员违反本条例，有下列情形之一的，由其所在单位或者上级主管部门或者监察机关责令改正;依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：
（一）不履行烟花爆竹安全管理职责的；
（二）对不符合法定条件的烟花爆竹生产、经营、运输、燃放申请予以许可的;
（三）对违反燃放烟花爆竹管理的行为不依法查处的;
（四）对举报人的举报不受理、不及时调查处理的;
（五）有徇私枉法、以权谋私、索贿受贿等行为的；
（六）有其他违法行政行为的。
-/

/- 第四项责令改正。相关机关工作人员不受理举报或未及时调查处理的，由有权机关责令改正。 -/
def reportNeglectCorrectionApplies (coveredOfficial reportMade refusedAcceptance delayedInvestigation : Bool) : Bool :=
  coveredOfficial && reportMade && (refusedAcceptance || delayedInvestigation)
theorem reportNeglectCorrectionTrigger (coveredOfficial reportMade refusedAcceptance delayedInvestigation : Bool) :
    reportNeglectCorrectionApplies coveredOfficial reportMade refusedAcceptance delayedInvestigation = true ↔ (coveredOfficial = true) ∧ (reportMade = true) ∧ ((refusedAcceptance = true) ∨ (delayedInvestigation = true)) := by
  cases coveredOfficial <;> cases reportMade <;> cases refusedAcceptance <;> cases delayedInvestigation <;> decide
example : reportNeglectCorrectionApplies true true false true = true := by decide
example : reportNeglectCorrectionApplies true true false false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市烟花爆竹安全管理条例»
