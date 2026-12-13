import Std

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2021-10-28，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
-/

namespace LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国反恐怖主义法》办法»

/- 原文
第一条　为了贯彻落实总体国家安全观，防范和惩治恐怖活动，加强反恐怖主义工作，维护国家安全、公共安全和人民生命财产安全，根据《中华人民共和国反恐怖主义法》（以下简称反恐怖主义法）和其他有关法律、行政法规，结合本市实际，制定本办法。
-/

/- 条文所列条件。依据反恐怖主义法和其他有关法律行政法规并结合本市实际制定 -/
def measureBasis (counterterrorismLaw relatedLegislation localConditions : Bool) : Bool :=
  counterterrorismLaw && relatedLegislation && localConditions

theorem measureBasisCriterion (counterterrorismLaw relatedLegislation localConditions : Bool) :
    measureBasis counterterrorismLaw relatedLegislation localConditions = true ↔ counterterrorismLaw = true ∧ relatedLegislation = true ∧ localConditions = true := by
  cases counterterrorismLaw <;> cases relatedLegislation <;> cases localConditions <;> decide

example : measureBasis true true true = true := by decide
example : measureBasis true false true = false := by decide

/- 原文
第三条　本市反恐怖主义工作应当坚持统一领导、分工负责，防范为主、惩防结合，先发制敌、保持主动，整体防控、专群结合的原则。
-/

/- 条文所列条件。第一项原则要求统一领导和分工负责 -/
def responsibilityPrinciple (unifiedLeadership assignedResponsibilities : Bool) : Bool :=
  unifiedLeadership && assignedResponsibilities

theorem responsibilityPrincipleCriterion (unifiedLeadership assignedResponsibilities : Bool) :
    responsibilityPrinciple unifiedLeadership assignedResponsibilities = true ↔ unifiedLeadership = true ∧ assignedResponsibilities = true := by
  cases unifiedLeadership <;> cases assignedResponsibilities <;> decide

example : responsibilityPrinciple true true = true := by decide
example : responsibilityPrinciple true false = false := by decide

/- 原文
第四条　反恐怖主义工作应当依法进行，尊重和保障人权，维护公民和组织的合法权益。
在反恐怖主义工作中，应当尊重公民的宗教信仰自由和民族风俗习惯，禁止任何基于地域、民族、宗教等理由的歧视性做法。
-/

/- 条文所列条件。禁止基于地域、民族或宗教的歧视性做法 -/
def nondiscrimination (discriminatesByRegion discriminatesByEthnicity discriminatesByReligion : Bool) : Bool :=
  discriminatesByRegion || discriminatesByEthnicity || discriminatesByReligion

theorem nondiscriminationCriterion (discriminatesByRegion discriminatesByEthnicity discriminatesByReligion : Bool) :
    nondiscrimination discriminatesByRegion discriminatesByEthnicity discriminatesByReligion = true ↔ discriminatesByRegion = true ∨ discriminatesByEthnicity = true ∨ discriminatesByReligion = true := by
  cases discriminatesByRegion <;> cases discriminatesByEthnicity <;> cases discriminatesByReligion <;> decide

example : nondiscrimination false true false = true := by decide
example : nondiscrimination false false false = false := by decide

/- 原文
第五条　市反恐怖主义工作领导机构按照国家反恐怖主义工作部署，统一领导和指挥本市反恐怖主义工作。
各区反恐怖主义工作领导机构在市反恐怖主义工作领导机构的领导和指挥下，负责本地区反恐怖主义工作。
乡镇人民政府、街道办事处根据需要设立反恐怖主义工作领导机构，在上级反恐怖主义工作领导机构的领导和指挥下，落实辖区内反恐怖主义工作要求。
-/

/- 条文所列条件。乡镇政府和街道办事处根据需要设立相应工作领导机构 -/
def localBodyEstablishment (townshipGovernment subdistrictOffice needed : Bool) : Bool :=
  (townshipGovernment || subdistrictOffice) && needed

theorem localBodyEstablishmentCriterion (townshipGovernment subdistrictOffice needed : Bool) :
    localBodyEstablishment townshipGovernment subdistrictOffice needed = true ↔ (townshipGovernment = true ∨ subdistrictOffice = true) ∧ needed = true := by
  cases townshipGovernment <;> cases subdistrictOffice <;> cases needed <;> decide

example : localBodyEstablishment false true true = true := by decide
example : localBodyEstablishment true false false = false := by decide

/- 原文
第六条　居民委员会、村民委员会通过开展群防群治、宣传教育等方式，依法协助人民政府及有关部门做好反恐怖主义工作。
鼓励企业事业单位、社会组织和个人开展反恐怖主义宣传教育、志愿服务等活动。
-/

