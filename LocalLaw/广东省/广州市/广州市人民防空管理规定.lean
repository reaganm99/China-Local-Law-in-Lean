import Std

/- 《广州市人民防空管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2021-10-20
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
-/

namespace LocalLaw.«广东省».«广州市».«广州市人民防空管理规定»

/- 原文
第一条　为了加强人民防空建设与管理，提高城市整体防护能力，保护人民的生命和财产安全，根据《中华人民共和国人民防空法》和有关法律、法规，结合本市实际，制定本规定。
-/

/- 立法目的。识别加强建设与管理以及保护生命财产安全的并列目的。 -/
def statesCivilDefenseAims (strengthensAdministration protectsLifeProperty : Bool) : Bool :=
  strengthensAdministration && protectsLifeProperty

theorem statesCivilDefenseAimsPositiveCase : statesCivilDefenseAims true true = true := by decide

example : statesCivilDefenseAims true true = true := by decide
example : statesCivilDefenseAims true false = false := by decide

/- 原文
第二条　本规定适用于本市人民防空的组织、指挥和人民防空工程、设施的规划、建设、使用、维护、管理等活动。
-/

/- 属地适用。本市工程设施管理活动属于条文列明的适用范围。 -/
def coversFacilityManagement (inCity managesFacilities : Bool) : Bool :=
  inCity && managesFacilities

theorem coversFacilityManagementPositiveCase : coversFacilityManagement true true = true := by decide

example : coversFacilityManagement true true = true := by decide
example : coversFacilityManagement false true = false := by decide

/- 原文
第三条　市、区人民政府和同级军事机关领导本行政区域内的人民防空工作。
市人民防空主管部门负责本市行政区域内的人民防空工作，组织实施本规定。区人民防空主管部门负责本行政区域内的人民防空工作。
镇人民政府、街道办事处在人民防空主管部门的指导下，配合有关部门做好本辖区的人民防空工作。
发展改革、经贸、科技和信息化、公安、财政、环保、国土房管、建设、交通、水务、文化广电新闻出版、卫生、国有资产、规划、城市管理、林业和园林等行政管理部门应当在各自职责范围内，负责有关的人民防空工作。
-/

/- 属地行政分工。镇政府及街道办在主管部门指导下配合有关部门开展辖区内工作。 -/
def localOfficeAssistance (underGuidance withinJurisdiction : Bool) : Bool :=
  underGuidance && withinJurisdiction

theorem localOfficeAssistancePositiveCase : localOfficeAssistance true true = true := by decide

example : localOfficeAssistance true true = true := by decide
example : localOfficeAssistance false true = false := by decide

/- 原文
第四条　市、区人民政府应当贯彻人民防空与经济社会协调发展、与城市建设相结合的原则，将人民防空建设纳入国民经济和社会发展计划。
-/

/- 发展计划。市和区两级政府均负有将人民防空建设纳入发展计划的义务。 -/
def developmentPlanDuty (governmentLevel : Nat) : Bool :=
  decide (governmentLevel = 1 ∨ governmentLevel = 2)

theorem developmentPlanDutyPositiveCase : developmentPlanDuty 2 = true := by decide

example : developmentPlanDuty 2 = true := by decide
example : developmentPlanDuty 3 = false := by decide

/- 原文
第五条　市、区人民政府应当将人民防空教育纳入国防教育计划和普法教育规划，加强教育训练基地建设，采取多种形式开展人民防空宣传教育，普及防空地下室的位置标识、防空警报的识别以及防空袭防护设施等方面的基本知识，提高全社会的防空意识，增强公民防空的基本知识和技能。
学生的人民防空教育由教育行政管理部门和人民防空主管部门共同组织实施，教育行政管理部门应当将人民防空教育纳入教育教学内容。
国家机关、社会团体、企业事业单位人员的人民防空教育，由所在单位组织实施；城乡居民的人民防空教育，由镇人民政府、街道办事处组织实施。
广播、电视、报纸、互联网等新闻媒体应当协助开展人民防空的宣传教育。
-/

/- 学生教育主管。学生教育由教育行政管理部门和人民防空主管部门共同组织。 -/
def studentEducationJointlyOrganized (educationAgency civilDefenseAgency : Bool) : Bool :=
  educationAgency && civilDefenseAgency

theorem studentEducationJointlyOrganizedPositiveCase : studentEducationJointlyOrganized true true = true := by decide

example : studentEducationJointlyOrganized true true = true := by decide
example : studentEducationJointlyOrganized false true = false := by decide

