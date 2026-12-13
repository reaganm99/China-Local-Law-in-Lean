import Std

/- 《深圳市实施《中华人民共和国人民防空法》办法》
深圳市人民代表大会常务委员会 · 索引公布日 2021-12-07，施行日 2021-12-07
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市实施《中华人民共和国人民防空法》办法»

/- 原文
第一条　为了实施《中华人民共和国人民防空法》，结合本市实际，制定本办法。
-/

/- 立法目的。制定依据于实施上位法并结合本市实际两项。 -/
def localImplementationCheck (implementsNationalLaw considersLocalConditions : Bool) : Bool :=
  implementsNationalLaw && considersLocalConditions

theorem localImplementation  :
    localImplementationCheck true true = true := by
  decide

example : localImplementationCheck true true = true := by decide
example : localImplementationCheck true false = false := by decide

/- 原文
第三条　人民防空工作应当遵循长期准备、重点建设、平战结合、防空防灾防恐一体化的原则，并与经济社会发展、城市建设和防灾救灾及处置突发事件应急要求相协调。
-/

/- 与经济社会发展及城市建设相协调。开展相关工作时须与经济社会发展和城市建设相协调。 -/
def article3DevelopmentCoordination (economicSocialAligned cityConstructionAligned : Bool) : Bool :=
  economicSocialAligned && cityConstructionAligned

theorem coordinationWithCityDevelopment (cityConstructionAligned : Bool) :
    article3DevelopmentCoordination true cityConstructionAligned = cityConstructionAligned := by
  simp [article3DevelopmentCoordination]

example : article3DevelopmentCoordination true true = true := by decide
example : article3DevelopmentCoordination true false = false := by decide

/- 原文
第四条　市、区人民政府和同级军事机关领导本行政区域人民防空工作。
市、区人民防空主管部门管理本行政区域内的人民防空工作。
市、区发展改革、财政、规划和自然资源、住房建设等有关部门，应当在各自职责范围内，做好人民防空工作。
街道办事处和依法确定的重点防护目标单位应当在人民防空主管部门指导下，指定机构和人员按照有关规定做好人民防空工作。
-/

/- 街道办行政安排。街道办事处应由主管部门指导，同时指定机构和人员。 -/
def streetOfficeAssignmentCheck (underDepartmentGuidance officeAssigned personAssigned : Bool) : Bool :=
  underDepartmentGuidance && officeAssigned && personAssigned

theorem streetOfficeAssignment  :
    streetOfficeAssignmentCheck true true true = true := by
  decide

example : streetOfficeAssignmentCheck true true true = true := by decide
example : streetOfficeAssignmentCheck true true false = false := by decide

/- 原文
第五条　市、区人民政府应当会同同级军事机关建立军政联席会议制度，协调解决人民防空和防灾工作中的重大问题。
-/

/- 联席会议制度。市区人民政府会同同级军事机关建立联席会议制度。 -/
def jointMeetingSystemCheck (governmentParticipates sameLevelMilitaryParticipates meetingSystemEstablished : Bool) : Bool :=
  governmentParticipates && sameLevelMilitaryParticipates && meetingSystemEstablished

theorem jointMeetingSystem  :
    jointMeetingSystemCheck true true true = true := by
  decide

example : jointMeetingSystemCheck true true true = true := by decide
example : jointMeetingSystemCheck true true false = false := by decide

/- 原文
第七条　地下空间的开发利用，应当考虑人民防空要求，兼顾人民防空功能。
市规划和自然资源部门在组织编制地下空间开发利用规划时，应当征求市人民防空主管部门的意见，保证地下空间利用与人民防空建设相协调。
-/

/- 规划征求意见。市规划和自然资源部门编制有关规划时应征求市主管部门意见。 -/
def planningConsultationCheck (municipalPlanningDepartmentPrepares municipalCivilDefenseDepartmentConsulted : Bool) : Bool :=
  municipalPlanningDepartmentPrepares && municipalCivilDefenseDepartmentConsulted

theorem planningConsultation  :
    planningConsultationCheck true true = true := by
  decide

example : planningConsultationCheck true true = true := by decide
example : planningConsultationCheck true false = false := by decide

