import Std

/- 《鄂尔多斯市危险化学品安全管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市危险化学品安全管理条例»

/- 原文
第一条　为了加强危险化学品安全管理，预防和减少危险化学品事故，保障危险化学品领域安全发展，保护人民群众生命财产安全，保护环境，依照《中华人民共和国安全生产法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 制定目的中的保护目标。立法目的包括保护人民群众生命财产安全及保护环境。 -/
def protectivePurposes (protectsLifeAndProperty protectsEnvironment : Bool) : Bool :=
  protectsLifeAndProperty && protectsEnvironment

theorem protectivePurposes_iff (protectsLifeAndProperty protectsEnvironment : Bool) :
    protectivePurposes protectsLifeAndProperty protectsEnvironment = true ↔ protectsLifeAndProperty = true ∧ protectsEnvironment = true := by
  simp [protectivePurposes, Bool.and_eq_true]

example : protectivePurposes true true = true := by decide
example : protectivePurposes true false = false := by decide

/- 原文
第三条　危险化学品安全管理工作应当以人为本，坚持人民至上、生命至上，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
危险化学品安全管理工作坚持管行业必须管安全、管业务必须管安全、管生产经营必须管安全，强化危险化学品生产、储存、使用、经营、运输和废弃处置单位（以下统称危险化学品单位）的安全生产主体责任与政府监督管理责任。
-/

/- 工作原则。管理工作坚持人民至上、生命至上。 -/
def peopleAndLifePrinciples (prioritizesPeople prioritizesLife : Bool) : Bool :=
  prioritizesPeople && prioritizesLife

theorem peopleAndLifePrinciples_iff (prioritizesPeople prioritizesLife : Bool) :
    peopleAndLifePrinciples prioritizesPeople prioritizesLife = true ↔ prioritizesPeople = true ∧ prioritizesLife = true := by
  simp [peopleAndLifePrinciples, Bool.and_eq_true]

example : peopleAndLifePrinciples true true = true := by decide
example : peopleAndLifePrinciples true false = false := by decide

/- 原文
第四条　市、旗区人民政府应当加强对危险化学品安全管理工作的领导，协调解决重大问题，将危险化学品安全管理所需经费列入本级财政预算。
经济技术开发区（园区）管理机构负责园区内危险化学品安全监督管理工作。
苏木乡镇人民政府、街道办事处应当按照职责，加强对本辖区内危险化学品安全生产的监督检查，协助市、旗区人民政府及其有关部门依法履行安全监督管理职责。
-/

/- 市、旗区人民政府职责。依法落实领导、重大问题协调和本级财政预算安排。 -/
def localGovernmentDuties (leads coordinatesMajorIssues fundsFromOwnBudget : Bool) : Bool :=
  leads && coordinatesMajorIssues && fundsFromOwnBudget

theorem localGovernmentDuties_iff (leads coordinatesMajorIssues fundsFromOwnBudget : Bool) :
    localGovernmentDuties leads coordinatesMajorIssues fundsFromOwnBudget = true ↔ leads = true ∧ coordinatesMajorIssues = true ∧ fundsFromOwnBudget = true := by
  simp [localGovernmentDuties, Bool.and_eq_true, and_assoc]

example : localGovernmentDuties true true true = true := by decide
example : localGovernmentDuties true true false = false := by decide

/- 原文
第七条　负有危险化学品安全监督管理职责的部门，应当把本部门负责监督管理的危险化学品单位其他配套和附属设施纳入安全监管范围。其他有关部门应当把本部门主管行业领域的生产经营单位涉及危险化学品的配套和附属设施等纳入安全监管范围。
-/

/- 配套和附属设施监管管辖。负有专门监督管理职责的部门负责其监管单位的配套和附属设施，其他有关部门负责主管行业领域内涉及条例监管事项的配套和附属设施。 -/
def associatedFacilitiesWithinScope
    (specializedDepartment assignedUnit sectorUnit relevantFacility : Bool) : Bool :=
  if specializedDepartment then assignedUnit else sectorUnit && relevantFacility

theorem associatedFacilitiesWithinScope_iff
    (specializedDepartment assignedUnit sectorUnit relevantFacility : Bool) :
    associatedFacilitiesWithinScope specializedDepartment assignedUnit sectorUnit relevantFacility = true ↔
      (specializedDepartment = true ∧ assignedUnit = true) ∨
        (specializedDepartment = false ∧ sectorUnit = true ∧ relevantFacility = true) := by
  cases specializedDepartment <;> simp [associatedFacilitiesWithinScope, Bool.and_eq_true]

example : associatedFacilitiesWithinScope true true false false = true := by decide
example : associatedFacilitiesWithinScope false false true true = true := by decide
example : associatedFacilitiesWithinScope false true true false = false := by decide