/- 条文所列条件。鼓励企业事业单位、社会组织和个人参与宣传教育或志愿服务 -/
def publicParticipation (enterpriseOrInstitution socialOrganization individual publicEducation volunteerService : Bool) : Bool :=
  (enterpriseOrInstitution || socialOrganization || individual) && (publicEducation || volunteerService)

theorem publicParticipationCriterion (enterpriseOrInstitution socialOrganization individual publicEducation volunteerService : Bool) :
    publicParticipation enterpriseOrInstitution socialOrganization individual publicEducation volunteerService = true ↔ (enterpriseOrInstitution = true ∨ socialOrganization = true ∨ individual = true) ∧ (publicEducation = true ∨ volunteerService = true) := by
  cases enterpriseOrInstitution <;> cases socialOrganization <;> cases individual <;> cases publicEducation <;> cases volunteerService <;> decide

example : publicParticipation false true false true false = true := by decide
example : publicParticipation false false false false true = false := by decide

/- 原文
第七条　本市与相关省、自治区、直辖市开展信息沟通和工作协作，建立反恐怖主义工作跨行政区域合作机制。
本市推动建立长江三角洲区域反恐怖主义情报信息互通、数据资源共享、应对处置联动、执法标准统一的工作机制，增强区域反恐怖主义工作实效。
-/

/- 条文所列条件。与相关省、自治区、直辖市建立跨行政区域合作机制 -/
def interregionalCooperation (relevantProvince autonomousRegion municipality : Bool) : Bool :=
  relevantProvince || autonomousRegion || municipality

theorem interregionalCooperationCriterion (relevantProvince autonomousRegion municipality : Bool) :
    interregionalCooperation relevantProvince autonomousRegion municipality = true ↔ relevantProvince = true ∨ autonomousRegion = true ∨ municipality = true := by
  cases relevantProvince <;> cases autonomousRegion <;> cases municipality <;> decide

example : interregionalCooperation false false true = true := by decide
example : interregionalCooperation false false false = false := by decide

/- 原文
第八条　本市在国家有关部门的指导下，参与反恐怖主义国际合作，学习借鉴国际反恐怖主义经验，促进人员技术交流，提升超大城市防范和应对恐怖主义威胁的能力。
-/

/- 条文所列条件。市参与国际合作并接受国家有关部门指导 -/
def internationalCooperation (participates nationalGuidance : Bool) : Bool :=
  participates && nationalGuidance

theorem internationalCooperationCriterion (participates nationalGuidance : Bool) :
    internationalCooperation participates nationalGuidance = true ↔ participates = true ∧ nationalGuidance = true := by
  cases participates <;> cases nationalGuidance <;> decide

example : internationalCooperation true true = true := by decide
example : internationalCooperation true false = false := by decide

/- 原文
第九条　市、区反恐怖主义工作领导机构承担下列工作职责：
（一）制定本级反恐怖主义工作规划、计划和预案；
（二）研究、协调反恐怖主义工作重大问题；
（三）监督、检查工作职责落实情况，健全考核机制；
（四）统筹、指导反恐怖主义情报信息工作，健全本级反恐怖主义情报信息机制；
（五）指导反恐怖主义安全防范，领导、指挥恐怖事件的应对处置工作；
（六）组织反恐怖主义宣传教育；
（七）法律、法规规定的其他职责。
市、区反恐怖主义工作领导机构办公室承担本级反恐怖主义工作领导机构的日常工作。
-/

/- 条文所列条件。市区工作领导机构办公室承担本级机构日常工作 -/
def officeDailyWork (municipalOffice districtOffice sameLevelDailyWork : Bool) : Bool :=
  (municipalOffice || districtOffice) && sameLevelDailyWork

theorem officeDailyWorkCriterion (municipalOffice districtOffice sameLevelDailyWork : Bool) :
    officeDailyWork municipalOffice districtOffice sameLevelDailyWork = true ↔ (municipalOffice = true ∨ districtOffice = true) ∧ sameLevelDailyWork = true := by
  cases municipalOffice <;> cases districtOffice <;> cases sameLevelDailyWork <;> decide

example : officeDailyWork false true true = true := by decide
example : officeDailyWork false true false = false := by decide

