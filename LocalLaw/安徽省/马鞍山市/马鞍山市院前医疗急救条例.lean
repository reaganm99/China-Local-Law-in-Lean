import Std

/- 《马鞍山市院前医疗急救条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市院前医疗急救条例»

/- 原文
第一条　为了加强院前医疗急救体系建设，规范院前医疗急救行为，提高院前医疗急救水平，保障公民生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 体系建设和行为规范的立法目的。加强院前医疗急救体系建设并规范相关行为。 -/
def coversEmergencySystemPurposes (buildsEmergencySystem standardizesEmergencyConduct : Bool) : Bool :=
  buildsEmergencySystem && standardizesEmergencyConduct

theorem coversEmergencySystemPurposesPositive : coversEmergencySystemPurposes true true = true := by decide

example : coversEmergencySystemPurposes true true = true := by decide
example : coversEmergencySystemPurposes true false = false := by decide

/- 原文
第四条　卫生健康管理部门为院前医疗急救工作的主管部门，负责本行政区域内院前医疗急救的组织协调和监督管理等工作。
-/

/- 主管部门的组织协调和监督管理。卫生健康管理部门承担本行政区域内相关组织协调和监督管理。 -/
def fallsUnderHealthAuthority (withinJurisdiction isCoordinationOrOversight : Bool) : Bool :=
  withinJurisdiction && isCoordinationOrOversight

theorem fallsUnderHealthAuthorityPositive : fallsUnderHealthAuthority true true = true := by decide

example : fallsUnderHealthAuthority true true = true := by decide
example : fallsUnderHealthAuthority true false = false := by decide

/- 原文
第五条　鼓励单位和个人通过公益捐赠、志愿服务等方式，支持院前医疗急救事业发展，参与院前医疗急救服务。
对在院前医疗急救工作中做出显著成绩的单位和个人，按照规定给予表彰和奖励。
-/

/- 突出贡献的表彰奖励。对做出显著成绩的单位和个人按照规定给予表彰和奖励。 -/
def eligibleForEmergencyRecognition (isOrganizationOrPerson madeSignificantContribution : Bool) : Bool :=
  isOrganizationOrPerson && madeSignificantContribution

theorem eligibleForEmergencyRecognitionPositive : eligibleForEmergencyRecognition true true = true := by decide

example : eligibleForEmergencyRecognition true true = true := by decide
example : eligibleForEmergencyRecognition true false = false := by decide

/- 原文
第七条　本市院前医疗急救体系包括：
（一）市紧急救援中心；
（二）急救网络医院；
（三）急救站；
（四）接诊医疗机构。
急救网络医院，是指接受市紧急救援中心指令，承担院前医疗急救任务的医疗机构，由卫生健康管理部门在本行政区域内二级以上医院、具有医疗急救服务能力的其他医疗机构中确定并向社会公布。
急救站，是指根据相关规划分别由市紧急救援中心、急救网络医院设置，具体开展院前医疗急救服务的单位。
接诊医疗机构，是指设置急诊科室并实行二十四小时接诊的医疗机构。
积极推动陆地、水面、空中等多方位、立体化救护网络体系建设。
-/

/- 急救网络医院的确定及公布。卫生健康管理部门确定急救网络医院并向社会公布。 -/
def networkHospitalDesignationPublicized (designatedByHealthAuthority publiclyAnnounced : Bool) : Bool :=
  designatedByHealthAuthority && publiclyAnnounced

theorem networkHospitalDesignationPublicizedPositive : networkHospitalDesignationPublicized true true = true := by decide

example : networkHospitalDesignationPublicized true true = true := by decide
example : networkHospitalDesignationPublicized true false = false := by decide

/- 原文
第九条　急救网络医院做好下列工作：
（一）根据国家、省、市院前医疗急救机构设置标准和院前医疗急救服务协议设立急救站；
（二）服从市紧急救援中心的指挥调度，承担指定的院前医疗急救任务；
（三）按照相关规定做好院前医疗急救资料和信息的登记、保管、上报工作；
（四）定期开展急救医师、护士和驾驶员的急救知识、技能培训和演练；
（五）法律、法规规定的其他职责。
-/