/- 原文
第八条　人民防空经费由政府和社会共同负担。
下列人民防空经费，由市、区人民政府负担，并列入本级财政预算：
（一）公用人民防空工程、指挥工程、疏散干道以及人民防空工程的公共连通道等工程建设、维护管理经费；
（二）人民防空通信、警报、信息化设施建设与维护管理经费；
（三）人民防空重大演习及专业队伍演练补助经费；
（四）人民防空宣传教育经费；
（五）法律、法规规定的其他经费。
下列人民防空经费由有关单位负担：
（一）结合民用建筑修建防空地下室的经费或者易地建设费、按照人民防空要求进行设防的地下工程和地下空间开发项目的经费，由建设单位负担；
（二）人民防空工程日常维护管理经费，由使用单位负担；
（三）人民防空专业队伍训练及装备经费，由组建单位负担；
（四）法律、法规规定的其他经费。
前款第一项所称民用建筑，是指除工业生产厂房及其配套设施以外的所有非生产性建筑。
-/

/- 宣传教育经费。宣传教育经费由市区人民政府负担，列入本级预算。 -/
def educationExpenseBudgetCheck (borneByGovernment includedInSameLevelBudget : Bool) : Bool :=
  borneByGovernment && includedInSameLevelBudget

theorem educationExpenseBudget  :
    educationExpenseBudgetCheck true true = true := by
  decide

example : educationExpenseBudgetCheck true true = true := by decide
example : educationExpenseBudgetCheck true false = false := by decide

/- 原文
第九条　人民防空建设项目属于国防工程和社会公益项目。鼓励、支持单位和个人投资建设人民防空工程及其附属工程和配套设施。建设、维护、管理及开发利用人民防空工程，有关部门应当依照有关规定，在税收、用地、用电、用水等方面给予优惠。
对超过应建面积标准修建防空地下室的建设单位，给予适当奖励。
人民防空建设的具体优惠政策和奖励措施，由市人民政府另行制定。
-/

/- 优惠奖励制定机关。市政府另行制定具体优惠政策和奖励措施。 -/
def municipalIncentivesCheck (municipalGovernmentAdopts preferentialPoliciesSpecified rewardMeasuresSpecified : Bool) : Bool :=
  municipalGovernmentAdopts && preferentialPoliciesSpecified && rewardMeasuresSpecified

theorem municipalIncentives  :
    municipalIncentivesCheck true true true = true := by
  decide

example : municipalIncentivesCheck true true true = true := by decide
example : municipalIncentivesCheck true true false = false := by decide

/- 原文
第十一条　市、区人民政府应当制定人民防空信息化建设规划，并纳入市、区信息化建设总体规划，按照国家统一标准，建设人民防空信息系统和信息数据库。各相关部门的信息实行资源共享、互联互通。
金融、信息、通信、教育、科研等单位应当将重要信息库或者数据库纳入重点防护目标管理，并按照市人民防空主管部门的要求，进行灾害备份工作。
-/

/- 规划纳入关系。市区政府制定的信息化建设规划应纳入本级总体规划。 -/
def informationPlanIncorporationCheck (governmentMakesPlan includedInSameLevelOverallPlan : Bool) : Bool :=
  governmentMakesPlan && includedInSameLevelOverallPlan

theorem informationPlanIncorporation  :
    informationPlanIncorporationCheck true true = true := by
  decide

example : informationPlanIncorporationCheck true true = true := by decide
example : informationPlanIncorporationCheck true false = false := by decide

/- 原文
第十三条　地下交通干线和供水、排水、供电、供气、通信等地下管道的共同沟等地下工程以及地下空间开发利用项目的建设，应当符合人民防空相关规范的要求。
-/

/- 地下空间开发利用项目的规范适用。地下空间开发利用项目建设须符合本条所指规范。 -/
def article13ScopeCompliance (isUndergroundDevelopment compliantWithApplicableStandards : Bool) : Bool :=
  !isUndergroundDevelopment || compliantWithApplicableStandards

theorem undergroundDevelopmentStandardDuty (compliant : Bool) :
    article13ScopeCompliance true compliant = compliant := by
  simp [article13ScopeCompliance]

example : article13ScopeCompliance true true = true := by decide
example : article13ScopeCompliance true false = false := by decide

/- 原文
第十四条　市、区人民政府应当会同本级军事机关组织拟订本行政区域防空袭方案及实施计划，经上级人民政府和军事机关批准后实施。
-/