/- 原文
第十条　公安机关应当履行下列反恐怖主义工作职责：
（一）预防、制止以及调查恐怖主义违法犯罪活动；
（二）会同有关部门指导和监督反恐怖主义安全防范工作；
（三）搜集、分析、研判反恐怖主义情报信息，通报、预警恐怖事件风险；
（四）开展日常巡逻防控，加强对重点目标的巡逻、检查；
（五）负责枪支弹药、管制器具、民用爆炸物品、烟花爆竹、易制爆危险化学品、剧毒化学品、核与放射物品等危险物品的公共安全管理；
（六）开展恐怖事件的应对处置工作。
-/

/- 条文所列条件。公安机关会同有关部门履行指导和监督职责 -/
def jointOversight (withRelevantDepartments guides supervises : Bool) : Bool :=
  withRelevantDepartments && guides && supervises

theorem jointOversightCriterion (withRelevantDepartments guides supervises : Bool) :
    jointOversight withRelevantDepartments guides supervises = true ↔ withRelevantDepartments = true ∧ guides = true ∧ supervises = true := by
  cases withRelevantDepartments <;> cases guides <;> cases supervises <;> decide

example : jointOversight true true true = true := by decide
example : jointOversight true true false = false := by decide

/- 原文
第十二条　交通部门负责指导和监督货物运输、旅客运输、公共交通、机动车租赁行业反恐怖主义安全防范等工作。
邮政、商务、经济信息化部门分别负责指导和监督邮政快递、二手车交易、成品油销售行业反恐怖主义安全防范等工作。
网信、通信管理等部门按照各自职责，指导和监督电信业务经营者、互联网服务提供者落实网络安全与信息内容监督制度、安全技术防范措施等工作。
教育部门负责指导和监督各级各类学校反恐怖主义安全防范和反恐怖主义知识教育等工作。
人力资源社会保障、新闻出版、文化旅游、应急、市场监管、卫生健康、农业、规划资源、住房城乡建设管理、民族宗教等部门应当按照各自职责，做好反恐怖主义相关工作。
-/

/- 条文所列条件。教育部门负责指导和监督各级各类学校的相关知识教育 -/
def educationAuthorityDuties (educationAuthority schoolKnowledgeEducation : Bool) : Bool :=
  educationAuthority && schoolKnowledgeEducation

theorem educationAuthorityDutiesCriterion (educationAuthority schoolKnowledgeEducation : Bool) :
    educationAuthorityDuties educationAuthority schoolKnowledgeEducation = true ↔ educationAuthority = true ∧ schoolKnowledgeEducation = true := by
  cases educationAuthority <;> cases schoolKnowledgeEducation <;> decide

example : educationAuthorityDuties true true = true := by decide
example : educationAuthorityDuties true false = false := by decide

/- 原文
第十四条　任何单位和个人都有协助、配合有关部门开展反恐怖主义工作的义务，发现恐怖活动嫌疑或者恐怖活动嫌疑人员的，应当及时向公安机关或者有关部门报告，并配合调查核实。
相关行业组织应当加强行业自律，引导、督促会员单位建立和完善反恐怖主义安全防范制度，做好日常安全防范工作。
-/

/- 条文所列条件。行业组织加强自律并引导督促会员单位完善相关制度 -/
def industrySelfRegulation (selfRegulation guidesMembers supervisesMembers : Bool) : Bool :=
  selfRegulation && guidesMembers && supervisesMembers

theorem industrySelfRegulationCriterion (selfRegulation guidesMembers supervisesMembers : Bool) :
    industrySelfRegulation selfRegulation guidesMembers supervisesMembers = true ↔ selfRegulation = true ∧ guidesMembers = true ∧ supervisesMembers = true := by
  cases selfRegulation <;> cases guidesMembers <;> cases supervisesMembers <;> decide

example : industrySelfRegulation true true true = true := by decide
example : industrySelfRegulation true true false = false := by decide

/- 原文
第十五条　市、区人民政府及有关部门应当加强爱国主义、国家安全教育，通过多种形式普及反恐怖主义相关法律、法规和知识，引导公众自觉抵制恐怖主义、极端主义思想和活动，提高反恐怖主义意识。
教育、人力资源社会保障部门和学校、有关职业培训机构应当将恐怖活动预防、应急知识纳入教育、教学、培训的内容。
新闻、广播、电视、文化、宗教、互联网等有关单位应当有针对性地面向社会进行反恐怖主义宣传教育，依照有关规定刊登或者播放反恐怖主义公益广告。
-/

/- 条文所列条件。相关教育教学培训纳入预防与应急知识 -/
def curriculumRequirements (preventionKnowledge emergencyKnowledge : Bool) : Bool :=
  preventionKnowledge && emergencyKnowledge

