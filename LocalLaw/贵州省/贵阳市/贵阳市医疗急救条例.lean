import Std

/- 《贵阳市医疗急救条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2020-12-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市医疗急救条例»

/- 原文
第一条　为了加强和规范医疗急救活动，提高医疗急救的能力和水平，保障公众的生命安全和身体健康，根据有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。加强和规范医疗急救，提高能力水平，保障生命安全和身体健康 -/
def emergencyPurpose (regulateCare improveCapacity protectLifeHealth : Bool) : Bool :=
  regulateCare && improveCapacity && protectLifeHealth
theorem emergencyPurposeComplete : emergencyPurpose true true true = true := by decide
example : emergencyPurpose true true true = true := by decide
example : emergencyPurpose false true true = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内医疗急救体系的建设和医疗急救活动的开展以及相应的管理工作。
本条例所称医疗急救，是指由专门的医疗机构或者具有一定急救能力的社会组织、人员对突发急、危、重症患者（以下统称患者）施行的紧急救治活动。医疗急救包括院前医疗急救、院内医疗急救和社会急救。
本条例所称院前医疗急救，是指由急救中心和医疗机构按照统一的指挥调度指令，于患者被送达医疗机构之前，在现场和运送途中对其施行的紧急救治活动。
本条例所称院内医疗急救，是指由医疗机构在其内部急诊或者其他科室对患者施行的紧急救治活动。
本条例所称社会急救，是指由具有一定急救能力的社会组织或者人员在医疗机构以外的现场或者在将患者送往医疗机构的途中，采用心肺复苏、止血、包扎、固定、搬运等基础操作，对患者施行的紧急救治活动。
-/

/- 适用范围首款。本市医疗急救体系建设、活动开展及相应管理适用 -/
def emergencyScope (inCity systemDevelopment emergencyActivity relatedManagement : Bool) : Bool :=
  inCity && (systemDevelopment || emergencyActivity || relatedManagement)
theorem emergencyScopeTrue (inCity systemDevelopment emergencyActivity relatedManagement : Bool) :
    emergencyScope inCity systemDevelopment emergencyActivity relatedManagement = true ↔ inCity = true ∧ (systemDevelopment = true ∨ emergencyActivity = true ∨ relatedManagement = true) := by
  simp [emergencyScope, or_assoc]
example : emergencyScope true false false true = true := by decide
example : emergencyScope false true true true = false := by decide

/- 原文
第三条　医疗急救应当贯彻以人民健康为中心的理念，坚持生命至上、救急就近、规范高效的原则，建立政府主导、统筹规划、统一管理、社会协同的机制。
-/

/- 治理机制。建立政府主导、统筹规划、统一管理、社会协同的机制 -/
def emergencyGovernance (governmentLeadership coordinatedPlanning unifiedManagement communityCooperation : Bool) : Bool :=
  governmentLeadership && coordinatedPlanning && unifiedManagement && communityCooperation
theorem emergencyGovernanceTrue (governmentLeadership coordinatedPlanning unifiedManagement communityCooperation : Bool) :
    emergencyGovernance governmentLeadership coordinatedPlanning unifiedManagement communityCooperation = true ↔ governmentLeadership = true ∧ coordinatedPlanning = true ∧ unifiedManagement = true ∧ communityCooperation = true := by
  simp [emergencyGovernance, and_assoc]
example : emergencyGovernance true true true true = true := by decide
example : emergencyGovernance true false true true = false := by decide

/- 原文
第九条　对在医疗急救工作中有突出贡献的单位和个人，按照国家和省的有关规定给予表彰和奖励。
-/

/- 表彰奖励。按国家和省规定表彰奖励突出贡献的单位和个人 -/
def emergencyAward (outstandingContribution compliesNationalProvincialRules : Bool) : Bool :=
  outstandingContribution && compliesNationalProvincialRules