/- 急救网络医院的资料管理职责。急救网络医院按照规定完成资料和信息登记、保管和上报。 -/
def hospitalSatisfiesRecordsDuty (isNetworkHospital registersRetainsAndReportsRecords : Bool) : Bool :=
  isNetworkHospital && registersRetainsAndReportsRecords

theorem hospitalSatisfiesRecordsDutyPositive : hospitalSatisfiesRecordsDuty true true = true := by decide

example : hospitalSatisfiesRecordsDuty true true = true := by decide
example : hospitalSatisfiesRecordsDuty true false = false := by decide

/- 原文
第十五条　市紧急救援中心应当设置与院前医疗急救呼叫量相适应的“120”呼叫线路和调度席位，配备急救调度人员，实行二十四小时值班制度，及时接听呼救电话，发出调度指令，不得拒绝或者拖延受理呼救。
急救调度人员应当经过专业知识和技能培训考核，掌握地理信息、医疗资源分布等基本情况，具备专业的指挥调度能力。
-/

/- 市紧急救援中心的值班制度。市紧急救援中心实行二十四小时值班。 -/
def centerSatisfiesDutyCoverage (isCityRescueCenter providesRoundTheClockCoverage : Bool) : Bool :=
  isCityRescueCenter && providesRoundTheClockCoverage

theorem centerSatisfiesDutyCoveragePositive : centerSatisfiesDutyCoverage true true = true := by decide

example : centerSatisfiesDutyCoverage true true = true := by decide
example : centerSatisfiesDutyCoverage true false = false := by decide

/- 原文
第十六条　急救调度人员接听“120”急救电话时，应当询问患者所处位置、病情和联系方式等基本信息。
任何人不得实施恶意拨打“120”急救电话、谎报呼救信息等非法占用“120”线路资源的行为。
-/

/- 非法占用呼叫资源的禁止性规定。禁止通过恶意拨打或谎报呼救信息非法占用呼叫资源。 -/
def maliciousEmergencyCallProhibited (usesEmergencyCallLine isMaliciousOrFalseCall : Bool) : Bool :=
  usesEmergencyCallLine && isMaliciousOrFalseCall

theorem maliciousEmergencyCallProhibitedPositive : maliciousEmergencyCallProhibited true true = true := by decide

example : maliciousEmergencyCallProhibited true true = true := by decide
example : maliciousEmergencyCallProhibited true false = false := by decide

/- 原文
第二十条　救护车执行院前医疗急救任务时，享有下列权利：
（一）使用警报器、标志灯具；
（二）在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制；
（三）在禁停区域、路段临时停放；
（四）使用公交专用车道、消防车通道、应急车道；
（五）免交停车费；
（六）法律、法规规定的其他权利。
救护车执行急救任务时，其他车辆和行人应当让行，不得阻碍救护车通行。因让行救护车或者主动参与救护患者导致违反交通规则的，经公安机关交通管理部门核实后，不予行政处罚。
急救站内不具备停车条件的，公安机关交通管理部门可以在附近道路上施划专用停车泊位。
-/

/- 让行导致交通违规的行政处理。因让行救护车导致交通违规，经公安交管部门核实后不予行政处罚。 -/
def verifiedYieldingExemptsPenalty (violationCausedByYielding verifiedByTrafficPolice : Bool) : Bool :=
  violationCausedByYielding && verifiedByTrafficPolice

theorem verifiedYieldingExemptsPenaltyPositive : verifiedYieldingExemptsPenalty true true = true := by decide

example : verifiedYieldingExemptsPenalty true true = true := by decide
example : verifiedYieldingExemptsPenalty true false = false := by decide

/- 原文
第二十四条　发生较大以上突发事件时，市紧急救援中心应当根据现场情况统一指挥医疗救援，组织分流患者至医疗机构进行救治。参与现场医疗救援的车辆和人员应当服从指挥调度。
-/

/- 较大以上突发事件的统一指挥。达到较大以上突发事件等级时，市紧急救援中心承担统一指挥职责。 -/
def requiresUnifiedRescueCommand (majorOrHigherEmergency concernsOnSceneRescueCommand : Bool) : Bool :=
  majorOrHigherEmergency && concernsOnSceneRescueCommand

theorem requiresUnifiedRescueCommandPositive : requiresUnifiedRescueCommand true true = true := by decide

