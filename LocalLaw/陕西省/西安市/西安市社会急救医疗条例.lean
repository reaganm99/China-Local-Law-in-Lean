import Std

/- 《西安市社会急救医疗条例》
西安市人民代表大会常务委员会 · 索引公布日 2017-05-09，施行日 2017-05-09
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
-/

namespace LocalLaw.«陕西省».«西安市».«西安市社会急救医疗条例»

/- 原文
第一条　为发展社会急救医疗事业，规范社会急救医疗秩序，及时有效抢救急、危、重伤病员，根据有关法律、法规规定，结合本市实际，制定本条例。
-/

/- 立法目的中的事业发展与秩序规范。将立法目的中的事业发展与秩序规范表示为布尔判定。 -/
def advancesEmergencyServicePurpose (developsService : Bool) (regulatesService : Bool) : Bool := developsService || regulatesService

theorem advancesEmergencyServicePurpose_of_condition (developsService : Bool) (regulatesService : Bool) (h : regulatesService = true) : advancesEmergencyServicePurpose developsService regulatesService = true := by
  simp [advancesEmergencyServicePurpose, h]

example : advancesEmergencyServicePurpose false true = true := by decide
example : advancesEmergencyServicePurpose false false = false := by decide

/- 原文
第二条　本条例所称社会急救医疗，是指对急、危、重伤病员在事发现场和转送途中的院前紧急医疗救护。
-/

/- 院前紧急医疗救护的事发现场或转送途中这一阶段。将院前紧急医疗救护的事发现场或转送途中这一阶段表示为布尔判定。 -/
def isPrehospitalServiceStage (atIncidentScene : Bool) (duringTransport : Bool) : Bool := atIncidentScene || duringTransport

theorem isPrehospitalServiceStage_of_condition (atIncidentScene : Bool) (duringTransport : Bool) (h : duringTransport = true) : isPrehospitalServiceStage atIncidentScene duringTransport = true := by
  simp [isPrehospitalServiceStage, h]

example : isPrehospitalServiceStage false true = true := by decide
example : isPrehospitalServiceStage false false = false := by decide

/- 原文
第三条　本市行政区域内的社会急救医疗活动适用本条例。
-/

/- 条例适用于本市行政区域内的社会急救医疗活动。将条例适用于本市行政区域内的社会急救医疗活动表示为布尔判定。 -/
def ordinanceApplies (inCity : Bool) (emergencyMedicalService : Bool) : Bool := inCity && emergencyMedicalService

theorem ordinanceApplies_requires_inCity (inCity : Bool) (emergencyMedicalService : Bool) (h : ordinanceApplies inCity emergencyMedicalService = true) : inCity = true := by
  simp only [ordinanceApplies, Bool.and_eq_true] at h
  grind

example : ordinanceApplies true true = true := by decide
example : ordinanceApplies false true = false := by decide

/- 原文
第四条　社会急救医疗遵循统一调度指挥，坚持就急、就地、就近医疗救护和尊重伤病员意愿的原则。
-/

/- 统一调度指挥和尊重伤病员意愿的原则。将统一调度指挥和尊重伤病员意愿的原则表示为布尔判定。 -/
def followsSelectedEmergencyPrinciples (unifiedDispatch : Bool) (respectsPatientWishes : Bool) : Bool := unifiedDispatch && respectsPatientWishes

theorem followsSelectedEmergencyPrinciples_requires_unifiedDispatch (unifiedDispatch : Bool) (respectsPatientWishes : Bool) (h : followsSelectedEmergencyPrinciples unifiedDispatch respectsPatientWishes = true) : unifiedDispatch = true := by
  simp only [followsSelectedEmergencyPrinciples, Bool.and_eq_true] at h
  grind

example : followsSelectedEmergencyPrinciples true true = true := by decide
example : followsSelectedEmergencyPrinciples true false = false := by decide

/- 原文
第七条　西安市社会急救医疗网络包括：
（一）西安市急救指挥中心；
（二）西安急救中心；
（三）急救站；
（四）其他专业性、群众性救助组织；
（五）接诊医疗机构。
-/

/- 急救指挥中心急救中心或急救站属于网络组成部分。将急救指挥中心急救中心或急救站属于网络组成部分表示为布尔判定。 -/
def includedCoordinationInstitution (commandCenter : Bool) (emergencyCenter : Bool) (emergencyStation : Bool) : Bool := commandCenter || emergencyCenter || emergencyStation

theorem includedCoordinationInstitution_of_condition (commandCenter : Bool) (emergencyCenter : Bool) (emergencyStation : Bool) (h : emergencyStation = true) : includedCoordinationInstitution commandCenter emergencyCenter emergencyStation = true := by
  simp [includedCoordinationInstitution, h]

example : includedCoordinationInstitution false false true = true := by decide
example : includedCoordinationInstitution false false false = false := by decide

/- 原文
第八条　西安市急救指挥中心是市人民政府设置的急救指挥机构，负责对重大灾害性、突发性事件救助的统一指挥。
-/