/- 批准程序。拟订方案和计划后应经上级人民政府和军事机关批准方可实施。 -/
def approvalPrerequisitesCheck (higherGovernmentApproved higherMilitaryAuthorityApproved : Bool) : Bool :=
  higherGovernmentApproved && higherMilitaryAuthorityApproved

theorem approvalPrerequisites  :
    approvalPrerequisitesCheck true true = true := by
  decide

example : approvalPrerequisitesCheck true true = true := by decide
example : approvalPrerequisitesCheck true false = false := by decide

/- 原文
第十五条　人民防空工程包括下列工程：
（一）公用人民防空工程、指挥工程、疏散干道以及人民防空工程的公共连通道等工程；
（二）工业和信息化、公安、民政、生态环境、住房建设、交通运输、卫生健康、医疗保障、城管和综合执法、通信、供电等部门和单位按照人民防空工程建设规划，结合地面建筑修建或者单独修建的医疗救护、专业队掩蔽、配套工程等专用人民防空工程；
（三）防空地下室、单位自行修建的本单位人员与物资掩蔽工程；
（四）按照人民防空要求进行设防的地下工程和地下空间开发项目。
-/

/- 公用工程的法律分类。公用人民防空工程属于本办法所指人民防空工程。 -/
inductive Article15Category
  | publicWorks
  | outsideListedCategories

def article15PublicWorksCoverage : Article15Category → Bool
  | .publicWorks => true
  | .outsideListedCategories => false

theorem publicWorksCategory :
    article15PublicWorksCoverage .publicWorks = true := by decide

example : article15PublicWorksCoverage .publicWorks = true := by decide
example : article15PublicWorksCoverage .outsideListedCategories = false := by decide

/- 原文
第十六条　按照规定应当建设人民防空工程的民用建筑工程、地下工程和地下空间开发项目的建设单位在向规划和自然资源部门申请办理建设工程规划许可证时，应当提前或者同步向人民防空主管部门申请办理人民防空工程报建审核。
-/

/- 报建审核申请时点。应建该类工程项目的报建审核申请应提前或同步提交。 -/
def filingByPlanningApplicationCheck (applicationSubmitted noLaterThanPlanningApplication : Bool) : Bool :=
  applicationSubmitted && noLaterThanPlanningApplication

theorem filingByPlanningApplication  :
    filingByPlanningApplicationCheck true true = true := by
  decide

example : filingByPlanningApplicationCheck true true = true := by decide
example : filingByPlanningApplicationCheck true false = false := by decide

/- 原文
第十八条　按照本办法第十七条第一款第一项、第二项规定应当修建防空地下室的，因下列情形之一不能与地面建筑或者地下建筑同时修建的，建设单位应当向人民防空主管部门申请易地建设：
（一）桩基承台顶面埋深小于三米或者低于地下室空间净高规定的；
（二）应建防空工程的面积小于地面建筑首层建筑面积且结构和基础难以处理的；
（三）建在流砂、暗河或者基岩埋深小于三米等地段的项目，因地质条件不适宜修建的；
（四）因建设地段房屋或者地下管道设施密集，防空地下室不能施工或者难以保证施工安全的。
-/

/- 易地建设申请义务。适用第十七条第一款指定情形且因法定原因不能同时修建的，建设单位应提出易地建设申请。 -/
def relocationApplicationTriggerCheck (coveredBySpecifiedItems statutoryReasonPreventsSimultaneousConstruction : Bool) : Bool :=
  coveredBySpecifiedItems && statutoryReasonPreventsSimultaneousConstruction

theorem relocationApplicationTrigger  :
    relocationApplicationTriggerCheck true true = true := by
  decide

example : relocationApplicationTriggerCheck true true = true := by decide
example : relocationApplicationTriggerCheck true false = false := by decide

/- 原文
第二十条　易地建设申请经人民防空主管部门批准后，建设单位应当在取得建设工程规划许可证之前，按照规定标准缴纳易地建设费，并全额缴入财政部门指定的账户。
易地建设费的具体标准，由市人民防空主管部门按照国家和广东省的有关规定提出方案，经财政、价格主管部门审核，报市人民政府批准后实施。
-/

/- 批准后缴费程序。批准后应在取得规划许可前按标准全额缴入指定财政账户。 -/
def relocationPaymentCheck (applicationApproved paidBeforePlanningPermit fullStandardAmount designatedFinanceAccount : Bool) : Bool :=
  applicationApproved && paidBeforePlanningPermit && fullStandardAmount && designatedFinanceAccount