example : requiresUnifiedRescueCommand true true = true := by decide
example : requiresUnifiedRescueCommand true false = false := by decide

/- 原文
第二十五条　院前医疗急救人员在急救过程中发现患者存在危害他人、自身身体以及财产安全情形的，应当及时报警，由公安机关依法处置并协助运送。
-/

/- 急救人员发现危险情形的报告义务。急救人员在过程中发现危及人身或财产安全的情形，应及时报警。 -/
def requiresEmergencyPoliceReport (isResponderDuringEmergencyWork detectedSafetyRisk : Bool) : Bool :=
  isResponderDuringEmergencyWork && detectedSafetyRisk

theorem requiresEmergencyPoliceReportPositive : requiresEmergencyPoliceReport true true = true := by decide

example : requiresEmergencyPoliceReport true true = true := by decide
example : requiresEmergencyPoliceReport true false = false := by decide

/- 原文
第二十七条　市、县（区）人民政府应当将院前医疗急救下列事项所需经费列入本级财政预算：
（一）市紧急救援中心、急救站的建设和运行；
（二）购置、更新和维护救护车、医疗急救设备和器械、通讯设备，储备应急药品和其他急救物资；
（三）重大活动和突发事件的医疗急救保障处置；
（四）院前医疗急救人员培训和演练，群众性自救、互救知识的宣传教育和公益培训；
（五）购买院前医疗急救服务，对急救网络医院进行财政补贴；
（六）其他应当由政府保障的与院前医疗急救相关的事项。
市、县（区）人民政府依照规定对承担院前医疗急救任务的医疗机构给予补助。
-/

/- 急救站建设和运行经费的预算义务。市、县（区）人民政府将急救站建设和运行经费列入本级预算。 -/
def stationCostBelongsInBudget (isCityOrCountyDistrictGovernment isStationConstructionOrOperatingCost : Bool) : Bool :=
  isCityOrCountyDistrictGovernment && isStationConstructionOrOperatingCost

theorem stationCostBelongsInBudgetPositive : stationCostBelongsInBudget true true = true := by decide

example : stationCostBelongsInBudget true true = true := by decide
example : stationCostBelongsInBudget true false = false := by decide

/- 原文
第二十八条　相关部门应当为院前医疗急救工作提供下列保障：
（一）教育部门应当将急救知识和急救基本技能纳入学校教育内容，在专业组织的指导下，开展适合学校实际和学生特点的针对性培训，提高学生的安全意识和自救、互救能力；
（二）经济和信息化部门应当协调通讯运营企业保障“120”通信网络畅通，提供呼救定位等信息支持；
（三）公安机关应当依法处理扰乱院前医疗急救秩序的违法行为，协助核查患者信息；公安机关交通管理部门应当向市紧急救援中心提供道路交通实况信息，保障执行急救任务的救护车优先通行和停靠；
（四）民政部门应当对急救患者中社会救助服务对象进行分类认定，协调落实相关救助资金；
（五）人力资源和社会保障部门应当会同财政、卫生健康管理部门等，健全完善院前医疗急救人员的招聘录用、薪酬待遇、职称评定、晋升等方面的激励保障机制；
（六）交通运输部门应当会同卫生健康管理部门，制定保障执行院前医疗急救转运任务的救护车优先通行等政策；
（七）审计部门应当对院前医疗急救工作公共资金的投入、使用管理和绩效情况依法进行审计；
（八）医疗保障部门应当统筹完善院前医疗急救服务价格和医保支付政策，按照规定为参保人员提供院前医疗急救费用结算服务。
-/

/- 院前急救公共资金审计。审计部门依法审计院前医疗急救公共资金的投入、使用管理和绩效。 -/
def publicFundsFallUnderAudit (isPublicEmergencyCareFunding concernsInvestmentManagementOrPerformance : Bool) : Bool :=
  isPublicEmergencyCareFunding && concernsInvestmentManagementOrPerformance

theorem publicFundsFallUnderAuditPositive : publicFundsFallUnderAudit true true = true := by decide

example : publicFundsFallUnderAudit true true = true := by decide
example : publicFundsFallUnderAudit true false = false := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市院前医疗急救条例»