/- 原文
第六条　下列人民防空经费，由市、区人民政府负担，并列入同级财政预算：
人民防空主管部门或者相关行政管理部门组织建设的人民防空指挥工程及其配套工程，公用的人员掩蔽工程和疏散干道以及医疗救护、物资储备等专用人民防空工程所需建设、维护、管理经费；
（二）人民防空通信、警报等信息化建设、维护、管理经费；
（三）市、区人民政府组织防空袭演习所需除消防、医疗等专业装备器材以外的经费；
（四）人民防空主管部门组织群众防空组织、人民防空自救互救群众组织、人民防空志愿者组织集中训练所需除消防、医疗等专业装备器材以外的经费；
（五）人民防空宣传教育经费；
（六）法律、法规规定应当由市、区人民政府负担的其他人民防空经费。
-/

/- 财政预算。宣传教育经费由市或区政府承担并纳入相应同级财政预算。 -/
def publicEducationBudgetComplies (fundedByGovernment includedSameLevel : Bool) : Bool :=
  fundedByGovernment && includedSameLevel

theorem publicEducationBudgetCompliesPositiveCase : publicEducationBudgetComplies true true = true := by decide

example : publicEducationBudgetComplies true true = true := by decide
example : publicEducationBudgetComplies true false = false := by decide

/- 原文
第七条　下列人民防空经费由有关单位或者个人负担：
（一）结合民用建筑修建防空地下室的经费或者易地建设费、地下空间开发项目按照人民防空要求进行设防的经费，由建设单位负担；
（二）人民防空工程维护、管理经费，由其所有权人负担；
（三）防空袭演习所需的消防、医疗等专业装备器材经费，由参与演习的单位负担；
（四）群众防空组织平时训练经费，参与集中训练所需的消防、医疗等专业装备器材经费，由组建单位负担；
（五）重要经济目标的防护经费，由其所属单位负担；
（六）法律、法规规定应当由有关单位或者个人负担的其他经费。
-/

/- 维护出资。工程维护管理经费由所有权人负担。 -/
def ownerBearsManagementExpense (propertyOwner maintenanceManagement : Bool) : Bool :=
  propertyOwner && maintenanceManagement

theorem ownerBearsManagementExpensePositiveCase : ownerBearsManagementExpense true true = true := by decide

example : ownerBearsManagementExpense true true = true := by decide
example : ownerBearsManagementExpense false true = false := by decide

/- 原文
第九条　人民防空工程、设施的规划、建设、使用、管理应当与防灾救灾相结合。
市、区人民政府和同级军事机关应当完善人民防空系统的防灾救灾功能，建立健全防空和防灾救灾相结合的工作机制，充分利用人民防空资源为防灾救灾提供支持。
-/

/- 防灾救灾。民用防灾救灾衔接义务适用于工程设施的规划、建设、使用和管理。 -/
def disasterCoordinationApplies (activity : Nat) : Bool :=
  decide (activity < 4)

theorem disasterCoordinationAppliesPositiveCase : disasterCoordinationApplies 3 = true := by decide

example : disasterCoordinationApplies 3 = true := by decide
example : disasterCoordinationApplies 4 = false := by decide

/- 原文
第十条　市、区防空袭方案由同级人民防空主管部门与有关部门、企业事业单位共同编制，经同级人民政府和军事机关审定后实施。
人民防空主管部门负责整体筹划和综合协调本行政区域防空袭方案编制工作，同时负责编制基本方案和平战转换、人口疏散、人员掩蔽、消除空袭后果等行动方案，以及空情预警、通信警报、人民防空工程等相关保障方案。
发展改革、经贸、科技和信息化、公安、国土房管、环保、建设、交通、水务、卫生、国有资产、城市管理、林业和园林等相关部门和企业事业单位应当按照要求编制相关的防空袭保障方案并报送同级人民防空主管部门，由人民防空主管部门按照规定程序纳入同级人民政府的防空袭方案。
-/

/- 审定程序。方案须经同级人民政府和军事机关审定。 -/
def jointReviewCompleted (sameLevelGovernment sameLevelMilitary : Bool) : Bool :=
  sameLevelGovernment && sameLevelMilitary

theorem jointReviewCompletedPositiveCase : jointReviewCompleted true true = true := by decide

example : jointReviewCompleted true true = true := by decide
example : jointReviewCompleted true false = false := by decide

/- 原文
第十一条　发展改革、人民防空等行政管理部门和重要经济目标主管部门负责组织和指导重要经济目标单位组建专门的防护指挥机构和群众防空组织，制订防护方案，明确职责任务，开展防护演练。
人民防空主管部门应当对重要经济目标单位开展防护工作、落实防护措施进行指导，会同有关部门进行检查、监督，确保重要经济目标按照标准落实人民防空要求。
新建的重要经济目标应当同步建设符合国家有关标准的防护设施；已建成的重要经济目标不符合防护标准的，应当及时采取补救措施。
重要经济目标的目录由人民防空主管部门会同有关部门根据国家有关规定拟定后，报市人民政府和同级军事机关批准确定。
-/