theorem emergencyAwardTrue (outstandingContribution compliesNationalProvincialRules : Bool) :
    emergencyAward outstandingContribution compliesNationalProvincialRules = true ↔ outstandingContribution = true ∧ compliesNationalProvincialRules = true := by
  simp [emergencyAward]
example : emergencyAward true true = true := by decide
example : emergencyAward true false = false := by decide

/- 原文
第十一条　市卫生健康主管部门组织编制医疗急救网络规划，应当根据卫生健康事业发展规划，综合考虑区域服务人口、服务半径、地理环境、交通状况、医疗急救需求、医疗机构现状等因素，并报市人民政府批准后向社会公布。
-/

/- 规划公开程序。市卫生健康主管部门组织编制规划，报市政府批准后向社会公布 -/
def emergencyPlanPublication (compiledByCityHealthAuthority cityGovernmentApproved : Bool) : Bool :=
  compiledByCityHealthAuthority && cityGovernmentApproved
theorem emergencyPlanPublicationTrue (compiledByCityHealthAuthority cityGovernmentApproved : Bool) :
    emergencyPlanPublication compiledByCityHealthAuthority cityGovernmentApproved = true ↔ compiledByCityHealthAuthority = true ∧ cityGovernmentApproved = true := by
  simp [emergencyPlanPublication]
example : emergencyPlanPublication true true = true := by decide
example : emergencyPlanPublication true false = false := by decide

/- 原文
第十二条　医疗急救网络由下列机构组成：
（一）市急救中心、县级急救中心；
（二）本市行政区域内的省级公立医疗机构；
（三）市、县级公立综合医疗机构；
（四）符合条件的公立专科医疗机构和社区、乡（镇）、企业医疗机构。
鼓励符合条件的非公立医疗机构加入医疗急救网络。
加入医疗急救网络的医疗机构（以下简称急救网络医疗机构）的条件由市卫生健康主管部门规定，并向社会公布。
-/

/- 鼓励社会机构加入。鼓励符合条件的非公立医疗机构加入急救网络 -/
def eligibleNonpublicNetwork (nonpublicInstitution meetsPublishedConditions : Bool) : Bool :=
  nonpublicInstitution && meetsPublishedConditions
theorem eligibleNonpublicNetworkTrue (nonpublicInstitution meetsPublishedConditions : Bool) :
    eligibleNonpublicNetwork nonpublicInstitution meetsPublishedConditions = true ↔ nonpublicInstitution = true ∧ meetsPublishedConditions = true := by
  simp [eligibleNonpublicNetwork]
example : eligibleNonpublicNetwork true true = true := by decide
example : eligibleNonpublicNetwork true false = false := by decide

/- 原文
第十三条　市急救中心应当承担下列医疗急救任务：
（一）设立"120"医疗急救呼叫电话，每天24小时值班；
（二）负责全市院前医疗急救的统一指挥调度；
（三）收集、处理和储存医疗急救信息；
（四）划分急救网络医疗机构急救范围，制定急救预案和方案；
（五）组织、协调急救网络医疗机构对患者实施紧急救治；
（六）开展重大社会活动院前医疗急救保障和突发事件紧急医学救援工作；
（七）开展对医疗急救人员的培训和医疗急救科研工作；
（八）法律、法规和市卫生健康主管部门明确的其他职责。
县级急救中心按照职责负责本行政区域内医疗急救的相关工作。
-/

/- 县级中心职责。县级急救中心按职责负责本行政区域相关工作 -/
def countyEmergencyResponsibility (countyCenter withinCounty withinAssignedDuties : Bool) : Bool :=
  countyCenter && withinCounty && withinAssignedDuties
theorem countyEmergencyResponsibilityTrue (countyCenter withinCounty withinAssignedDuties : Bool) :
    countyEmergencyResponsibility countyCenter withinCounty withinAssignedDuties = true ↔ countyCenter = true ∧ withinCounty = true ∧ withinAssignedDuties = true := by
  simp [countyEmergencyResponsibility, and_assoc]
example : countyEmergencyResponsibility true true true = true := by decide
example : countyEmergencyResponsibility true false true = false := by decide