theorem curriculumRequirementsCriterion (preventionKnowledge emergencyKnowledge : Bool) :
    curriculumRequirements preventionKnowledge emergencyKnowledge = true ↔ preventionKnowledge = true ∧ emergencyKnowledge = true := by
  cases preventionKnowledge <;> cases emergencyKnowledge <;> decide

example : curriculumRequirements true true = true := by decide
example : curriculumRequirements true false = false := by decide

/- 原文
第十七条　铁路、公路、水上、航空的货运运营单位应当实行安全查验制度，对客户身份进行查验，依照规定对运输物品进行安全检查或者开封验视，并实行运输客户身份、物品信息登记制度。
邮政、快递企业应当依照规定，落实收寄验视、实名收寄等安全防范制度，并对寄递客户身份、物品信息等进行登记。
对禁止运输、寄递，存在重大安全隐患，或者客户拒绝安全查验的物品，不得运输、寄递。
-/

/- 条文所列条件。货运运营单位登记运输客户身份和物品信息 -/
def freightRegistration (customerIdentityRecorded goodsInformationRecorded : Bool) : Bool :=
  customerIdentityRecorded && goodsInformationRecorded

theorem freightRegistrationCriterion (customerIdentityRecorded goodsInformationRecorded : Bool) :
    freightRegistration customerIdentityRecorded goodsInformationRecorded = true ↔ customerIdentityRecorded = true ∧ goodsInformationRecorded = true := by
  cases customerIdentityRecorded <;> cases goodsInformationRecorded <;> decide

example : freightRegistration true true = true := by decide
example : freightRegistration true false = false := by decide

/- 原文
第十八条　道路长途客运、省际水路客运业务经营者应当依照规定，对客户进行实名售票、实名查验和物品安检；对客户身份不明或者拒绝实名查验，以及违反规定携带、托运违禁或者管制物品的，不得提供服务。
-/

/- 条文所列条件。道路长途客运和省际水路客运经营者属于本条适用主体 -/
def passengerServiceScope (longDistanceRoadOperator interprovincialWaterOperator : Bool) : Bool :=
  longDistanceRoadOperator || interprovincialWaterOperator

theorem passengerServiceScopeCriterion (longDistanceRoadOperator interprovincialWaterOperator : Bool) :
    passengerServiceScope longDistanceRoadOperator interprovincialWaterOperator = true ↔ longDistanceRoadOperator = true ∨ interprovincialWaterOperator = true := by
  cases longDistanceRoadOperator <;> cases interprovincialWaterOperator <;> decide

example : passengerServiceScope false true = true := by decide
example : passengerServiceScope false false = false := by decide

/- 原文
第二十三条　对管制器具、危险化学品、民用爆炸物品，市人民政府可以决定在特定区域、特定时间，对其生产、进出口、运输、销售、使用、报废实施管制，可以禁止使用现金、实物进行交易或者对交易活动作出其他限制。
-/

/- 条文所列条件。市人民政府作出本条所述管制决定可限定特定区域与特定时间 -/
def decisionExtent (municipalGovernment specifiedArea specifiedTime : Bool) : Bool :=
  municipalGovernment && specifiedArea && specifiedTime

theorem decisionExtentCriterion (municipalGovernment specifiedArea specifiedTime : Bool) :
    decisionExtent municipalGovernment specifiedArea specifiedTime = true ↔ municipalGovernment = true ∧ specifiedArea = true ∧ specifiedTime = true := by
  cases municipalGovernment <;> cases specifiedArea <;> cases specifiedTime <;> decide

example : decisionExtent true true true = true := by decide
example : decisionExtent true true false = false := by decide

/- 原文
第二十六条　电信业务经营者、互联网服务提供者应当依法履行下列反恐怖主义安全防范义务：
（一）落实网络安全保护责任，采取防范计算机病毒和网络攻击、网络侵入等危害网络安全行为的技术措施；
（二）对用户进行真实身份验证，保存网络日志；
（三）对用户发布信息进行管理和巡查，发现含有恐怖主义、极端主义内容的信息，应当立即停止传输、保存相关记录、删除相关信息，并向公安机关或者有关部门报告。
提供物流、住宿、机动车租赁、二手车交易等信息服务的互联网服务提供者，应当为公安机关、国家安全机关依法进行防范、调查恐怖活动，提供技术接口和解密等技术支持与协助。
-/

/- 条文所列条件。第二项要求电信业务经营者及互联网服务提供者核验用户真实身份并保存网络日志 -/
def providerIdentityRecords (identityVerified logsRetained : Bool) : Bool :=
  identityVerified && logsRetained