/- 目录批准。目录报市政府和同级军事机关批准。 -/
def catalogApprovalComplete (cityGovernment sameLevelMilitary : Bool) : Bool :=
  cityGovernment && sameLevelMilitary

theorem catalogApprovalCompletePositiveCase : catalogApprovalComplete true true = true := by decide

example : catalogApprovalComplete true true = true := by decide
example : catalogApprovalComplete false true = false := by decide

/- 原文
第十三条　市、区人民政府应当定期组织防空袭演习，根据实际需要也可以临时组织防空袭演习。
防空袭演习方案由人民防空主管部门负责编制，报送同级人民政府和军事机关批准后组织实施。
人民防空主管部门应结合防空警报试鸣和城市防空袭演习，组织必要的人口疏散和平战转换演练，检验完善城市人口疏散和平战转换行动方案。
-/

/- 程序性批准。演习方案组织实施前须取得同级政府和军事机关批准。 -/
def exercisePlanApproved (sameLevelGovernment sameLevelMilitary : Bool) : Bool :=
  sameLevelGovernment && sameLevelMilitary

theorem exercisePlanApprovedPositiveCase : exercisePlanApproved true true = true := by decide

example : exercisePlanApproved true true = true := by decide
example : exercisePlanApproved true false = false := by decide

/- 原文
第十四条　群众防空组织平时按照市区人口总数的千分之一至千分之三组建，战时根据防空袭的实际需要扩建。
群众防空组织由以下单位负责分别组建：
（一）国有资产、建设、国土房管、城市管理、林业和园林、交通、水务、文化广电新闻出版等行政管理部门和供水、供电、燃气等企业按照各自职能组建抢险抢修队；
（二）卫生、药品监督、民政、经贸等行政管理部门组建医疗救护队；
（三）公安部门组建消防队和治安队；
（四）环保、卫生、城市管理等行政管理部门和化工等企业组建防化防疫队；
（五）气象部门组建气象服务保障队；
（六）科技和信息化行政管理部门和基础电信运营企业组建通信队和信息防护队；
（七）交通行政管理部门组建运输队；
（八）交通、科技和信息化、水务等行政管理部门和能源、化工、电力等企业组建引偏诱爆队和伪装设障队；
（九）教育、卫生等行政管理部门组建心理干预队；
（十）人民防空主管部门组建人民防空工程平战转换队。
治安、消防专业队伍平时不另行组建，但应当制订战时组建、扩建和执行任务的方案。
-/

/- 气象部门分工。仅识别气象部门对气象服务保障队的组建职责。 -/
def weatherAgencyFormationDuty (weatherAgency weatherServiceTeam : Bool) : Bool :=
  weatherAgency && weatherServiceTeam

theorem weatherAgencyFormationDutyPositiveCase : weatherAgencyFormationDuty true true = true := by decide

example : weatherAgencyFormationDuty true true = true := by decide
example : weatherAgencyFormationDuty true false = false := by decide

/- 原文
第十五条　群众防空组织战时担负抢险抢修、医疗救护、防火灭火、防疫灭菌、消毒和消除沾染、保障通信联络、抢救人员和抢运物资、维护社会治安，积极配合城市防卫和要地防空作战，协助恢复战后生产、生活秩序和维护城市功能的运转等任务；平时积极协助防汛、防震等部门担负抢险救灾任务。
-/

/- 平时救灾协助。平时协助防汛、防震等部门承担抢险救灾任务。 -/
def peacetimeDisasterAssistance (peacetime disasterRelief : Bool) : Bool :=
  peacetime && disasterRelief

theorem peacetimeDisasterAssistancePositiveCase : peacetimeDisasterAssistance true true = true := by decide

example : peacetimeDisasterAssistance true true = true := by decide
example : peacetimeDisasterAssistance false true = false := by decide

/- 原文
第十六条　群众防空组织的训练内容按照战时防空和平时防灾救灾的要求安排，平时由组建部门训练和管理。
群众防空组织平时应当纳入政府应急救援体系，参与防灾救灾工作；战时接受人民防空指挥机构的统一指挥。
-/

/- 应急体系。平时应当将群众组织纳入政府应急救援体系。 -/
def peacetimeEmergencySystemDuty (peacetime coveredOrganization : Bool) : Bool :=
  peacetime && coveredOrganization