/- 原文
第十六条　从事院前医疗急救的医师、护士应当依法取得执业资格，接受市急救中心组织的医疗急救知识与技能培训，并经考核合格。
执业助理医师可以在执业医师现场或者远程指导下从事院前医疗急救工作。
-/

/- 首款人员资格。院前急救医师护士依法取得执业资格，接受指定培训并通过考核 -/
def licensedAndTrained (professionalQualification cityCenterTraining passedAssessment : Bool) : Bool :=
  professionalQualification && cityCenterTraining && passedAssessment
theorem licensedAndTrainedTrue (professionalQualification cityCenterTraining passedAssessment : Bool) :
    licensedAndTrained professionalQualification cityCenterTraining passedAssessment = true ↔ professionalQualification = true ∧ cityCenterTraining = true ∧ passedAssessment = true := by
  simp [licensedAndTrained, and_assoc]
example : licensedAndTrained true true true = true := by decide
example : licensedAndTrained true true false = false := by decide

/- 原文
第二十二条　急救网络医疗机构应当按照院内急诊分级救治规定，根据患者伤病情紧急和严重程度决定救治先后次序，并按照先救治、后收费的原则对患者进行规范化救治，不得拒绝、推诿或者拖延。
-/

/- 收费顺序。急救网络医疗机构遵循先救治后收费 -/
def emergencyBillingSequence (networkInstitution treatmentBeforeBilling : Bool) : Bool :=
  networkInstitution && treatmentBeforeBilling
theorem emergencyBillingSequenceTrue (networkInstitution treatmentBeforeBilling : Bool) :
    emergencyBillingSequence networkInstitution treatmentBeforeBilling = true ↔ networkInstitution = true ∧ treatmentBeforeBilling = true := by
  simp [emergencyBillingSequence]
example : emergencyBillingSequence true true = true := by decide
example : emergencyBillingSequence true false = false := by decide

/- 原文
第二十三条　本市医疗保险参保人在急救网络医疗机构急诊科室或者留观区接受救治后住院治疗的，在急诊科室或者留观区符合规定的救治费用应当纳入该次住院费用和医疗保险报销范围。
接受医疗急救的患者应当按照规定缴纳医疗急救费用。
-/

/- 医保费用归并。本市参保人在网络机构急诊或留观救治后住院，符合规定的费用纳入该次住院费用及医保 -/
def insuredEmergencyCosts (cityInsured emergencyOrObservation laterHospitalized eligibleExpense : Bool) : Bool :=
  cityInsured && emergencyOrObservation && laterHospitalized && eligibleExpense
theorem insuredEmergencyCostsTrue (cityInsured emergencyOrObservation laterHospitalized eligibleExpense : Bool) :
    insuredEmergencyCosts cityInsured emergencyOrObservation laterHospitalized eligibleExpense = true ↔ cityInsured = true ∧ emergencyOrObservation = true ∧ laterHospitalized = true ∧ eligibleExpense = true := by
  simp [insuredEmergencyCosts, and_assoc]
example : insuredEmergencyCosts true true true true = true := by decide
example : insuredEmergencyCosts true true false true = false := by decide

/- 原文
第二十四条　对生活无着的流浪乞讨、无法查明身份或者身份明确但无力支付医疗急救费用的患者，相关费用按照规定由流浪乞讨人员救助补助资金、疾病应急救助基金或者道路交通事故社会救助基金支付。
前款规定的患者经医疗急救符合出院条件的，由急救网络医疗机构告知所在地民政、卫生健康主管部门，民政、卫生健康主管部门应当自接到告知之时起24小时内与急救网络医疗机构办理出院、移交手续，或者协调、督促相关主管部门、监护人、赡养人、扶养人等办理出院手续。
-/

/- 救助资金支付对象。符合列举的患者类别时相关费用由适用救助资金支付 -/
def emergencyFundCandidates (homelessBeggar identityUnknown identifiedUnableToPay : Bool) : Bool :=
  homelessBeggar || identityUnknown || identifiedUnableToPay