/- 指挥中心统一指挥重大灾害性或突发性事件救助。将指挥中心统一指挥重大灾害性或突发性事件救助表示为布尔判定。 -/
def coveredByUnifiedCommand (majorDisaster : Bool) (majorSuddenIncident : Bool) : Bool := majorDisaster || majorSuddenIncident

theorem coveredByUnifiedCommand_of_condition (majorDisaster : Bool) (majorSuddenIncident : Bool) (h : majorSuddenIncident = true) : coveredByUnifiedCommand majorDisaster majorSuddenIncident = true := by
  simp [coveredByUnifiedCommand, h]

example : coveredByUnifiedCommand false true = true := by decide
example : coveredByUnifiedCommand false false = false := by decide

/- 原文
第九条　西安急救中心是市卫生计生行政部门设置的院前急救医疗专业机构，负责对各急救站的统一调度和业务管理。
-/

/- 西安急救中心对急救站统一调度并作业务管理。将西安急救中心对急救站统一调度并作业务管理表示为布尔判定。 -/
def isStationManagementFunction (unifiedDispatch : Bool) (operationalManagement : Bool) : Bool := unifiedDispatch || operationalManagement

theorem isStationManagementFunction_of_condition (unifiedDispatch : Bool) (operationalManagement : Bool) (h : operationalManagement = true) : isStationManagementFunction unifiedDispatch operationalManagement = true := by
  simp [isStationManagementFunction, h]

example : isStationManagementFunction false true = true := by decide
example : isStationManagementFunction false false = false := by decide

/- 原文
第十二条　接诊医疗机构是经卫生计生行政部门确认的医院，负责接收由急救中心转送的急、危、重伤病员。
-/

/- 接诊医疗机构须经卫生计生行政部门确认。将接诊医疗机构须经卫生计生行政部门确认表示为布尔判定。 -/
def isConfirmedReceivingHospital (hospital : Bool) (authorityConfirmed : Bool) : Bool := hospital && authorityConfirmed

theorem isConfirmedReceivingHospital_requires_hospital (hospital : Bool) (authorityConfirmed : Bool) (h : isConfirmedReceivingHospital hospital authorityConfirmed = true) : hospital = true := by
  simp only [isConfirmedReceivingHospital, Bool.and_eq_true] at h
  grind

example : isConfirmedReceivingHospital true true = true := by decide
example : isConfirmedReceivingHospital true false = false := by decide

/- 原文
第十四条　急救人员到达现场后应当按急救医疗规范要求及时实施救护，需要转送接诊医院治疗的，应向伤病员或其亲属说明情况，并征得伤病员或其亲属的同意。伤病员不能表达意愿，其亲属又不在事发现场的，由急救人员直接转送接诊医院治疗。
-/

/- 需要转送时通常说明情况并征得伤病员或亲属同意。将需要转送时通常说明情况并征得伤病员或亲属同意表示为布尔判定。 -/
def requiresTransferConsentProcedure (needsTransfer : Bool) (patientCanExpress : Bool) (relativePresent : Bool) : Bool := needsTransfer && (patientCanExpress || relativePresent)

theorem requiresTransferConsentProcedure_requires_needsTransfer (needsTransfer : Bool) (patientCanExpress : Bool) (relativePresent : Bool) (h : requiresTransferConsentProcedure needsTransfer patientCanExpress relativePresent = true) : needsTransfer = true := by
  simp only [requiresTransferConsentProcedure, Bool.and_eq_true] at h
  grind

example : requiresTransferConsentProcedure true false true = true := by decide
example : requiresTransferConsentProcedure true false false = false := by decide

/- 原文
第十六条　任何人发现需要急救的伤病员，有义务立即拨打"120"专线电话，向急救中心呼救。医务人员发现急、危、重伤病员，有义务予以急救。
-/

/- 发现需要急救者时立即向急救中心电话呼救的义务。将发现需要急救者时立即向急救中心电话呼救的义务表示为布尔判定。 -/
def requiresImmediateCall (foundPatient : Bool) (needsEmergencyHelp : Bool) : Bool := foundPatient && needsEmergencyHelp

theorem requiresImmediateCall_requires_foundPatient (foundPatient : Bool) (needsEmergencyHelp : Bool) (h : requiresImmediateCall foundPatient needsEmergencyHelp = true) : foundPatient = true := by
  simp only [requiresImmediateCall, Bool.and_eq_true] at h
  grind

example : requiresImmediateCall true true = true := by decide
example : requiresImmediateCall true false = false := by decide

/- 原文
第十八条　急救站应当严格按照物价部门核定的标准收取急救医疗费用。
-/

/- 急救站收费遵循物价部门核定标准。将急救站收费遵循物价部门核定标准表示为布尔判定。 -/
def usesApprovedFeeStandard (emergencyStation : Bool) (approvedRate : Bool) : Bool := emergencyStation && approvedRate