theorem relocationPayment  :
    relocationPaymentCheck true true true true = true := by
  decide

example : relocationPaymentCheck true true true true = true := by decide
example : relocationPaymentCheck true true true false = false := by decide

/- 原文
第二十二条　符合易地建设条件，经人民防空主管部门批准的下列项目，可以减免易地建设费：
（一）新建幼儿园、学校教学楼、养老院及为残疾人修建的生活服务设施等民用建筑，减半收取；
（二）临时民用建筑和不增加面积的危房翻新改造商品住宅项目，予以免收；
（三）因遭受水灾、火灾或者其他不可抗拒的灾害造成损坏后按原面积修复的民用建筑，予以免收。
-/

/- 免收的项目类别。已获易地建设批准的临时民用建筑或不增加面积的危房翻新改造商品住宅属于免收范围。 -/
def approvedProjectExemptionCheck (temporaryCivilBuilding qualifyingNoExpansionRenovation : Bool) : Bool :=
  temporaryCivilBuilding || qualifyingNoExpansionRenovation

theorem approvedProjectExemption (qualifyingNoExpansionRenovation : Bool) :
    approvedProjectExemptionCheck true qualifyingNoExpansionRenovation = true := by
  simp [approvedProjectExemptionCheck]

example : approvedProjectExemptionCheck false true = true := by decide
example : approvedProjectExemptionCheck false false = false := by decide

/- 原文
第二十三条　实行易地建设的人民防空工程，由人民防空主管部门统一按照全市人民防空工程建设专项规划或者计划以及有关政府投资基本建设项目管理程序易地修建。
-/

/- 易地修建组织程序。主管部门统一组织，依专项规划或计划及政府投资项目管理程序易地修建。 -/
def centralizedRelocationProcedureCheck (departmentOrganizes followsSpecialPlanOrProgram followsPublicInvestmentProcedure : Bool) : Bool :=
  departmentOrganizes && followsSpecialPlanOrProgram && followsPublicInvestmentProcedure

theorem centralizedRelocationProcedure  :
    centralizedRelocationProcedureCheck true true true = true := by
  decide

example : centralizedRelocationProcedureCheck true true true = true := by decide
example : centralizedRelocationProcedureCheck true true false = false := by decide

/- 原文
第二十四条　人民防空指挥工程的设计、招标、施工、监理、竣工验收等，应当遵守国家有关保密规定。
-/

/- 招标与竣工验收的保密责任。指挥工程招标、竣工验收均应遵守国家有关保密规定。 -/
def article24Confidentiality (tenderCompliant acceptanceCompliant : Bool) : Bool :=
  tenderCompliant && acceptanceCompliant

theorem confidentialityAtAcceptance (acceptanceCompliant : Bool) :
    article24Confidentiality true acceptanceCompliant = acceptanceCompliant := by
  simp [article24Confidentiality]

example : article24Confidentiality true true = true := by decide
example : article24Confidentiality true false = false := by decide

/- 原文
第二十五条　人民防空工程防护设备的生产和安装，按照国家规定实行定点企业资格认定许可制度。禁止非定点企业生产和安装防护设备。
定点企业应当按照国家有关部门批准的图纸和标准组织生产和安装，未经国家有关部门鉴定的防护设备和非定点企业生产的防护设备，不得在人民防空工程中使用。
-/

/- 企业资格制度。从事生产或安装须具备国家规定的定点企业资格。 -/
def designatedEnterpriseQualificationCheck (coveredProductionOrInstallation designatedEnterprise : Bool) : Bool :=
  coveredProductionOrInstallation && designatedEnterprise

theorem designatedEnterpriseQualification  :
    designatedEnterpriseQualificationCheck true true = true := by
  decide

example : designatedEnterpriseQualificationCheck true true = true := by decide
example : designatedEnterpriseQualificationCheck true false = false := by decide

/- 原文
第二十六条　人民防空工程应当由具有人民防空工程设计资质的设计单位，按照国家规定的标准和要求设计。
-/

/- 设计资质。设计单位应具备相应工程设计资质并依国家标准和要求设计。 -/
def designQualificationCheck (qualifiedDesignEntity followsNationalDesignRequirements : Bool) : Bool :=
  qualifiedDesignEntity && followsNationalDesignRequirements