theorem emergencyFundCandidatesTrue (homelessBeggar identityUnknown identifiedUnableToPay : Bool) :
    emergencyFundCandidates homelessBeggar identityUnknown identifiedUnableToPay = true ↔ homelessBeggar = true ∨ identityUnknown = true ∨ identifiedUnableToPay = true := by
  simp [emergencyFundCandidates, or_assoc]
example : emergencyFundCandidates false false true = true := by decide
example : emergencyFundCandidates false false false = false := by decide

/- 原文
第二十五条　机关、团体、企业、事业单位应当按照下列规定组织本单位人员，经红十字会、急救网络医疗机构或者其他具备急救培训能力的组织培训合格：
（一）人数不满50人的，每2年至少组织1人参加培训；
（二）人数在50人以上200人以下的，每年至少组织1人参加培训；
（三）人数超过200人的，每超过100人每年至少增加1人参加培训。
人民警察、学校体育教师和校医、消防救援队员、保安人员、导游和公共交通车辆的驾驶员、乘务员等应当参加急救培训。
-/

/- 首款第二项。人数50至200人的单位每年至少组织1人参加培训 -/
def annualTrainingMidrange (sizeAtLeastFifty sizeAtMostTwoHundred atLeastOneTrainee : Bool) : Bool :=
  sizeAtLeastFifty && sizeAtMostTwoHundred && atLeastOneTrainee
theorem annualTrainingMidrangeTrue (sizeAtLeastFifty sizeAtMostTwoHundred atLeastOneTrainee : Bool) :
    annualTrainingMidrange sizeAtLeastFifty sizeAtMostTwoHundred atLeastOneTrainee = true ↔ sizeAtLeastFifty = true ∧ sizeAtMostTwoHundred = true ∧ atLeastOneTrainee = true := by
  simp [annualTrainingMidrange, and_assoc]
example : annualTrainingMidrange true true true = true := by decide
example : annualTrainingMidrange true true false = false := by decide

/- 原文
第二十七条　倡导公众发现他人有医疗急救需要时，立即拨打"120"急救电话。
在医疗急救人员到达前，鼓励现场具备医疗急救知识与技能的人员实施紧急救助，并可以拨打"120"急救电话要求提供指导。
公共交通车辆营运途中，车内有需要医疗急救的患者时，驾驶员和乘务员应当优先运送该患者。
-/

/- 优先运送。公交车辆运营途中，车内急救患者由驾驶员和乘务员优先运送 -/
def priorityTransport (publicTransportInService patientOnBoardNeedsEmergency : Bool) : Bool :=
  publicTransportInService && patientOnBoardNeedsEmergency
theorem priorityTransportTrue (publicTransportInService patientOnBoardNeedsEmergency : Bool) :
    priorityTransport publicTransportInService patientOnBoardNeedsEmergency = true ↔ publicTransportInService = true ∧ patientOnBoardNeedsEmergency = true := by
  simp [priorityTransport]
example : priorityTransport true true = true := by decide
example : priorityTransport true false = false := by decide

/- 原文
第三十条　县级以上人民政府应当将由财政资金投入的下列事项所需经费列入本级财政预算：
（一）急救中心及其指挥调度系统的建设和运行；
（二）公立急救网络医疗机构的建设和运营；
（三）院前急救车辆及车载设备、器械的配置、维护和更新；
（四）常规急救药品和创伤急救、传染病防控、化学中毒、核辐射等的相关急救物资的储备；
（五）医疗急救知识与技能的宣传教育、培训、考核和评估；
（六）重大社会活动医疗急救保障和突发事件紧急医学救援；
（七）其他医疗急救事项。
县级以上人民政府对承担院前医疗急救任务的急救网络医疗机构，应当根据其每年完成急救任务的工作量给予补助。
县级以上人民政府可以根据医疗急救体系建设需要向社会购买医疗急救服务。
-/