theorem peacetimeEmergencySystemDutyPositiveCase : peacetimeEmergencySystemDuty true true = true := by decide

example : peacetimeEmergencySystemDuty true true = true := by decide
example : peacetimeEmergencySystemDuty false true = false := by decide

/- 原文
第十七条　群众防空组织成员在工作时间参与人民防空训练、演习的，其工资福利待遇应当照常发放，不得扣减。
群众防空组织成员在参与人民防空训练、演习时受到伤害的，享受国家、省和本市规定的工伤保险待遇，群众防空组织成员用人单位在其治疗期间应当照常发放工资福利待遇，不得扣减。
-/

/- 工资福利。成员在工作时间参加训练或演习时工资福利不得扣减。 -/
def ordinaryPayProtected (duringWork participated : Bool) : Bool :=
  duringWork && participated

theorem ordinaryPayProtectedPositiveCase : ordinaryPayProtected true true = true := by decide

example : ordinaryPayProtected true true = true := by decide
example : ordinaryPayProtected false true = false := by decide

/- 原文
第二十条　市人民防空主管部门依据国民经济和社会发展规划、城市总体规划以及土地利用总体规划编制本市人民防空工程建设规划，合理布局人民防空工程，经市发展改革、规划、国土房管行政管理部门审查后，由市人民防空主管部门报市人民政府审批，并由规划行政管理部门纳入城乡规划。
编制或者修改人民防空工程建设规划涉及空间布局和用地需求的，应当公示规划草案，征询公众意见，涉及国家秘密的事项除外。
-/

/- 草案公示。编制或修改规划涉及空间布局或用地需求时，除保密事项外应公示并征求意见。 -/
def planningConsultationRequired (spatialLayout landDemand secret : Bool) : Bool :=
  (spatialLayout || landDemand) && !secret

theorem planningConsultationRequiredPositiveCase : planningConsultationRequired false true false = true := by decide

example : planningConsultationRequired false true false = true := by decide
example : planningConsultationRequired false true true = false := by decide

/- 原文
第二十二条　市、区人民防空主管部门应当根据人民防空工程建设规划，组织编制本级人民防空工程建设年度实施计划草案，经同级发展改革行政管理部门审核，并报同级人民政府审定后，按照国家规定报上级人民防空主管部门批准后实施。
-/

/- 年度实施审批。年度计划须经同级发展改革部门审核、同级政府审定及上级主管部门批准。 -/
def annualPlanApprovalsComplete (review sameLevelDetermination superiorApproval : Bool) : Bool :=
  review && sameLevelDetermination && superiorApproval

theorem annualPlanApprovalsCompletePositiveCase : annualPlanApprovalsComplete true true true = true := by decide

example : annualPlanApprovalsComplete true true true = true := by decide
example : annualPlanApprovalsComplete true true false = false := by decide

/- 原文
第二十三条　建设人民防空工程应当依法取得建设用地使用权。人民防空工程建设用地使用权可以与地表建设用地使用权一并设立，也可以在地下单独设立。
国土等行政管理部门应当按照人民防空工程建设规划的要求，保障人民防空工程及其出入口、相应的地面配套工程所需用地。人民防空指挥工程、公用的人员掩蔽工程和疏散干道以及医疗救护、物资储备等专用工程及其配套的必要出入通道、出入口、孔口、口部伪装房等所需用地，经市人民政府批准后，相关部门可以通过划拨方式取得建设用地使用权；其他人民防空工程的建设用地使用权应当通过出让方式取得。
-/

/- 建设用地权利。条文允许与地表使用权一并设立，也允许地下单独设立。 -/
def landRightModeListed (mode : Nat) : Bool :=
  decide (mode = 1 ∨ mode = 2)

theorem landRightModeListedPositiveCase : landRightModeListed 2 = true := by decide

example : landRightModeListed 2 = true := by decide
example : landRightModeListed 3 = false := by decide

/- 原文
第二十四条　依法由人民防空主管部门或者其他相关部门组织建设的人民防空工程，可以通过公开招标的方式由人民防空主管部门或者其他相关部门与企业事业单位、社会团体和个人以合作方式建设，涉及国家秘密的除外。
市人民政府应当加强对人民防空工程合作建设的监督管理，具体办法由市人民政府制定并向社会公布。
-/

/- 合作建设管理。市政府制定的合作建设具体办法应向社会公布。 -/
def cooperativeRulesPublished (cityFormulated publicDisclosure : Bool) : Bool :=
  cityFormulated && publicDisclosure

theorem cooperativeRulesPublishedPositiveCase : cooperativeRulesPublished true true = true := by decide