theorem providerIdentityRecordsCriterion (identityVerified logsRetained : Bool) :
    providerIdentityRecords identityVerified logsRetained = true ↔ identityVerified = true ∧ logsRetained = true := by
  cases identityVerified <;> cases logsRetained <;> decide

example : providerIdentityRecords true true = true := by decide
example : providerIdentityRecords true false = false := by decide

/- 原文
第三十一条　涉及重点目标新建、改建、扩建的建设项目，应当根据国土空间规划、相关标准和实际需要，同步设计、同步建设、同步运行符合规定的防范恐怖袭击技防、物防设备、设施。
规划资源部门在审核建设工程设计方案时，应当就重点目标配套的防范恐怖袭击技防、物防设备、设施建设要求，征询公安机关等相关部门的意见。
施工图审查机构在审核建设工程施工图设计文件时，应当依照有关法律、法规和防范恐怖袭击技防、物防设备、设施工程建设标准，对重点目标配套的防范恐怖袭击技防、物防设备、设施的设计内容进行审查；不符合有关强制性要求的，不予审查通过。
-/

/- 条文所列条件。规划资源部门在审核所涉建设工程设计方案时征询相关部门意见 -/
def planningConsultation (reviewsRelevantDesign consultsRelevantDepartments : Bool) : Bool :=
  reviewsRelevantDesign && consultsRelevantDepartments

theorem planningConsultationCriterion (reviewsRelevantDesign consultsRelevantDepartments : Bool) :
    planningConsultation reviewsRelevantDesign consultsRelevantDepartments = true ↔ reviewsRelevantDesign = true ∧ consultsRelevantDepartments = true := by
  cases reviewsRelevantDesign <;> cases consultsRelevantDepartments <;> decide

example : planningConsultation true true = true := by decide
example : planningConsultation true false = false := by decide

/- 原文
第三十二条　对重点目标以外涉及公共安全的其他单位、场所、活动、设施，其主管部门和管理单位应当依照法律、法规规定，建立健全安全管理制度，采取必要的反恐怖主义安全防范措施，落实安全防范责任。
-/

/- 条文所列条件。重点目标以外且涉及公共安全的对象属于本条适用范围 -/
def managementScope (affectsPublicSafety keyTarget : Bool) : Bool :=
  affectsPublicSafety && !keyTarget

theorem managementScopeCriterion (affectsPublicSafety keyTarget : Bool) :
    managementScope affectsPublicSafety keyTarget = true ↔ affectsPublicSafety = true ∧ keyTarget = false := by
  cases affectsPublicSafety <;> cases keyTarget <;> decide

example : managementScope true false = true := by decide
example : managementScope true true = false := by decide

/- 原文
第三十五条　市反恐怖主义情报信息中心根据需要，可以依托市大数据资源平台获取有关公共数据，用于反恐怖主义工作。
市大数据中心应当推动有关公共数据的归集、整合，并加强与市反恐怖主义情报信息中心的数据对接。
-/

/- 条文所列条件。市大数据中心推动相关公共数据归集整合并加强数据对接 -/
def dataCenterCoordination (collects integrates coordinates : Bool) : Bool :=
  collects && integrates && coordinates

theorem dataCenterCoordinationCriterion (collects integrates coordinates : Bool) :
    dataCenterCoordination collects integrates coordinates = true ↔ collects = true ∧ integrates = true ∧ coordinates = true := by
  cases collects <;> cases integrates <;> cases coordinates <;> decide

example : dataCenterCoordination true true true = true := by decide
example : dataCenterCoordination true false true = false := by decide

/- 原文
第三十六条　公安机关、国家安全机关和有关部门应当加强反恐怖主义情报信息专业队伍建设，建立情报信息人员选用、培训、考核等制度。
公安机关、国家安全机关和有关部门可以依托基层组织和有关单位建立反恐怖主义信息报告员队伍。
-/

/- 条文所列条件。有关机关部门建立专业人员选用、培训及考核制度 -/
def personnelSystems (selectionSystem trainingSystem assessmentSystem : Bool) : Bool :=
  selectionSystem && trainingSystem && assessmentSystem

theorem personnelSystemsCriterion (selectionSystem trainingSystem assessmentSystem : Bool) :
    personnelSystems selectionSystem trainingSystem assessmentSystem = true ↔ selectionSystem = true ∧ trainingSystem = true ∧ assessmentSystem = true := by
  cases selectionSystem <;> cases trainingSystem <;> cases assessmentSystem <;> decide

example : personnelSystems true true true = true := by decide
example : personnelSystems true false true = false := by decide