theorem designQualification  :
    designQualificationCheck true true = true := by
  decide

example : designQualificationCheck true true = true := by decide
example : designQualificationCheck true false = false := by decide

/- 原文
第二十八条　人民防空工程实行竣工验收制度。人民防空指挥工程和公用人民防空工程竣工后，由人民防空主管部门按照国家有关规定组织竣工验收。
其他人民防空工程竣工后，由建设单位按照国家有关规定组织建设工程竣工验收，人民防空工程质量监管部门或建设工程质量安全监督机构依法实施监督。平战结合的人民防空工程，应当按照规定制定平战转换方案，备好器材、构件等，与工程同步验收。建设单位应当在建设工程联合竣工验收后，向人民防空主管部门进行竣工验收告知性备案。
-/

/- 竣工告知性备案。建设单位在联合竣工验收后向主管部门办理告知性备案。 -/
def completionNotificationFilingCheck (filedByDeveloper afterJointAcceptance filedWithCivilDefenseDepartment : Bool) : Bool :=
  filedByDeveloper && afterJointAcceptance && filedWithCivilDefenseDepartment

theorem completionNotificationFiling  :
    completionNotificationFilingCheck true true true = true := by
  decide

example : completionNotificationFilingCheck true true true = true := by decide
example : completionNotificationFilingCheck true true false = false := by decide

/- 原文
第二十九条　建设单位在人民防空工程建设过程中，应当建立人民防空工程档案，并纳入建设工程档案，在办理竣工验收时移交档案管理部门。
-/

/- 工程档案移交。建设单位建立档案并纳入建设工程档案，在竣工验收时移交档案管理部门。 -/
def archiveHandoverCheck (archiveCreated includedInConstructionArchive handedToArchiveAuthorityAtAcceptance : Bool) : Bool :=
  archiveCreated && includedInConstructionArchive && handedToArchiveAuthorityAtAcceptance

theorem archiveHandover  :
    archiveHandoverCheck true true true = true := by
  decide

example : archiveHandoverCheck true true true = true := by decide
example : archiveHandoverCheck true true false = false := by decide

/- 原文
第三十五条　人民防空工程和设施，在不影响防空效能的条件下，应当合理开发利用。
市、区人民政府应当发挥人民防空工程和设施在防灾救灾防恐和处置突发事件中的作用。现有人民防空资源可以满足防灾救灾需要的，市、区人民政府不得投资新建功能相同或者相类似的其他工程。
人民防空主管部门、住房建设部门、水务部门、城市管理和综合执法部门应当依照职责加强对已建人民防空工程的监督管理，确保已建人民防空工程的平战效能，不符合规定的，应当组织改造完善。
-/

/- 防灾救灾重复投资限制。已有资源满足防灾救灾需要时，市区政府不得投资新建功能相同或类似的工程。 -/
def duplicateInvestmentBarCheck (existingResourcesMeetDisasterReliefNeeds proposedGovernmentInvestment sameOrSimilarFunction : Bool) : Bool :=
  existingResourcesMeetDisasterReliefNeeds && proposedGovernmentInvestment && sameOrSimilarFunction

theorem duplicateInvestmentBar  :
    duplicateInvestmentBarCheck true true true = true := by
  decide

example : duplicateInvestmentBarCheck true true true = true := by decide
example : duplicateInvestmentBarCheck true true false = false := by decide

/- 原文
第三十八条　人民防空主管部门安装人民防空通信、警报设施，需要占用有关单位或者个人所属的建筑物、附属物或者需要与电源、电话等相连接时，有关单位、个人应当给予配合，不得拒绝和阻挠。
-/

/- 有关单位个人配合义务。主管部门安装设施且涉及相关方所属建筑物、附属物或需要接入时，有关单位或个人负有配合义务。 -/
def ownerCooperationTriggerCheck (departmentInstallation affectedPropertyOrConnection : Bool) : Bool :=
  departmentInstallation && affectedPropertyOrConnection

theorem ownerCooperationTrigger  :
    ownerCooperationTriggerCheck true true = true := by
  decide

example : ownerCooperationTriggerCheck true true = true := by decide
example : ownerCooperationTriggerCheck true false = false := by decide