theorem usesApprovedFeeStandard_requires_emergencyStation (emergencyStation : Bool) (approvedRate : Bool) (h : usesApprovedFeeStandard emergencyStation approvedRate = true) : emergencyStation = true := by
  simp only [usesApprovedFeeStandard, Bool.and_eq_true] at h
  grind

example : usesApprovedFeeStandard true true = true := by decide
example : usesApprovedFeeStandard true false = false := by decide

/- 原文
第二十条　急救中心、急救站应当符合下列条件：
（一）按照规定配备具有执业资格的医师和护士；
（二）按规定配置急救医疗药品、器械、设备，并及时保养、维修和更新；
（三）按规定和需求配备救护车。救护车应当设置符合要求的通讯设备、急救设施，安装、使用统一的灯具、警报器和急救医疗标记；
（四）建立健全有关制度。急救中心应当按规定配备急救指挥车。
-/

/- 急救中心或急救站须建立健全有关制度。将急救中心或急救站须建立健全有关制度表示为布尔判定。 -/
def requiresInstitutionalRules (emergencyCenter : Bool) (emergencyStation : Bool) : Bool := emergencyCenter || emergencyStation

theorem requiresInstitutionalRules_of_condition (emergencyCenter : Bool) (emergencyStation : Bool) (h : emergencyStation = true) : requiresInstitutionalRules emergencyCenter emergencyStation = true := by
  simp [requiresInstitutionalRules, h]

example : requiresInstitutionalRules false true = true := by decide
example : requiresInstitutionalRules false false = false := by decide

/- 原文
第二十一条　有关部门应当按规定为社会急救医疗工作提供以下保障：
（一）电信部门应当保障"120"通信网络畅通，并及时向急救中心提供所需的信息、资料和技术服务；
（二）公安交通管理部门应当对执行急救任务的救护车辆优先放行，在确保安全的情况下允许通过禁行路段；
（三）公路交通管理部门应当对执行急救任务的救护车辆免收过路、过桥费。
-/

/- 执行急救任务的救护车辆免收过路过桥费。将执行急救任务的救护车辆免收过路过桥费表示为布尔判定。 -/
def exemptFromRoadBridgeTolls (ambulance : Bool) (onEmergencyAssignment : Bool) : Bool := ambulance && onEmergencyAssignment

theorem exemptFromRoadBridgeTolls_requires_ambulance (ambulance : Bool) (onEmergencyAssignment : Bool) (h : exemptFromRoadBridgeTolls ambulance onEmergencyAssignment = true) : ambulance = true := by
  simp only [exemptFromRoadBridgeTolls, Bool.and_eq_true] at h
  grind

example : exemptFromRoadBridgeTolls true true = true := by decide
example : exemptFromRoadBridgeTolls true false = false := by decide

/- 原文
第二十五条　对在社会急救医疗工作中成绩显著的单位、个人，市、区、县卫生计生行政部门应当给予表彰、奖励。
-/

/- 在社会急救医疗工作中成绩显著的单位或个人应获表彰奖励。将在社会急救医疗工作中成绩显著的单位或个人应获表彰奖励表示为布尔判定。 -/
def qualifiesForRecognition (unit : Bool) (individual : Bool) (outstandingService : Bool) : Bool := (unit || individual) && outstandingService

theorem qualifiesForRecognition_requires_outstandingService (unit : Bool) (individual : Bool) (outstandingService : Bool) (h : qualifiesForRecognition unit individual outstandingService = true) : outstandingService = true := by
  simp only [qualifiesForRecognition, Bool.and_eq_true] at h
  grind

example : qualifiesForRecognition false true true = true := by decide
example : qualifiesForRecognition true false false = false := by decide

/- 原文
第二十六条　急救中心、急救站违反本条例规定，有下列行为之一的，由市或者区、县卫生计生行政部门责令限期改正；逾期不改正的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分：
（一）不执行二十四小时应诊制的；
（二）5分钟内未派出救护人员和救护车的；
（三）未按规定配置、保养、维修社会急救医疗器械、设备的；
（四）未按规定做好急救医疗资料的登记、汇总、统计、保管和上报工作的。
-/

/- 急救中心或急救站被责令限期改正且逾期未改正时触发处分程序。将急救中心或急救站被责令限期改正且逾期未改正时触发处分程序表示为布尔判定。 -/
def triggersOverdueCorrectionDiscipline (correctionOrdered : Bool) (overdue : Bool) (stillUncorrected : Bool) : Bool := correctionOrdered && overdue && stillUncorrected

theorem triggersOverdueCorrectionDiscipline_requires_correctionOrdered (correctionOrdered : Bool) (overdue : Bool) (stillUncorrected : Bool) (h : triggersOverdueCorrectionDiscipline correctionOrdered overdue stillUncorrected = true) : correctionOrdered = true := by
  simp only [triggersOverdueCorrectionDiscipline, Bool.and_eq_true] at h
  grind

example : triggersOverdueCorrectionDiscipline true true true = true := by decide
example : triggersOverdueCorrectionDiscipline true true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市社会急救医疗条例»