/- 原文
第八条　危险化学品单位是危险化学品安全生产的责任主体。
危险化学品单位的主要负责人是本单位危险化学品安全生产第一责任人，对危险化学品安全生产工作负全面领导责任；分管安全生产的负责人对危险化学品安全生产工作负综合管理领导责任；其他负责人对分管范围内的危险化学品安全生产工作负直接领导责任。
-/

/- 领导职责。主要负责人负全面领导责任，分管安全生产的负责人负综合管理领导责任，其他负责人负分管范围内的直接领导责任。 -/
def leadershipResponsibilities (headHasOverallResponsibility safetyLeadHasManagementResponsibility otherLeadsHaveDirectResponsibility : Bool) : Bool :=
  headHasOverallResponsibility && safetyLeadHasManagementResponsibility && otherLeadsHaveDirectResponsibility

theorem leadershipResponsibilities_iff (headHasOverallResponsibility safetyLeadHasManagementResponsibility otherLeadsHaveDirectResponsibility : Bool) :
    leadershipResponsibilities headHasOverallResponsibility safetyLeadHasManagementResponsibility otherLeadsHaveDirectResponsibility = true ↔ headHasOverallResponsibility = true ∧ safetyLeadHasManagementResponsibility = true ∧ otherLeadsHaveDirectResponsibility = true := by
  simp [leadershipResponsibilities, Bool.and_eq_true, and_assoc]

example : leadershipResponsibilities true true true = true := by decide
example : leadershipResponsibilities true true false = false := by decide

/- 原文
第十条　新闻、出版、广播、电视、报刊、网络等单位应当开展危险化学品安全生产公益性宣传教育。
-/

/- 公益性宣传教育。新闻、出版、广播、电视、报刊、网络等单位应当开展公益性宣传教育。 -/
def publicInterestEducation (educates servesPublicInterest : Bool) : Bool :=
  educates && servesPublicInterest

theorem publicInterestEducation_iff (educates servesPublicInterest : Bool) :
    publicInterestEducation educates servesPublicInterest = true ↔ educates = true ∧ servesPublicInterest = true := by
  simp [publicInterestEducation, Bool.and_eq_true]

example : publicInterestEducation true true = true := by decide
example : publicInterestEducation true false = false := by decide

/- 原文
第四十三条　市、旗区人民政府应当支持并督促负有危险化学品安全监督管理职责的部门依法履行职责，建立危险化学品安全管理部门联席会议制度，及时协调、解决危险化学品安全管理的重大问题。
-/

/- 政府协调和督促。市、旗区人民政府支持并督促有关部门依法履职，建立部门联席会议制度，及时协调解决重大问题。 -/
def oversightCoordination (supportsDepartments urgesLawfulPerformance establishesJointMeetings coordinatesMajorIssuesPromptly : Bool) : Bool :=
  supportsDepartments && urgesLawfulPerformance && establishesJointMeetings && coordinatesMajorIssuesPromptly

theorem oversightCoordination_iff (supportsDepartments urgesLawfulPerformance establishesJointMeetings coordinatesMajorIssuesPromptly : Bool) :
    oversightCoordination supportsDepartments urgesLawfulPerformance establishesJointMeetings coordinatesMajorIssuesPromptly = true ↔ supportsDepartments = true ∧ urgesLawfulPerformance = true ∧ establishesJointMeetings = true ∧ coordinatesMajorIssuesPromptly = true := by
  simp [oversightCoordination, Bool.and_eq_true, and_assoc]

example : oversightCoordination true true true true = true := by decide
example : oversightCoordination true true true false = false := by decide

/- 原文
第四十四条　市、旗区人民政府应当完善安全生产约谈制度，对本行政区域内发生较大以上危险化学品生产安全事故或者危险化学品安全生产工作不力的本级人民政府有关部门、下级人民政府以及有关生产经营单位主要负责人进行约谈。
-/

/- 约谈触发条件。本行政区域内发生较大以上事故或相关安全生产工作不力时，市、旗区人民政府应对规定范围内的主要负责人进行约谈。 -/
def administrativeInterview (withinJurisdiction coveredPrincipal qualifyingIncident weakPerformance : Bool) : Bool :=
  withinJurisdiction && coveredPrincipal && (qualifyingIncident || weakPerformance)