/- 原文
第三十七条　反恐怖主义工作领导机构、有关部门和单位应当采取必要措施，保护反恐怖主义工作相关信息数据的安全。
反恐怖主义工作领导机构、有关部门和单位、个人应当对履行反恐怖主义工作职责、义务过程中知悉的国家秘密、商业秘密和个人隐私予以保密。
-/

/- 条文所列条件。履行职责义务过程中知悉的商业秘密或个人隐私须保密 -/
def informationConfidentiality (learnedOnDuty businessSecret privateMatter : Bool) : Bool :=
  learnedOnDuty && (businessSecret || privateMatter)

theorem informationConfidentialityCriterion (learnedOnDuty businessSecret privateMatter : Bool) :
    informationConfidentiality learnedOnDuty businessSecret privateMatter = true ↔ learnedOnDuty = true ∧ (businessSecret = true ∨ privateMatter = true) := by
  cases learnedOnDuty <;> cases businessSecret <;> cases privateMatter <;> decide

example : informationConfidentiality true false true = true := by decide
example : informationConfidentiality false true false = false := by decide

/- 原文
第三十九条　市、区反恐怖主义工作领导机构成员单位、乡镇人民政府、街道办事处、企业事业单位以及其他组织，应当结合实际情况组织开展反恐怖主义培训和应急演练，提高本单位人员、社会公众应对恐怖事件时的防卫、疏散、应急避险和自救互救等能力。
重点目标管理单位应当每年至少组织一次反恐怖主义培训和应急演练。
-/

/- 条文所列条件。重点目标管理单位每年组织培训和演练的要求 -/
def annualTraining (heldTrainingThisYear heldExerciseThisYear : Bool) : Bool :=
  heldTrainingThisYear && heldExerciseThisYear

theorem annualTrainingCriterion (heldTrainingThisYear heldExerciseThisYear : Bool) :
    annualTraining heldTrainingThisYear heldExerciseThisYear = true ↔ heldTrainingThisYear = true ∧ heldExerciseThisYear = true := by
  cases heldTrainingThisYear <;> cases heldExerciseThisYear <;> decide

example : annualTraining true true = true := by decide
example : annualTraining true false = false := by decide

/- 原文
第四十条　发现恐怖事件或者疑似恐怖事件后，公安机关应当立即进行处置，并向反恐怖主义工作领导机构报告。
-/

/- 条文所列条件。公安机关发现恐怖事件或疑似恐怖事件后应向领导机构报告 -/
def reportingTrigger (eventFound suspectedEventFound : Bool) : Bool :=
  eventFound || suspectedEventFound

theorem reportingTriggerCriterion (eventFound suspectedEventFound : Bool) :
    reportingTrigger eventFound suspectedEventFound = true ↔ eventFound = true ∨ suspectedEventFound = true := by
  cases eventFound <;> cases suspectedEventFound <;> decide

example : reportingTrigger false true = true := by decide
example : reportingTrigger false false = false := by decide

/- 原文
第四十一条　恐怖事件发生后，发生地反恐怖主义工作领导机构应当立即启动恐怖事件应对处置预案，成立指挥机构，确定指挥长；根据恐怖事件的性质和危害程度，必要时可以设立现场指挥机构，具体负责现场的应对处置工作。
-/

/- 条文所列条件。发生地工作领导机构在事件发生后成立指挥机构并确定指挥长 -/
def designationProcedure (commandBodyEstablished commanderDesignated : Bool) : Bool :=
  commandBodyEstablished && commanderDesignated

theorem designationProcedureCriterion (commandBodyEstablished commanderDesignated : Bool) :
    designationProcedure commandBodyEstablished commanderDesignated = true ↔ commandBodyEstablished = true ∧ commanderDesignated = true := by
  cases commandBodyEstablished <;> cases commanderDesignated <;> decide

example : designationProcedure true true = true := by decide
example : designationProcedure true false = false := by decide

/- 原文
第四十二条　恐怖事件发生后，负责应对处置的反恐怖主义工作领导机构依照反恐怖主义法规定的权限，可以决定由有关部门和单位采取相应的应对处置措施；对人员密集的活动、场所或者可能导致危害扩大的生产经营活动，可以采取下列应对处置措施：
（一）中止正在举办或者准备举办的文化、体育、宗教、演出等人员密集的活动，对现场人员予以保护、疏散，并可以在一定时期或者特定区域内暂停此类活动的审批；
（二）中止可能导致危害扩大的生产经营活动，对现场人员予以保护、疏散，并可以决定暂停此类生产经营活动或者采取其他限制措施；
（三）暂停或者限制武器、弹药、管制器具、危险化学品、民用爆炸物品、核与放射物品、传染病病原体等物品的生产、经营和运输等活动；
（四）加强对重点目标、人员密集场所和重要基础设施的巡逻、检查、监控、保卫等，组织专门力量加强社会防控；
（五）其他必要的应对处置措施。
作出决定的反恐怖主义工作领导机构应当明确上述应对处置措施适用的时间和空间范围，并向社会公布。
-/