example : cooperativeRulesPublished true true = true := by decide
example : cooperativeRulesPublished true false = false := by decide

/- 原文
第二十五条　人民防空工程所有权归属的确定依据《中华人民共和国民法典》和有关法律、法规的规定，适用与建设用地使用权相一致的原则。人民防空工程可以依照有关规定办理产权登记。房地产登记部门应当根据建设工程规划报建和验收文件及其附图，在登记簿和附记栏注明人民防空工程。
权利人对人民防空工程行使权利应当遵守相关法律、法规的规定，不得损坏人民防空工程，不得妨碍平战转换。
-/

/- 登记记载。登记部门应同时在登记簿和附记栏注明相关工程。 -/
def registrationAnnotationComplete (register notes : Bool) : Bool :=
  register && notes

theorem registrationAnnotationCompletePositiveCase : registrationAnnotationComplete true true = true := by decide

example : registrationAnnotationComplete true true = true := by decide
example : registrationAnnotationComplete true false = false := by decide

/- 原文
第二十六条　规划要求新建人民防空工程与相邻在建或者已建地下工程相连通的，建设单位应当按照规划要求连通，相邻地下工程所有权人和其他相关权利人应当提供必要的便利。
新建人民防空工程与相邻地下工程连通，不得危及相邻地下工程建筑结构安全，不得对相邻地下工程所有权人和其他相关权利人权益造成损害。
-/

/- 相邻工程权益。依法实施连通时须保护相邻工程建筑结构及相关权利人权益。 -/
def connectionRespectsNeighborRights (structureSafe rightsPreserved : Bool) : Bool :=
  structureSafe && rightsPreserved

theorem connectionRespectsNeighborRightsPositiveCase : connectionRespectsNeighborRights true true = true := by decide

example : connectionRespectsNeighborRights true true = true := by decide
example : connectionRespectsNeighborRights true false = false := by decide

/- 原文
第二十九条　对一次规划、分期建设的民用建筑项目，应当在各期同步建设相应面积的防空地下室，但是前期多建的防空地下室面积可以在同一项目的后期建设中抵扣。
-/

/- 面积抵扣。同一项目后期可抵扣前期多建的面积。 -/
def earlierSurplusCanOffset (sameProject laterPhase priorSurplus : Bool) : Bool :=
  sameProject && laterPhase && priorSurplus

theorem earlierSurplusCanOffsetPositiveCase : earlierSurplusCanOffset true true true = true := by decide

example : earlierSurplusCanOffset true true true = true := by decide
example : earlierSurplusCanOffset false true true = false := by decide

/- 原文
第三十一条　市人民防空主管部门对符合本规定第三十条规定情形的民用建筑，按照以下规定减免防空地下室易地建设费：
（一）幼儿园、学校教学楼、养老院以及为残疾人修建的生活服务设施等民用建筑，减半收取；
（二）中、小学的校舍安全工程，予以免收；
（三）廉租住房和经济适用住房建设、棚户区改造、旧住宅区整治，予以免收；
（四）临时民用建筑和不增加面积的危房翻新改造商品住宅项目，予以免收；
（五）因遭受水灾、火灾或者其他不可抗拒的灾害造成损坏后按原面积修复的民用建筑，予以免收；
（六）国家、省关于防空地下室易地建设费减免的其他情形。
除前款规定外，市人民防空主管部门不得减免任何单位和个人应缴纳的防空地下室易地建设费。
-/

/- 费用免收。满足第三十条前提的中小学校舍安全工程免收易地建设费。 -/
def schoolSafetyProjectFeeWaived (articleThirtyApplies schoolSafetyProject : Bool) : Bool :=
  articleThirtyApplies && schoolSafetyProject

theorem schoolSafetyProjectFeeWaivedPositiveCase : schoolSafetyProjectFeeWaived true true = true := by decide

example : schoolSafetyProjectFeeWaived true true = true := by decide
example : schoolSafetyProjectFeeWaived false true = false := by decide

/- 原文
第三十九条　在战时或者紧急状态下，人民防空工程由人民防空主管部门统一调配使用，任何单位和个人应当服从，不得阻挠和干涉。
-/

/- 紧急行政调配。紧急状态下由人民防空主管部门统一调配使用。 -/
def emergencyAssignmentAuthority (emergency competentAgency : Bool) : Bool :=
  emergency && competentAgency

theorem emergencyAssignmentAuthorityPositiveCase : emergencyAssignmentAuthority true true = true := by decide

example : emergencyAssignmentAuthority true true = true := by decide
example : emergencyAssignmentAuthority true false = false := by decide