/- 原文
第三十九条　人民防空专业队伍应当按照防空袭方案确定的比例组建和扩编。
下列单位应当在市、区人民防空主管部门的指导下，编制人民防空专业队伍组建方案，报本级政府批准后组织实施：
（一）住房建设、交通运输、水务、城管和综合执法、供电、供气等部门和单位组建抢险抢修队，承担公共设施的抢险抢修等任务；
（二）卫生健康、医疗保障等部门和单位组建医疗救护队，承担医疗救护和疾病预防控制等任务；
（三）公安机关组建治安队，承担治安保卫、交通管理等任务；
（四）应急管理部门组建消防救援队，承担灭火救援等任务；
（五）交通运输等部门和单位组建运输队，承担运输人员、物资等任务；
（六）公安、生态环境、卫生健康、应急管理、核电等部门和单位组建防化防疫队，承担对核、化学、生物武器袭击的监测、侦察、化验、消毒、洗消等任务；
（七）通信主管部门协调各基础电信运营企业组建通信队，承担通信保障等任务。
市人民政府应当根据需要协调组织有关单位组建新型人民防空专业队伍，承担人员搜救、平战转换、信息与网络防护和伪装设障等任务。
人民防空专业队伍所需的装备、器材和经费由组建单位提供；特殊专用装备和训练器材，由市、区人民防空主管部门提供。
-/

/- 组建方案审批程序。编制组建方案后报本级政府批准，再组织实施。 -/
def formationPlanApprovalCheck (planPreparedUnderGuidance sameLevelGovernmentApproved implementationAfterApproval : Bool) : Bool :=
  planPreparedUnderGuidance && sameLevelGovernmentApproved && implementationAfterApproval

theorem formationPlanApproval  :
    formationPlanApprovalCheck true true true = true := by
  decide

example : formationPlanApprovalCheck true true true = true := by decide
example : formationPlanApprovalCheck true true false = false := by decide

/- 原文
第四十条　人民防空专业队伍平时由负责组建的单位训练、管理，接受人民防空主管部门和军事机关有关部门的业务指导。组建单位应当明确专门机构和责任人，负责人民防空专业队伍的训练和管理工作。
人民防空主管部门和组建单位可以根据需要组织短期脱产训练或者演练，组建单位应当为训练和演练以及执行任务提供相应条件，并保证参加人员在脱产训练、演练期间的工资、奖金、福利和其他待遇与在岗期间等同。
-/

/- 脱产训练待遇。参加人员脱产训练或演练期间工资、奖金、福利和其他待遇须与在岗期间等同。 -/
def trainingCompensationParityCheck (wagesPreserved bonusesPreserved benefitsPreserved otherTreatmentPreserved : Bool) : Bool :=
  wagesPreserved && bonusesPreserved && benefitsPreserved && otherTreatmentPreserved

theorem trainingCompensationParity  :
    trainingCompensationParityCheck true true true true = true := by
  decide

example : trainingCompensationParityCheck true true true true = true := by decide
example : trainingCompensationParityCheck true true true false = false := by decide

/- 原文
第四十一条　人民防空主管部门应当对人民防空专业队伍的组建、训练情况进行监督检查，并可以组织单项或者综合演习。
人民防空专业队伍平时纳入应急救援体系，担负抢险救灾任务；战时担负人民防空任务，由市人民防空指挥机构统一指挥。
-/

/- 监督检查范围。主管部门应监督检查专业队伍的组建和训练情况。 -/
def oversightScopeCheck (formationInspected trainingInspected : Bool) : Bool :=
  formationInspected && trainingInspected

theorem oversightScope  :
    oversightScopeCheck true true = true := by
  decide

example : oversightScopeCheck true true = true := by decide
example : oversightScopeCheck true false = false := by decide

/- 原文
第四十二条　鼓励义工等志愿者队伍在战争、恐怖袭击、重大自然灾害和其他突发事件发生时，协同、配合人民防空专业队伍进行应急救援、秩序维持和灾后恢复重建等工作。
-/

/- 重大自然灾害志愿服务。重大自然灾害发生时鼓励志愿者队伍配合专业队伍参与应急救援。 -/
def disasterVolunteerEncouragementCheck (majorNaturalDisasterOccurred volunteersCoordinateWithProfessionalTeams emergencyReliefWork : Bool) : Bool :=
  majorNaturalDisasterOccurred && volunteersCoordinateWithProfessionalTeams && emergencyReliefWork