theorem administrativeInterview_iff (withinJurisdiction coveredPrincipal qualifyingIncident weakPerformance : Bool) :
    administrativeInterview withinJurisdiction coveredPrincipal qualifyingIncident weakPerformance = true ↔
      withinJurisdiction = true ∧ coveredPrincipal = true ∧
        (qualifyingIncident = true ∨ weakPerformance = true) := by
  simp [administrativeInterview, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : administrativeInterview true true false true = true := by decide
example : administrativeInterview true true true false = true := by decide
example : administrativeInterview false true true true = false := by decide
example : administrativeInterview true true false false = false := by decide

/- 原文
第五十条　市人民政府应急管理、教育体育、工业和信息化、人力资源和社会保障等部门应当建立满足本市危险化学品安全生产需要的人才培养机制。
-/

/- 人才培养部门。市人民政府应急管理、教育体育、工业和信息化、人力资源和社会保障等部门应当建立人才培养机制。 -/
inductive TrainingDepartment where
  | emergencyManagement | educationAndSports | industryAndIT | humanResourcesAndSocialSecurity | other
  deriving DecidableEq

def explicitlyNamedForTraining : TrainingDepartment → Bool
  | .emergencyManagement | .educationAndSports | .industryAndIT | .humanResourcesAndSocialSecurity => true
  | .other => false

theorem namedTrainingDepartments (department : TrainingDepartment) :
    explicitlyNamedForTraining department = true ↔ department ≠ .other := by
  cases department <;> decide

example : explicitlyNamedForTraining .educationAndSports = true := by decide
example : explicitlyNamedForTraining .other = false := by decide

/- 原文
第五十一条　负有危险化学品安全监督管理职责的部门应当建立危险化学品违法行为举报奖励制度，公开举报电话、通信地址或者电子邮箱，接受社会公众的举报和监督，举报属实的应当给予奖励。
任何单位或者个人发现违法行为，有权向负有危险化学品安全监督管理职责的部门举报。
-/

/- 举报渠道公开与属实举报奖励。负有监督管理职责的部门公开至少一种列明的联系渠道，并奖励属实的举报。 -/
def publicReportChannel (phone address email : Bool) : Bool :=
  phone || address || email

def reportRewardRequired (responsibleDepartment substantiatedReport : Bool) : Bool :=
  responsibleDepartment && substantiatedReport

theorem reportReward_iff (responsibleDepartment substantiatedReport : Bool) :
    reportRewardRequired responsibleDepartment substantiatedReport = true ↔
      responsibleDepartment = true ∧ substantiatedReport = true := by
  simp [reportRewardRequired, Bool.and_eq_true]

example : publicReportChannel false false true = true := by decide
example : publicReportChannel false false false = false := by decide
example : reportRewardRequired true true = true := by decide
example : reportRewardRequired true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市危险化学品安全管理条例»


/- 《鄂尔多斯市危险化学品安全管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市危险化学品安全管理条例».Extra5

/- 原文
第五条　市、旗区人民政府应急管理部门负责危险化学品安全监督管理的综合工作，履行下列职责：
（一）负责化工、化学制药生产经营单位安全监督管理；
（二）对新建、改建、扩建生产、储存危险化学品（包括危险化学品长输管道）的建设项目进行安全条件审查；
（三）核发危险化学品安全生产许可证、危险化学品安全使用许可证和危险化学品经营许可证；
（四）负责危险化学品登记工作；
（五）指导非药品类易制毒化学品生产经营监督管理工作；
（六）建立危险化学品安全生产应急管理机制，规划建设危险化学品专业救援力量；
（七）法律、法规规定的其他职责。
-/

/- 登记职责。市、旗区人民政府应急管理部门承担登记职责。 -/
def handlesRegistration (isCityOrBannerDistrict isEmergencyManagement : Bool) : Bool :=
  isCityOrBannerDistrict && isEmergencyManagement

theorem handlesRegistration_requires_isCityOrBannerDistrict (isEmergencyManagement : Bool) : handlesRegistration false isEmergencyManagement = false := by
  rfl

example : handlesRegistration true true = true := by decide
example : handlesRegistration false true = false := by decide

/- 原文
第六条　市、旗区人民政府相关部门在危险化学品安全监督管理工作中应当履行下列职责：
（一）公安机关负责危险化学品的公共安全管理，管控剧毒、易制爆危险化学品的流向，核发剧毒化学品购买许可证、剧毒化学品道路运输通行证，并负责危险化学品运输车辆的道路交通安全管理；
（二）市场监督管理部门负责危险化学品特种设备的安全监督管理，负责危险化学品及其包装物、容器（不包括储存危险化学品的固定式大型储罐）生产企业的工业产品生产许可证监督管理；
（三）生态环境主管部门负责废弃危险化学品处置的监督管理。依照职责分工调查危险化学品环境污染事故和生态破坏事件，负责危险化学品事故现场的应急环境监测；
（四）交通运输主管部门负责危险化学品道路运输活动安全监督管理，负责危险化学品道路运输许可以及运输工具的安全监督管理，负责危险化学品道路运输企业驾驶人员、押运人员的资格认定。铁路主管部门负责危险化学品铁路运输及其运输工具的安全监督管理。民用航空主管部门负责危险化学品航空运输以及航空运输企业及其运输工具的安全监督管理；
（五）卫生健康主管部门负责危险化学品单位从业人员的职业健康监督管理，负责医疗卫生机构危险化学品使用、储存的安全监督管理，负责组织、协调危险化学品事故受伤人员的医疗救援工作；
（六）自然资源主管部门负责将危险化学品建设项目以及化工园区、储存危险化学品的专门区域和周边安全控制距离等有关内容纳入国土空间规划；
（七）工业和信息化主管部门负责落实危险化学品生产、储存的行业规划、布局，绿色氢氨醇产业园区规划布局，指导重点区域、重点产业、重点企业的运行和协调，负责化工园区认定相关工作，推动落后工艺、产能退出；
（八）住房和城乡建设主管部门负责新建、改建、扩建和拆除生产、储存危险化学品的建设项目土木工程、建筑工程、线路管道、设备安装和装修工程的安全生产监督管理，负责危险化学品建设项目消防设计审查、消防验收工作；
（九）能源主管部门负责石油天然气长输管道（不包含城镇燃气管道和油气田集输管网、炼油、化工企业厂区内管道）安全生产监督管理，监督管道企业落实安全生产责任制，负责制定和实施绿氢产业发展规划和产业政策措施，负责可再生能源制氢、绿氢长输管道、绿氢加氢站建设项目核准或者备案，负责绿氢长输管道保护工作；
（十）发展改革部门按照权限负责危险化学品生产、储存建设项目的审批、核准和备案；
（十一）人力资源和社会保障主管部门负责职业培训机构化学实验室等涉及危险化学品使用的安全监督管理；
（十二）邮政管理部门负责寄递危险化学品的邮政、快递企业的监督管理；
（十三）海关负责危险化学品进出境监督管理工作，依法对进出境危险化学品及其包装实施合格评定。
教育体育、科学技术、农牧、商务、文化和旅游、林业和草原、水行政等部门应当按照各自职责做好危险化学品的安全监督管理工作。
相关安全监督管理职责未明确部门时，由市、旗区人民政府安全生产委员会提出意见，报本级人民政府批准后确定监督管理部门。
-/

/- 职责未明确部门的确定程序。职责未明确时，由本级安全生产委员会提出意见，经本级人民政府批准确定部门。 -/
def mayDesignateRegulator (responsibilityUnassigned committeeProposed governmentApproved : Bool) : Bool :=
  responsibilityUnassigned && committeeProposed && governmentApproved

theorem mayDesignateRegulator_requires_responsibilityUnassigned (committeeProposed governmentApproved : Bool) : mayDesignateRegulator false committeeProposed governmentApproved = false := by
  rfl

example : mayDesignateRegulator true true true = true := by decide
example : mayDesignateRegulator false true true = false := by decide

/- 原文
第九条　鼓励危险化学品单位按照新的国家标准或者行业标准更新、改造涉及危险化学品的工艺、技术、设备、设施。
对在危险化学品安全管理工作中取得显著成绩的单位和个人给予奖励。
-/

/- 安全管理奖励。安全管理工作中成绩显著的单位或个人获得奖励。 -/
def earnsManagementAward (unitOrIndividual notableSafetyManagementAchievement : Bool) : Bool :=
  unitOrIndividual && notableSafetyManagementAchievement

theorem earnsManagementAward_requires_unitOrIndividual (notableSafetyManagementAchievement : Bool) : earnsManagementAward false notableSafetyManagementAchievement = false := by
  rfl

example : earnsManagementAward true true = true := by decide
example : earnsManagementAward false true = false := by decide

/- 原文
第十二条　新建、扩建危险化学品生产建设项目应当进入化工园区，电解制氢等可再生能源类和为其他行业配套的危险化学品建设项目除外。
-/

/- 园区准入及法定例外。新建或扩建生产建设项目原则上入园，本条列明的例外排除该要求。 -/
def mustEnterIndustrialPark (newOrExpandedProductionProject outsideStatutoryExceptions : Bool) : Bool :=
  newOrExpandedProductionProject && outsideStatutoryExceptions

theorem mustEnterIndustrialPark_requires_newOrExpandedProductionProject (outsideStatutoryExceptions : Bool) : mustEnterIndustrialPark false outsideStatutoryExceptions = false := by
  rfl

example : mustEnterIndustrialPark true true = true := by decide
example : mustEnterIndustrialPark false true = false := by decide

/- 原文
第十三条　市人民政府应急管理部门会同工业和信息化、发展改革、自然资源、交通运输、生态环境、市场监督管理等有关部门和公安机关编制本行政区域内危险化学品禁止、限制和控制目录，经市人民政府批准后向社会公布。
化工园区应当制定符合园区产业定位，适应区域特点、地方实际的危险化学品禁止、限制和控制目录。
-/

/- 市级目录公布程序。市应急管理部门会同有关部门编制目录，市政府批准后向社会公布。 -/
def mayPublishCityDirectory (jointlyPreparedByCityDepartments approvedByCityGovernment : Bool) : Bool :=
  jointlyPreparedByCityDepartments && approvedByCityGovernment

theorem mayPublishCityDirectory_requires_jointlyPreparedByCityDepartments (approvedByCityGovernment : Bool) : mayPublishCityDirectory false approvedByCityGovernment = false := by
  rfl

example : mayPublishCityDirectory true true = true := by decide
example : mayPublishCityDirectory false true = false := by decide

/- 原文
第十六条　危险化学品单位应当将安全风险分级管控和隐患排查治理双重预防机制融入安全生产标准化机制，定期评估管理体系运行情况：
（一）落实全过程安全风险管理制度，对装置工艺开发、规划设计、装置开车与停车、生产运行、检修与维修、变更、废弃处置、应急管理等全生命周期和作业过程实施安全风险管理；
（二）落实安全风险分级管控制度，选择适用的危害辨识和风险评估方法，对辨识出的危害进行风险分级，制定管控措施；
（三）落实安全风险隐患排查治理制度，定期检查安全风险管控情况，排查治理生产安全事故隐患；
（四）落实生产安全事故隐患治理报送制度，对排查出的重大事故隐患应当立即向负有危险化学品安全监督管理职责的部门报告，并按要求报送重大事故隐患产生原因、危害程度、风险评估结果和治理方案。
-/

/- 重大事故隐患报告。排查出重大事故隐患时立即向主管部门报告。 -/
def requiresImmediateHazardReporting (isRegulatedEntity identifiedMajorIncidentHazard : Bool) : Bool :=
  isRegulatedEntity && identifiedMajorIncidentHazard

theorem requiresImmediateHazardReporting_requires_isRegulatedEntity (identifiedMajorIncidentHazard : Bool) : requiresImmediateHazardReporting false identifiedMajorIncidentHazard = false := by
  rfl

example : requiresImmediateHazardReporting true true = true := by decide
example : requiresImmediateHazardReporting false true = false := by decide

/- 原文
第二十条　危险化学品生产、储存单位应当设置符合国家标准、行业标准规定的自动化仪表系统，实现自动控制和安全控制。
-/

/- 自动化仪表制度适用主体。生产或储存单位负有符合国家标准、行业标准的仪表系统设置义务。 -/
def owesStandardsCompliantSystem (isProducer isStorageEntity : Bool) : Bool :=
  isProducer || isStorageEntity

theorem owesStandardsCompliantSystem_follows_from_isProducer (isStorageEntity : Bool) : owesStandardsCompliantSystem true isStorageEntity = true := by
  rfl

example : owesStandardsCompliantSystem true false = true := by decide
example : owesStandardsCompliantSystem false false = false := by decide

/- 原文
第二十三条　危险化学品单位应当制定生产运行阶段的装置开停车、非计划检维修、操作参数异常、非正常操作或者设备设施故障以及其他存在能量意外释放风险情况等异常工况的处置程序，岗位操作人员应当经过异常工况识别与处置能力培训、异常工况处置演练，建立完善岗位操作人员紧急停车、人员撤离等授权机制。
-/

/- 岗位培训和演练义务。相关单位的岗位操作人员应接受异常工况能力培训和处置演练。 -/
def requiresOperatorTrainingAndDrill (isRegulatedEntity isPostOperator : Bool) : Bool :=
  isRegulatedEntity && isPostOperator

theorem requiresOperatorTrainingAndDrill_requires_isRegulatedEntity (isPostOperator : Bool) : requiresOperatorTrainingAndDrill false isPostOperator = false := by
  rfl

example : requiresOperatorTrainingAndDrill true true = true := by decide
example : requiresOperatorTrainingAndDrill false true = false := by decide

/- 原文
第二十四条　危险化学品单位应当加强设备设施管理：
（一）建立设备完好性管理制度，明确设备设计、采购、安装、运行维护、检验和测试、预防性维护、缺陷管理、泄漏管理、数据库管理等要求；
（二）建立设备设施检修维修规程、巡回检查制度和预防性维护管理程序，对设备设施缺陷的辨识、分析、报告、处理进行管理，对泄漏检测、报告、处理、消除实施管理；
（三）建立设备设施数据库，将设备全生命周期管理的相关文件、档案、信息、数据等纳入数据库集中管理。
-/

/- 设备档案集中管理。相关单位应建立设备设施数据库并集中管理全生命周期相关档案。 -/
def satisfiesEquipmentRecordsDuty (hasEquipmentDatabase centralizesLifecycleRecords : Bool) : Bool :=
  hasEquipmentDatabase && centralizesLifecycleRecords

theorem satisfiesEquipmentRecordsDuty_requires_hasEquipmentDatabase (centralizesLifecycleRecords : Bool) : satisfiesEquipmentRecordsDuty false centralizesLifecycleRecords = false := by
  rfl

example : satisfiesEquipmentRecordsDuty true true = true := by decide
example : satisfiesEquipmentRecordsDuty false true = false := by decide

/- 原文
第二十五条　危险化学品生产、储存单位应当采取下列措施，防止危险化学品泄漏：
（一）定期对生产、储存危险化学品的易泄漏部位进行检测，岗位操作人员巡检、排查，及时维修或者更换存在安全隐患的设备；
（二）对维修或者更换后的设备进行防泄漏检验；
（三）可能发生严重泄漏的设备应当安装能及时切断泄漏源的防护装置；
（四）不得在毒性程度极度危害介质的设备、管线上带压作业；
（五）不得在易燃易爆、高压蒸汽等管线上进行带压密封和带压开孔作业。
-/

/- 检验义务触发条件。生产、储存单位维修或更换设备后须进行防泄漏检验。 -/
def requiresPostWorkInspection (isProducerOrStorageEntity equipmentRepairedOrReplaced : Bool) : Bool :=
  isProducerOrStorageEntity && equipmentRepairedOrReplaced

theorem requiresPostWorkInspection_requires_isProducerOrStorageEntity (equipmentRepairedOrReplaced : Bool) : requiresPostWorkInspection false equipmentRepairedOrReplaced = false := by
  rfl

example : requiresPostWorkInspection true true = true := by decide
example : requiresPostWorkInspection false true = false := by decide

/- 原文
第二十六条　涉及重点监管的危险化学品、重点监管的危险化工工艺、危险化学品重大危险源的危险化学品单位应当设置控制、报警、联锁安全仪表系统：
（一）根据安全仪表系统功能性和完整性要求，按照安全技术文件设计和实现安全仪表功能，制定安装调试和联合确认计划、维护计划和规程；
（二）制定过程报警管理制度，加强基本过程控制系统的维护和管理，保证自动控制的投用率，设计和设置有毒有害与可燃气体检测报警系统。
-/

/- 安全仪表设置义务适用类别。涉及三类重点监管对象中任一类的单位承担设置义务。 -/
def subjectToSystemRequirement (priorityRegulatedSubstance priorityRegulatedProcess majorHazardSource : Bool) : Bool :=
  priorityRegulatedSubstance || priorityRegulatedProcess || majorHazardSource

theorem subjectToSystemRequirement_follows_from_priorityRegulatedSubstance (priorityRegulatedProcess majorHazardSource : Bool) : subjectToSystemRequirement true priorityRegulatedProcess majorHazardSource = true := by
  rfl

example : subjectToSystemRequirement true false false = true := by decide
example : subjectToSystemRequirement false false false = false := by decide

/- 原文
第二十八条　危险化学品单位应当建立承包商安全管理制度：
（一）实施承包商资质管理，明确承包商安全管理部门、承包商管理流程、承包商选择、安全协议、入厂（场）管理、教育培训、开工准备、施工安全、考核评价等要求；
（二）将承包商纳入本单位安全管理，强化作业现场和作业活动安全监督检查；
（三）未对检维修人员进行安全告知、技术交底，未经培训或者培训不合格的，禁止检维修作业；
（四）建立危险化学品单位负责人对承包商的包保责任制，签订责任状，考核包保责任落实情况并强化履职考核。
-/

/- 承包检维修准入。安全告知、技术交底和培训合格均为本条准入条件。 -/
def meetsContractorEntryConditions (safetyNotice technicalBriefing trained passed : Bool) : Bool :=
  safetyNotice && technicalBriefing && trained && passed

theorem meetsContractorEntryConditions_requires_safetyNotice (technicalBriefing trained passed : Bool) : meetsContractorEntryConditions false technicalBriefing trained passed = false := by
  rfl

example : meetsContractorEntryConditions true true true true = true := by decide
example : meetsContractorEntryConditions true true true false = false := by decide

/- 原文
第三十条　危险化学品单位生产、采购的危险特性尚未确定的化学品，应当将其样品送至有关鉴定机构进行物理危险性、毒性和环境危害性鉴定。经鉴定属于危险化学品的，应当采取以下措施：
（一）将鉴定结果报送危险化学品登记机构和属地负有危险化学品安全监督管理职责的部门；
（二）按照危险化学品安全管理的法律、法规和国家标准、行业标准的规定管理该化学品。
-/

/- 鉴定结果双重报送。鉴定属于危险化学品的，结果报送登记机构和属地主管部门。 -/
def completesDeterminationReporting (reportedToRegistry reportedToLocalRegulator : Bool) : Bool :=
  reportedToRegistry && reportedToLocalRegulator

theorem completesDeterminationReporting_requires_reportedToRegistry (reportedToLocalRegulator : Bool) : completesDeterminationReporting false reportedToLocalRegulator = false := by
  rfl

example : completesDeterminationReporting true true = true := by decide
example : completesDeterminationReporting false true = false := by decide

/- 原文
第三十一条　危险化学品应当储存在专用仓库、专用场地或者专用储存室，并按照国家标准、行业标准规定的储存方法、储存数量和安全距离，实行分类、分隔储存。
危险化学品专用仓库、专用场地或者专用储存室应当符合法律、法规和国家标准、行业标准的安全、消防要求，设置明显标志，专人管理。危险化学品出入库应当核查登记，并定期检查核对。
剧毒化学品应当在专用仓库、专用场地或者专用储存室内单独存放，严格执行双人领取、双人使用、双人双锁、双人保管、双账本管理制度。
大型油气存储基地应当配备气体检测、紧急切断、视频监控、雷电预警等系统和安全风险智能化管控平台。中小油气储存单位应当配备气体检测、紧急切断和视频监控系统。
-/

/- 出入库登记及定期核对。出入库应核查登记并定期检查核对。 -/
def satisfiesInventoryRecordDuty (checksAndRegistersMovements reconcilesPeriodically : Bool) : Bool :=
  checksAndRegistersMovements && reconcilesPeriodically

theorem satisfiesInventoryRecordDuty_requires_checksAndRegistersMovements (reconcilesPeriodically : Bool) : satisfiesInventoryRecordDuty false reconcilesPeriodically = false := by
  rfl

example : satisfiesInventoryRecordDuty true true = true := by decide
example : satisfiesInventoryRecordDuty false true = false := by decide

/- 原文
第三十二条　任何单位和个人不得向未经依法许可从事危险化学品生产、经营活动的企业采购危险化学品，不得经营无化学品安全技术说明书和化学品安全标签的危险化学品，不得擅自更改化学品安全技术说明书和化学品安全标签。
-/

/- 许可采购及经营文件。采购须从依法获许可的生产经营企业进行，经营须具安全技术说明书和安全标签，禁止擅改该等文件。 -/
def meetsSourcingAndDocumentRules (licensedSupplier safetyDataSheet safetyLabel unauthorizedEdit : Bool) : Bool :=
  licensedSupplier && safetyDataSheet && safetyLabel && !unauthorizedEdit

theorem meetsSourcingAndDocumentRules_on_satisfied_conditions : meetsSourcingAndDocumentRules true true true false = true := by decide

example : meetsSourcingAndDocumentRules true true true false = true := by decide
example : meetsSourcingAndDocumentRules true true true true = false := by decide

/- 原文
第三十三条　危险化学品运输应当执行法律、法规有关危险货物运输的规定和国家标准、行业标准。
危险化学品运输单位应当依法取得危险货物运输许可资质，驾驶人员、装卸管理人员和押运人员应当经交通运输主管部门考试合格，并取得从业资格。
-/

/- 运输单位和指定人员资质。运输单位取得运输资质，驾驶、装卸管理和押运人员经考试合格并取得从业资格。 -/
def meetsTransportQualificationRules (licensedCarrier designatedPersonnelPassedExam designatedPersonnelQualified : Bool) : Bool :=
  licensedCarrier && designatedPersonnelPassedExam && designatedPersonnelQualified

theorem meetsTransportQualificationRules_requires_licensedCarrier (designatedPersonnelPassedExam designatedPersonnelQualified : Bool) : meetsTransportQualificationRules false designatedPersonnelPassedExam designatedPersonnelQualified = false := by
  rfl

example : meetsTransportQualificationRules true true true = true := by decide
example : meetsTransportQualificationRules false true true = false := by decide

/- 原文
第三十五条　危险化学品生产、储存单位转产、停产、停业的，应当制定处置方案，妥善处置生产装置、储存设施以及库存的危险化学品，不得倾倒、丢弃和随意堆放。处置方案应当报所在地旗区人民政府应急管理、工业和信息化、生态环境等有关部门和公安机关备案。
危险化学品生产装置、储存设施的拆除，应当由具有相应资质的施工单位承担。
-/

/- 处置方案备案与拆除资质。转产、停产、停业单位制定处置方案并向列明属地机关备案，拆除由有资质者承担。 -/
def meetsClosureAdministrationRules (preparedDisposalPlan filedWithLocalAuthorities qualifiedDemolitionProviderWhereApplicable : Bool) : Bool :=
  preparedDisposalPlan && filedWithLocalAuthorities && qualifiedDemolitionProviderWhereApplicable

theorem meetsClosureAdministrationRules_requires_preparedDisposalPlan (filedWithLocalAuthorities qualifiedDemolitionProviderWhereApplicable : Bool) : meetsClosureAdministrationRules false filedWithLocalAuthorities qualifiedDemolitionProviderWhereApplicable = false := by
  rfl

example : meetsClosureAdministrationRules true true true = true := by decide
example : meetsClosureAdministrationRules false true true = false := by decide

/- 原文
第三十六条　废弃危险化学品的处置，依照有关环境保护的法律、行政法规和国家有关规定执行，依法进行无害化处理或者交由具有相关资质的危险废物利用处置单位处置，不得擅自倾倒、丢弃和随意堆放。
从事废弃危险化学品收集、储存、利用、处置活动的单位应当建立安全管理规章制度，设置安全管理机构并配备专职安全管理人员，采取可靠的安全措施。
-/

/- 从业单位的组织管理。相关从业单位建立安全管理规章制度、设置安全管理机构并配备专职人员。 -/
def meetsWasteEntityGovernance (hasSafetyRules hasSafetyManagementBody hasFullTimeSafetyStaff : Bool) : Bool :=
  hasSafetyRules && hasSafetyManagementBody && hasFullTimeSafetyStaff

theorem meetsWasteEntityGovernance_requires_hasSafetyRules (hasSafetyManagementBody hasFullTimeSafetyStaff : Bool) : meetsWasteEntityGovernance false hasSafetyManagementBody hasFullTimeSafetyStaff = false := by
  rfl

example : meetsWasteEntityGovernance true true true = true := by decide
example : meetsWasteEntityGovernance false true true = false := by decide

/- 原文
第三十九条　危险化学品单位应当开展安全风险评估和应急资源普查，针对可能发生的事故特点和危害，制定危险化学品事故应急救援预案、处置方案和应急处置卡，应急救援预案应当与所在地人民政府、所在化工园区的应急救援预案相衔接。
危险化学品单位应当制定应急救援预案演练计划，每年至少组织一次综合应急救援预案演练或者危险化学品专项应急救援预案演练，每半年至少组织一次现场处置方案演练。危险化学品单位应当开展应急演练评估。
-/

/- 演练周期和评估。每年至少一次综合或专项演练，每半年至少一次现场处置方案演练并开展评估。 -/
def meetsDrillIntervals (general special firstHalf secondHalf : Nat) (evaluated : Bool) : Bool :=
  decide (1 ≤ general + special ∧ 1 ≤ firstHalf ∧ 1 ≤ secondHalf) && evaluated

theorem annual_comprehensive_drill_suffices_with_other_requirements :
    meetsDrillIntervals 1 0 1 1 true = true := by decide

example : meetsDrillIntervals 0 1 1 1 true = true := by decide
example : meetsDrillIntervals 1 0 2 0 true = false := by decide

/- 原文
第四十五条　市、旗区人民政府及其负有危险化学品监督管理职责的部门应当加强危险化学品信息监管，对生产、储存、使用、经营、运输、废弃处置等环节进行全过程信息化管理和监控，实现互联互通、信息共享。
危险化学品单位、化工园区所在经济技术开发区（园区）应当加强危险化学品信息化建设，建立重大危险源安全监测预警系统，实现信息化安全监测、监控和预警，并与有关部门实现互联互通。
-/

/- 监管主体信息互通。市、旗区政府及主管部门实施各环节信息化管理，实现互联互通和信息共享。 -/
def meetsAuthorityInformationDuty (lifecycleInformationManagement interconnected informationShared : Bool) : Bool :=
  lifecycleInformationManagement && interconnected && informationShared

theorem meetsAuthorityInformationDuty_requires_lifecycleInformationManagement (interconnected informationShared : Bool) : meetsAuthorityInformationDuty false interconnected informationShared = false := by
  rfl

example : meetsAuthorityInformationDuty true true true = true := by decide
example : meetsAuthorityInformationDuty false true true = false := by decide

/- 原文
第四十六条　有关负有危险化学品安全监督管理职责的部门依照职责分工实施监督管理：
（一）危险化学品生产、储存企业厂区内装卸危险化学品的安全管理由应急管理部门监督管理；运输企业装卸危险化学品的安全管理由交通运输部门监督管理；
（二）按照国家、自治区有关规定，本市行政区域内合建的加油加气站建设项目的安全条件审查、安全设施设计审查、经营许可证颁发及其监督管理的具体办法，由市应急管理部门会同住房和城乡建设主管部门制定，报市人民政府批准后实施；
（三）电解制氢等可再生能源项目由能源主管部门会同有关部门负责安全监管；
（四）危险化学品生产、储存、经营和运输单位以外的其他单位储存危险化学品构成重大危险源的安全管理，由负有危险化学品监督管理职责的部门依据重大危险源管理有关规定实施监督管理；
（五）涉及危险化学品生产、储存、使用的中试项目，由科研机构、技术研发机构的主管部门依据国家、自治区的有关规定实施监督管理。
-/

/- 合建加油加气站具体办法审批程序。市应急管理部门会同住建主管部门制定，报市人民政府批准后实施。 -/
def mayImplementJointStationRules (jointlyDraftedByEmergencyAndHousing approvedByCityGovernment : Bool) : Bool :=
  jointlyDraftedByEmergencyAndHousing && approvedByCityGovernment

theorem mayImplementJointStationRules_requires_jointlyDraftedByEmergencyAndHousing (approvedByCityGovernment : Bool) : mayImplementJointStationRules false approvedByCityGovernment = false := by
  rfl

example : mayImplementJointStationRules true true = true := by decide
example : mayImplementJointStationRules false true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市危险化学品安全管理条例».Extra5