/- 财政预算归列。县级以上政府将由财政投入的所列事项经费列入本级预算 -/
def emergencyBudget (countyLevelOrAbove fundedByPublicFunds listedBudgetItem : Bool) : Bool :=
  countyLevelOrAbove && fundedByPublicFunds && listedBudgetItem
theorem emergencyBudgetTrue (countyLevelOrAbove fundedByPublicFunds listedBudgetItem : Bool) :
    emergencyBudget countyLevelOrAbove fundedByPublicFunds listedBudgetItem = true ↔ countyLevelOrAbove = true ∧ fundedByPublicFunds = true ∧ listedBudgetItem = true := by
  simp [emergencyBudget, and_assoc]
example : emergencyBudget true true true = true := by decide
example : emergencyBudget true false true = false := by decide

/- 原文
第三十七条　执行院前医疗急救任务的急救车辆享有下列权利：
（一）依法使用警报器和标志灯具；
（二）在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制；
（三）在禁停区域或者路段临时停放；
（四）免交停车场停车费，优先通过收费公路、桥梁。
公安交通主管部门应当采用信息化和现场指挥等措施，优先保障执行医疗急救任务的车辆和人员迅速通行。
其他车辆和行人遇到执行医疗急救任务的车辆和人员时应当主动让行，因让行导致违反交通规则的行为，经公安交通主管部门查证属实的，免予处罚；不按规定让行的，由公安交通主管部门依法处理。
-/

/- 让行免罚。因让行造成交通违规且经主管部门查证，免予处罚 -/
def yieldingPenaltyException (ruleBreachDueToYielding verifiedByTrafficAuthority : Bool) : Bool :=
  ruleBreachDueToYielding && verifiedByTrafficAuthority
theorem yieldingPenaltyExceptionTrue (ruleBreachDueToYielding verifiedByTrafficAuthority : Bool) :
    yieldingPenaltyException ruleBreachDueToYielding verifiedByTrafficAuthority = true ↔ ruleBreachDueToYielding = true ∧ verifiedByTrafficAuthority = true := by
  simp [yieldingPenaltyException]
example : yieldingPenaltyException true true = true := by decide
example : yieldingPenaltyException true false = false := by decide

/- 原文
第四十二条　各级人民政府及其有关主管部门、急救中心、公立网络医疗机构的工作人员在医疗急救中不履行本条例规定职责，或者有其他玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 处分条件。列举人员失职等行为尚不构成犯罪时，直接责任人员由有关机关依法处分 -/
def emergencyDiscipline (coveredStaff misconduct belowCriminalThreshold directResponsibility : Bool) : Bool :=
  coveredStaff && misconduct && belowCriminalThreshold && directResponsibility
theorem emergencyDisciplineTrue (coveredStaff misconduct belowCriminalThreshold directResponsibility : Bool) :
    emergencyDiscipline coveredStaff misconduct belowCriminalThreshold directResponsibility = true ↔ coveredStaff = true ∧ misconduct = true ∧ belowCriminalThreshold = true ∧ directResponsibility = true := by
  simp [emergencyDiscipline, and_assoc]
example : emergencyDiscipline true true true true = true := by decide
example : emergencyDiscipline true true false true = false := by decide

/- 原文
第四十三条　本条例自2021年1月1日起施行。2002年8月22日贵阳市第十届人民代表大会常务委员会第四十次会议通过，2002年9月29日贵州省第九届人民代表大会常务委员会第三十一次会议批准的《贵阳市社会急救医疗管理办法》同时废止。
-/

/- 施行日期。本条例自2021年1月1日起施行，旧办法同日废止 -/
def emergencyStarts (day : Nat) : Bool := decide (20210101 ≤ day)
theorem emergencyStartsBoundary (day : Nat) : emergencyStarts day = true ↔ 20210101 ≤ day := by
  simp [emergencyStarts]
example : emergencyStarts 20210101 = true := by decide
example : emergencyStarts 20201231 = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市医疗急救条例»