theorem disasterVolunteerEncouragement  :
    disasterVolunteerEncouragementCheck true true true = true := by
  decide

example : disasterVolunteerEncouragementCheck true true true = true := by decide
example : disasterVolunteerEncouragementCheck true true false = false := by decide

/- 原文
第四十五条　人民防空防恐和防灾救灾知识教育分别由下列单位组织实施：
（一）在校学生由教育部门负责；
（二）国家机关公务员由市、区公务员管理部门负责；
（三）社会团体、企业事业人员由所在单位负责；
（四）其他人员由各街道办事处负责。
-/

/- 在校生教育分工。在校学生有关知识教育由教育部门组织实施。 -/
def studentEducationResponsibilityCheck (currentStudent educationDepartmentOrganizes : Bool) : Bool :=
  currentStudent && educationDepartmentOrganizes

theorem studentEducationResponsibility  :
    studentEducationResponsibilityCheck true true = true := by
  decide

example : studentEducationResponsibilityCheck true true = true := by decide
example : studentEducationResponsibilityCheck true false = false := by decide

/- 原文
第四十八条　违反国家有关规定承揽人民防空工程设计、监理的，由住房建设部门依法处罚。
结建式人防工程土建、排水防涝、环境卫生等日常维护管理方面的违法行为由住房建设、水务、城市管理和综合执法部门依法处罚。
-/

/- 设计监理执法权。违反国家规定承揽工程设计或监理的由住房建设部门依法处罚。 -/
def designSupervisionEnforcementCheck (violatesNationalRulesInDesignOrSupervisionContracting housingConstructionDepartmentEnforces : Bool) : Bool :=
  violatesNationalRulesInDesignOrSupervisionContracting && housingConstructionDepartmentEnforces

theorem designSupervisionEnforcement  :
    designSupervisionEnforcementCheck true true = true := by
  decide

example : designSupervisionEnforcementCheck true true = true := by decide
example : designSupervisionEnforcementCheck true false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市实施《中华人民共和国人民防空法》办法»


/- 《深圳市实施《中华人民共和国人民防空法》办法》
深圳市人民代表大会常务委员会 · 索引公布日 2021-12-07，施行日 2021-12-07
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市实施《中华人民共和国人民防空法》办法».Extra17

/- 原文
第十七条　人民防空工程建设规划确定的设防区域内建设项目，应当执行规划确定的人民防空工程建设标准。其他建设项目应当按照下列标准，修建符合人民防空规范要求的防空地下室或者防空工程：
（一）新建十层以上或者基础埋深超过三米的九层以下民用建筑，不低于地面首层建筑面积；
（二）新建基础埋深小于三米的九层以下民用建筑，不低于地面以上总建筑面积的百分之五；
（三）建筑面积大于八百平方米的地下空间开发项目，不低于地下总建筑面积的百分之五十。
地铁、隧道等地下交通干线，供水、排水、供电、供气、通信等地下管道的共同沟应当按照人民防空规范全线设防。
具备条件的人民防空工程，应当与附近人民防空通道相连接。
-/

/- 建设项目行政标准分流节选。设防规划区执行规划标准；其他适用建设项目按分类法定标准办理；地下交通和共同沟依规范，具备条件时按规定衔接。 -/
def civilDefensePlanningCompliance (inPlannedDefenseArea followsPlanningStandard followsOtherApplicableStandard
    coveredUndergroundNetwork meetsNetworkRules feasibleConnection connected : Bool) : Bool :=
  (if inPlannedDefenseArea then followsPlanningStandard else followsOtherApplicableStandard) &&
  (!coveredUndergroundNetwork || meetsNetworkRules) && (!feasibleConnection || connected)
theorem plannedCivilDefenseConstructionCompliance (followsPlanningStandard followsOtherApplicableStandard : Bool) :
    civilDefensePlanningCompliance true followsPlanningStandard followsOtherApplicableStandard false false false false = true ↔
    followsPlanningStandard = true := by simp [civilDefensePlanningCompliance]
example : civilDefensePlanningCompliance true true false false false false false = true := by decide
example : civilDefensePlanningCompliance true false true false false false false = false := by decide
example : civilDefensePlanningCompliance false false true true false false false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市实施《中华人民共和国人民防空法》办法».Extra17