/- 条文所列条件。作出决定的机构明确应对措施适用的时间、空间并向社会公布 -/
def publicationRequirements (timeSpecified spaceSpecified published : Bool) : Bool :=
  timeSpecified && spaceSpecified && published

theorem publicationRequirementsCriterion (timeSpecified spaceSpecified published : Bool) :
    publicationRequirements timeSpecified spaceSpecified published = true ↔ timeSpecified = true ∧ spaceSpecified = true ∧ published = true := by
  cases timeSpecified <;> cases spaceSpecified <;> cases published <;> decide

example : publicationRequirements true true true = true := by decide
example : publicationRequirements true true false = false := by decide

/- 原文
第四十三条　恐怖事件发生、发展和应对处置信息，由市反恐怖主义工作领导机构统一发布。
任何单位和个人不得编造、传播虚假恐怖事件信息；不得报道、传播可能引起模仿的恐怖活动的实施细节；不得发布恐怖事件中残忍、不人道的场景。
在恐怖事件的应对处置过程中，除新闻媒体经市反恐怖主义工作领导机构批准外，不得报道、传播现场应对处置的工作人员、人质身份信息和应对处置行动情况。
-/

/- 条文所列条件。事件发生、发展及应对信息由市工作领导机构统一发布 -/
def officialPublication (municipalLeadingBody unifiedPublication : Bool) : Bool :=
  municipalLeadingBody && unifiedPublication

theorem officialPublicationCriterion (municipalLeadingBody unifiedPublication : Bool) :
    officialPublication municipalLeadingBody unifiedPublication = true ↔ municipalLeadingBody = true ∧ unifiedPublication = true := by
  cases municipalLeadingBody <;> cases unifiedPublication <;> decide

example : officialPublication true true = true := by decide
example : officialPublication true false = false := by decide

/- 原文
第四十四条　因报告和制止恐怖活动，在恐怖活动犯罪案件中作证，或者从事反恐怖主义工作，本人或者其近亲属的人身安全面临危险的，经本人或者其近亲属提出申请，公安机关、有关部门应当采取相应的保护措施。
-/

/- 条文所列条件。因条文所列事项面临人身危险时，本人或近亲属提出申请触发保护义务 -/
def protectionRequest (dangerFromListedActivity personApplied closeRelativeApplied : Bool) : Bool :=
  dangerFromListedActivity && (personApplied || closeRelativeApplied)

theorem protectionRequestCriterion (dangerFromListedActivity personApplied closeRelativeApplied : Bool) :
    protectionRequest dangerFromListedActivity personApplied closeRelativeApplied = true ↔ dangerFromListedActivity = true ∧ (personApplied = true ∨ closeRelativeApplied = true) := by
  cases dangerFromListedActivity <;> cases personApplied <;> cases closeRelativeApplied <;> decide

example : protectionRequest true false true = true := by decide
example : protectionRequest true false false = false := by decide

/- 原文
第四十五条　市、区人民政府应当将反恐怖主义工作经费列入同级财政预算，保障反恐怖主义工作基础设施建设、信息化建设、装备物资、表彰奖励等所需经费。
-/

/- 条文所列条件。市、区政府将相关工作经费列入同级财政预算 -/
def counterterrorismBudget (municipalGovernment districtGovernment sameLevelBudget : Bool) : Bool :=
  (municipalGovernment || districtGovernment) && sameLevelBudget

theorem counterterrorismBudgetCriterion (municipalGovernment districtGovernment sameLevelBudget : Bool) :
    counterterrorismBudget municipalGovernment districtGovernment sameLevelBudget = true ↔ (municipalGovernment = true ∨ districtGovernment = true) ∧ sameLevelBudget = true := by
  cases municipalGovernment <;> cases districtGovernment <;> cases sameLevelBudget <;> decide

example : counterterrorismBudget false true true = true := by decide
example : counterterrorismBudget true false false = false := by decide

/- 原文
第四十六条　本市鼓励、支持反恐怖主义科学研究和技术创新，开发和推广使用先进的反恐怖主义技术、设备。
本市推动大数据、人工智能等现代信息技术在反恐怖主义工作中的应用，依托"一网通办""一网统管"平台赋能反恐怖主义工作，提升信息化、智能化水平。
-/