/- 原文
第四十条　人民防空工程的所有权人是人民防空工程平时维护管理责任人。人民防空工程的所有权人委托使用人、物业服务企业或者其他管理人进行维护管理的，其委托的使用人、物业服务企业或者其他管理人是人民防空工程平时维护管理责任人。
政府投资建设的人民防空工程，由组织建设的部门负责维护管理，组织建设的部门可以依法委托专门机构负责维护管理。
-/

/- 政府投资工程养护。政府投资工程由组织建设的部门负责，亦可依法委托专门机构。 -/
def publicMaintenanceAssignmentValid (constructionAgency lawfulSpecialistDelegation : Bool) : Bool :=
  constructionAgency || lawfulSpecialistDelegation

theorem publicMaintenanceAssignmentValidPositiveCase : publicMaintenanceAssignmentValid false true = true := by decide

example : publicMaintenanceAssignmentValid false true = true := by decide
example : publicMaintenanceAssignmentValid false false = false := by decide

/- 原文
第四十三条　人民防空主管部门应当对人民防空工程平时维护管理责任人的维护管理工作提供必要的指导和免费培训，并定期对人民防空工程、设施进行巡查，督促维护管理责任人做好平时的维护管理工作，发现问题的，应当责令相关的维护管理责任人及时整改。
-/

/- 整改程序。巡查发现问题时，主管部门应责令维护管理责任人整改。 -/
def maintenanceCorrectionRequired (inspection problemFound : Bool) : Bool :=
  inspection && problemFound

theorem maintenanceCorrectionRequiredPositiveCase : maintenanceCorrectionRequired true true = true := by decide

example : maintenanceCorrectionRequired true true = true := by decide
example : maintenanceCorrectionRequired true false = false := by decide

/- 原文
第四十四条　人民防空工程及口部围护工程结构外边线外侧三米区域，是人民防空工程和设施的安全保护范围。
人民防空工程位于软土、砂土、溶洞、高含水率等特殊地质地段的，或者在建成后发现存在上述地质状况影响安全使用的，由市人民防空主管部门组织论证并征求规划行政管理部门意见后，可以适当扩大人民防空工程的安全保护范围。
在人民防空工程用地地面投影范围、人民防空工程口部通道以及安全保护范围内修建各类建（构）筑物的，规划行政管理部门在审批时，应当征求人民防空主管部门的意见。
-/

/- 规划审批征求意见。条文所列地点的建构筑物在审批时，规划部门应征求主管部门意见。 -/
def planningOpinionRequired (inCoveredArea planningApproval : Bool) : Bool :=
  inCoveredArea && planningApproval

theorem planningOpinionRequiredPositiveCase : planningOpinionRequired true true = true := by decide

example : planningOpinionRequired true true = true := by decide
example : planningOpinionRequired true false = false := by decide

/- 原文
第四十五条　人民防空工程平时维护管理责任人应当按照下列要求做好防洪排涝工作：
（一）气象部门发布暴雨预警后，应当加强值班和检查，发现险情应当及时处理；
（二）定期组织防汛演练；
（三）汛期应当按照防汛预案的要求运行，并服从防汛指挥机构的调度指令；
（四）执行国家、省、市有关人民防空工程防汛管理的其他规定。
-/

/- 防汛值班。气象部门发布暴雨预警后，维护管理责任人应加强值班及检查。 -/
def rainWarningDutiesMet (enhancedStaffing enhancedInspections : Bool) : Bool :=
  enhancedStaffing && enhancedInspections

theorem rainWarningDutiesMetPositiveCase : rainWarningDutiesMet true true = true := by decide

example : rainWarningDutiesMet true true = true := by decide
example : rainWarningDutiesMet true false = false := by decide

/- 原文
第四十六条　任何单位或者个人不得从事下列行为：
（一）在人民防空工程安全保护范围内进行爆破、采石、取土、伐木、钻探、打桩、穿锚、挖洞等；
（二）向人民防空工程内排放废水、废气或者倾倒废弃物；
（三）毁坏或者擅自占用、堵塞人民防空工程及其出入口、口部管理用房、连接通道；
（四）在人民防空工程内生产或者储存易燃、易爆、剧毒、放射性和腐蚀性等有害物品；
（五）破坏防护门、密闭门等专用设备和供电、通风、给排水系统等人民防空设施；
其他危害人民防空工程和设施安全或者降低防护能力和使用效能的行为。
-/

/- 废弃物管理。向工程内排放废水废气或倾倒废弃物适用明文禁令。 -/
def disposalProhibited (wastewater exhaust dumpedWaste : Bool) : Bool :=
  wastewater || exhaust || dumpedWaste

theorem disposalProhibitedPositiveCase : disposalProhibited false false true = true := by decide