/- 条文所列条件。市鼓励支持相关科研和技术创新 -/
def researchAndInnovation (scientificResearch technicalInnovation : Bool) : Bool :=
  scientificResearch || technicalInnovation

theorem researchAndInnovationCriterion (scientificResearch technicalInnovation : Bool) :
    researchAndInnovation scientificResearch technicalInnovation = true ↔ scientificResearch = true ∨ technicalInnovation = true := by
  cases scientificResearch <;> cases technicalInnovation <;> decide

example : researchAndInnovation false true = true := by decide
example : researchAndInnovation false false = false := by decide

/- 原文
第四十七条　本市鼓励高等院校、职业学校开展反恐怖主义相关课程建设，提供专业支撑、培养专业人才。
-/

/- 条文所列条件。鼓励高等院校、职业学校开展相关课程建设 -/
def courseDevelopment (university vocationalSchool offersCourse : Bool) : Bool :=
  (university || vocationalSchool) && offersCourse

theorem courseDevelopmentCriterion (university vocationalSchool offersCourse : Bool) :
    courseDevelopment university vocationalSchool offersCourse = true ↔ (university = true ∨ vocationalSchool = true) ∧ offersCourse = true := by
  cases university <;> cases vocationalSchool <;> cases offersCourse <;> decide

example : courseDevelopment false true true = true := by decide
example : courseDevelopment true false false = false := by decide

/- 原文
第五十三条　反恐怖主义工作领导机构、有关部门的工作人员在反恐怖主义工作中滥用职权、玩忽职守、徇私舞弊或者有违反规定泄露国家秘密、商业秘密和个人隐私等行为，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由任免机关或者监察机关依法给予处分。
-/

/- 条文所列条件。有关人员有本条所列行为且尚不构成犯罪的，由任免机关或监察机关依法处分 -/
def administrativeDiscipline (listedMisconduct constitutesCrime appointmentAuthority supervisoryAuthority : Bool) : Bool :=
  listedMisconduct && !constitutesCrime && (appointmentAuthority || supervisoryAuthority)

theorem administrativeDisciplineCriterion (listedMisconduct constitutesCrime appointmentAuthority supervisoryAuthority : Bool) :
    administrativeDiscipline listedMisconduct constitutesCrime appointmentAuthority supervisoryAuthority = true ↔ listedMisconduct = true ∧ constitutesCrime = false ∧ (appointmentAuthority = true ∨ supervisoryAuthority = true) := by
  cases listedMisconduct <;> cases constitutesCrime <;> cases appointmentAuthority <;> cases supervisoryAuthority <;> decide

example : administrativeDiscipline true false false true = true := by decide
example : administrativeDiscipline true true true false = false := by decide

end LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国反恐怖主义法》办法»


/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2021-10-28，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
-/

namespace LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国反恐怖主义法》办法».Extra11

/- 原文
第十一条　国家安全机关负责搜集、分析、研判反恐怖主义情报信息，调查涉及境外的恐怖活动嫌疑或者恐怖活动嫌疑人员等工作。
-/

/- 行政机关分工。国家安全机关依法承担涉境外案件的调查等法定职责。 -/
def counterterrorismLegalMandate11 (stateSecurityAgency withinStatutoryMandate overseasRelatedInvestigation : Bool) : Bool := stateSecurityAgency && withinStatutoryMandate && overseasRelatedInvestigation
theorem counterterrorismLegalMandate11Positive : counterterrorismLegalMandate11 true true true = true := rfl
example : counterterrorismLegalMandate11 true true true = true := rfl
example : counterterrorismLegalMandate11 false true true = false := rfl

/- 原文
第二十五条　疾病预防控制机构、医疗机构以及从事病原微生物实验的单位、保藏机构等，应当依照规定落实对传染菌种、毒种和传染病检测样本采集、保藏、携带、运输、使用过程的管理要求，采取相应的防护和安全保卫措施，防止丢失、泄漏或者被盗、被抢。
-/

/- 管理主体与依法依规义务。列举机构应依法履行相关管理义务。 -/
def regulatedInstitutionDuty25 (diseaseControl medicalInstitution coveredLaboratoryOrRepository statutoryManagementApplies : Bool) : Bool := (diseaseControl || medicalInstitution || coveredLaboratoryOrRepository) && statutoryManagementApplies
theorem regulatedInstitutionDuty25Positive : regulatedInstitutionDuty25 false false true true = true := rfl
example : regulatedInstitutionDuty25 false false true true = true := rfl
example : regulatedInstitutionDuty25 false false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国反恐怖主义法》办法».Extra11