example : disposalProhibited false false true = true := by decide
example : disposalProhibited false false false = false := by decide

/- 原文
第四十九条　市、区人民防空主管部门应当根据城市总体规划，会同科技和信息化等行政管理部门和电信等相关单位编制本级人民防空信息保障体系建设规划，报本级人民政府批准后实施。
前款所称人民防空信息保障体系包括通信保障系统、防空警报系统、指挥信息系统、空情报知系统等。
-/

/- 计划批准。信息保障体系建设规划报本级政府批准后实施。 -/
def informationPlanMayProceed (approved sameLevelGovernment : Bool) : Bool :=
  approved && sameLevelGovernment

theorem informationPlanMayProceedPositiveCase : informationPlanMayProceed true true = true := by decide

example : informationPlanMayProceed true true = true := by decide
example : informationPlanMayProceed true false = false := by decide

/- 原文
第五十条　人民防空主管部门及其委托的专门机构负责同级人民防空信息保障体系的建设和管理工作，建立人民防空信息保障体系安全防护制度，提高人民防空信息保障体系的安全防护能力和水平。
-/

/- 建设管理主体。主管部门及其委托的专门机构属于本条确定的建设管理主体。 -/
def informationAdministrationAssigned (competentAgency delegatedSpecialist : Bool) : Bool :=
  competentAgency || delegatedSpecialist

theorem informationAdministrationAssignedPositiveCase : informationAdministrationAssigned false true = true := by decide

example : informationAdministrationAssigned false true = true := by decide
example : informationAdministrationAssigned false false = false := by decide

/- 原文
第五十六条　人民防空工程平时维护管理责任人违反本规定第四十一条、第四十二条规定，未履行维护管理义务或者维护管理未达到规定要求，由人民防空主管部门责令改正。
-/

/- 维护管理整改。未履行维护管理义务或者维护管理未达要求的，由主管部门责令改正。 -/
def maintenanceViolationTriggersCorrection (performed meetsRequirements : Bool) : Bool :=
  !performed || !meetsRequirements

theorem maintenanceViolationTriggersCorrectionPositiveCase : maintenanceViolationTriggersCorrection true false = true := by decide

example : maintenanceViolationTriggersCorrection true false = true := by decide
example : maintenanceViolationTriggersCorrection true true = false := by decide

/- 原文
第五十七条　人民防空主管部门或者相关行政管理部门及其工作人员有下列行为之一的，由上级行政机关或者有关部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：
（一）违反本规定第十九条规定，人民防空主管部门未对群众防空组织的组建和开展活动提供指导和支持，或者未组织开展各种训练和综合演练的；
（二）违反本规定第三十条第三款规定，人民防空主管部门未按规定使用防空地下室易地建设费的；
（三）违反本规定第三十一条第二款规定，人民防空主管部门减免防空地下室易地建设费的；
（四）违反本规定第三十二条第二款规定，规划行政管理部门对未经人民防空主管部门审核的民用建筑的新建、扩建或者涉及人民防空工程的改建核发建设工程规划许可证的；
（五）违反本规定第三十四条第二款规定，建设行政管理部门对人民防空工程施工图设计文件未经审查或者审查不合格的建设项目核发建筑工程施工许可证的；
（六）违反本规定第三十六条第二款规定，人民防空主管部门未在规定期限内出具人民防空工程专项验收备案证明的；
（七）违反本规定第四十三条规定，人民防空主管部门未对人民防空工程、设施的平时维护管理进行定期巡查的；
其他违反本规定的行为。
-/

/- 行政责任。未在规定期限出具专项验收备案证明的，由上级行政机关或有关部门责令改正并通报批评。 -/
def lateFilingTriggersCorrection (certificateRequired providedOnTime : Bool) : Bool :=
  certificateRequired && !providedOnTime

theorem lateFilingTriggersCorrectionPositiveCase : lateFilingTriggersCorrection true false = true := by decide

example : lateFilingTriggersCorrection true false = true := by decide
example : lateFilingTriggersCorrection true true = false := by decide

/- 原文
第五十八条　本规定中下列用语的含义：
（一）人民防空工程：指为保障战时人员与物资掩蔽、医疗救护、人民防空指挥等单独修建的地下防护建筑及其附属设施和结合地面民用建筑修建的防空地下室。
（二）专业装备器材：指有关部门或者单位为履行日常职能所需的专用装备器材，如消防装备器材、医疗救援装备器材、警用装备器材、抗洪装备器材、工程装备器材等。
（三）防空疏散：指在发生空袭时，为了避免和减少损失采取的人员转移和物资搬迁行动，主要包括城市人口疏散和重要物资疏散。
（四）民用建筑：指除工业生产厂房及生产性配套设施外的居住建筑、国家机关办公建筑和商业、服务业、教育、卫生等其他公共建筑。
（五）基础埋置深度：指从室外设计地面至基础底面的垂直距离。
-/

/- 民用建筑定义。条文明列居住、机关办公及商业等公共建筑，并排除工业生产厂房和生产性配套设施。 -/
def statutoryCivilBuilding (listedBuilding industrialProductionFacility : Bool) : Bool :=
  listedBuilding && !industrialProductionFacility

theorem statutoryCivilBuildingPositiveCase : statutoryCivilBuilding true false = true := by decide

example : statutoryCivilBuilding true false = true := by decide
example : statutoryCivilBuilding true true = false := by decide

/- 原文
第五十九条　本规定自2014年2月1日起施行。
-/

/- 施行日。日期按年月日顺序编码，起点为2014年2月1日，前一日未到原文施行日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def originalCommencementReached (date : Nat) : Bool :=
  decide (20140201 ≤ date)

theorem originalCommencementReachedPositiveCase : originalCommencementReached 20140201 = true := by decide

example : originalCommencementReached 20140201 = true := by decide
example : originalCommencementReached 20140131 = false := by decide

end LocalLaw.«广东省».«广州市».«广州市人民防空管理规定»


/- 《广州市人民防空管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2021-10-20
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
-/

namespace LocalLaw.«广东省».«广州市».«广州市人民防空管理规定».Extra27

/- 原文
第二十七条　民用建筑的新建、扩建以及涉及人民防空工程的改建，应当按照以下规定同步配套修建防空地下室：
（一）十层以上或者基础埋置深度三米以上的民用建筑，应当按照不低于地面首层建筑面积修建防空地下室；
（二）除第（一）项规定以外的其他民用建筑，地面建筑总面积在两千平方米以上的，应当按照地面总建筑面积的百分之五修建防空地下室。
开发区、工业园区、保税区等各类经济功能区和重要经济目标区内除前款第（一）项规定以外的民用建筑，且属于相同建设单位的，可以按照一次性规划地面总建筑面积的百分之五集中修建防空地下室。
民用建筑防空地下室应当按照国家、省、市规定的标准同步修建。
-/

/- 民用建设项目行政责任节选。民用建筑新改扩建属规定适用项目时，须同步配套建设并符合国家省市标准。 -/
def civilBuildingCompanionFacilityCompliance (coveredCivilConstruction applicableConstructionDuty companionFacilityBuiltConcurrently followsNationalProvincialAndMunicipalStandards : Bool) : Bool :=
  !(coveredCivilConstruction && applicableConstructionDuty) || (companionFacilityBuiltConcurrently && followsNationalProvincialAndMunicipalStandards)
theorem civilBuildingCompanionFacilityComplianceRequired (companionFacilityBuiltConcurrently followsNationalProvincialAndMunicipalStandards : Bool) :
    civilBuildingCompanionFacilityCompliance true true companionFacilityBuiltConcurrently followsNationalProvincialAndMunicipalStandards = true ↔ companionFacilityBuiltConcurrently = true ∧ followsNationalProvincialAndMunicipalStandards = true := by
  simp [civilBuildingCompanionFacilityCompliance, Bool.and_eq_true]
example : civilBuildingCompanionFacilityCompliance true true true true = true := by decide
example : civilBuildingCompanionFacilityCompliance true true false true = false := by decide

/- 原文
第二十八条　地下交通干线、地下过街隧道和地下管线综合管沟等地下空间应当按照人民防空的有关规定和要求设防。其他单建式地下空间，按照人民防空工程规范标准修建的面积比例不得低于总建筑面积的百分之五十。
-/

/- 地下空间项目行政责任节选。地下交通干线、过街隧道、地下综合管沟及相关单建空间均需按对应的法定要求审查合规。 -/
def undergroundSpaceRegulatoryCompliance (coveredUndergroundSpace followsApplicableCivilDefenseRequirements : Bool) : Bool :=
  !(coveredUndergroundSpace) || (followsApplicableCivilDefenseRequirements)
theorem undergroundSpaceRegulatoryComplianceRequired (followsApplicableCivilDefenseRequirements : Bool) :
    undergroundSpaceRegulatoryCompliance true followsApplicableCivilDefenseRequirements = true ↔ followsApplicableCivilDefenseRequirements = true := by
  simp [undergroundSpaceRegulatoryCompliance]
example : undergroundSpaceRegulatoryCompliance true true = true := by decide
example : undergroundSpaceRegulatoryCompliance true false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市人民防空管理规定».Extra27
