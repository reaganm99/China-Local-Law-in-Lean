import Std

/- 《长春市公共交通治安管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
-/

namespace LocalLaw.«吉林省».«长春市».«长春市公共交通治安管理条例»

/- 原文
第一条　为了加强公共交通治安管理，维护公共交通治安秩序，保障公共安全，保护乘客、公共交通经营者及其从业人员合法权益，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。以维护公共交通治安秩序和保障公共安全构成条文所列的两项目的。 -/
def transitPurposeRule (protectOrder protectSafety : Bool) : Bool :=
  protectOrder && protectSafety

theorem transitPurpose (protectOrder : Bool) :
    transitPurposeRule protectOrder false = false := by
  simp [transitPurposeRule]

example : transitPurposeRule true true = true := by decide
example : transitPurposeRule true false = false := by decide
example : transitPurposeRule false true = false := by decide

/- 原文
第三条　公共交通治安管理应当坚持以人为本、安全第一、预防为主、教育与处罚相结合的原则。
-/

/- 管理原则。同时体现预防为主以及教育与处罚相结合的原则。 -/
def transitPrinciplesRule (preventionFirst combineEducationAndSanctions : Bool) : Bool :=
  preventionFirst && combineEducationAndSanctions

theorem transitPrinciples (preventionFirst : Bool) :
    transitPrinciplesRule preventionFirst false = false := by
  simp [transitPrinciplesRule]

example : transitPrinciplesRule true true = true := by decide
example : transitPrinciplesRule true false = false := by decide
example : transitPrinciplesRule false true = false := by decide

/- 原文
第四条　市、县（市）、双阳区、九台区人民政府应当加强对本行政区域内公共交通治安管理工作的领导，统筹推进城乡公共交通治安防控体系建设，将应当由政府承担的公共交通治安管理经费列入本级财政预算。
-/

/- 财政预算。属于政府承担的公共交通治安管理经费应当列入本级财政预算。 -/
def localBudgetDutyRule (costBorneByGovernment includedInLocalBudget : Bool) : Bool :=
  !costBorneByGovernment || includedInLocalBudget

theorem localBudgetDuty (includedInLocalBudget : Bool) :
    localBudgetDutyRule true includedInLocalBudget = includedInLocalBudget := by
  simp [localBudgetDutyRule]

example : localBudgetDutyRule true true = true := by decide
example : localBudgetDutyRule true false = false := by decide
example : localBudgetDutyRule false false = true := by decide

/- 原文
第五条　市、县（市）、双阳区、九台区公安机关是本行政区域内公共交通治安管理的主管部门，负责公共交通治安管理工作，指导和监督公共交通经营者落实治安管理责任，维护公共交通治安秩序。
发展和改革、规划和自然资源、政务服务和数字化建设、文化广播电视和旅游、市场监督管理、应急管理、城市管理、城乡建设、交通运输、财政、教育、网信等部门和消防救援机构应当按照各自职责，做好公共交通治安管理的相关工作。
-/

/- 主管部门职责。主管公安机关应指导并监督公共交通经营者落实治安管理责任。 -/
def policeOversightRule (providesGuidance supervisesImplementation : Bool) : Bool :=
  providesGuidance && supervisesImplementation

theorem policeOversight (providesGuidance : Bool) :
    policeOversightRule providesGuidance false = false := by
  simp [policeOversightRule]

example : policeOversightRule true true = true := by decide
example : policeOversightRule true false = false := by decide
example : policeOversightRule false true = false := by decide

/- 原文
第七条　公共交通经营者的主要负责人为治安防范责任人。
公共交通经营者应当依法履行公共交通治安防范义务，将治安防范工作纳入管理目标，建立健全治安防范制度，落实治安防范措施，保障必需的投入。
-/

/- 经营者管理制度。经营者将防范工作纳入管理目标，并建立健全相关制度。 -/
def operatorGovernanceRule (inManagementObjectives hasManagementSystem : Bool) : Bool :=
  inManagementObjectives && hasManagementSystem

theorem operatorGovernance (inManagementObjectives : Bool) :
    operatorGovernanceRule inManagementObjectives false = false := by
  simp [operatorGovernanceRule]

example : operatorGovernanceRule true true = true := by decide
example : operatorGovernanceRule true false = false := by decide
example : operatorGovernanceRule false true = false := by decide

/- 原文
第十一条　公共交通经营者应当树立运营服从安全的理念，建立治安隐患排查和风险预警机制，落实巡查巡检责任，及时发现、消除可能影响公共交通安全的风险隐患，重大风险隐患应当及时向公安机关、交通运输等部门报告。
-/

/- 重大风险报告。重大风险隐患应当及时向公安机关、交通运输等部门报告。 -/
def majorRiskReportRule (hasMajorRisk timelyReportToDepartments : Bool) : Bool :=
  !hasMajorRisk || timelyReportToDepartments

theorem majorRiskReport (timelyReportToDepartments : Bool) :
    majorRiskReportRule true timelyReportToDepartments = timelyReportToDepartments := by
  simp [majorRiskReportRule]

example : majorRiskReportRule true true = true := by decide
example : majorRiskReportRule true false = false := by decide
example : majorRiskReportRule false false = true := by decide

/- 原文
第十八条　公共交通工具应当依法经检验合格，并按照国家有关标准配备安全锤、灭火器以及紧急报警、安全隔离、车门紧急开启、防盗等技术安全防范设施设备，设置明显的安全警示标志，任何单位和个人不得随意改动。
-/

/- 车辆检验与警示。公共交通工具应当依法经检验合格并设置明显的安全警示标志。 -/
def vehicleInspectionAndWarningRule (passedLawfulInspection hasVisibleWarnings : Bool) : Bool :=
  passedLawfulInspection && hasVisibleWarnings

theorem vehicleInspectionAndWarning (passedLawfulInspection : Bool) :
    vehicleInspectionAndWarningRule passedLawfulInspection false = false := by
  simp [vehicleInspectionAndWarningRule]

example : vehicleInspectionAndWarningRule true true = true := by decide
example : vehicleInspectionAndWarningRule true false = false := by decide
example : vehicleInspectionAndWarningRule false true = false := by decide

/- 原文
第二十条　城市轨道交通车站、汽车客运站应当对进站的人员、物品和公共交通工具实施安全检查。对拒不接受安全检查的，应当拒绝其进站、乘车。对安全检查发现的违禁物品和管制物品，应当予以扣留并立即向公安机关报告；发现涉嫌违法犯罪人员，应当及时向公安机关报告。
公安机关应当会同交通运输部门指导公共交通经营者开展安全检查工作，提高安全检查识别能力和效果，并推动落实国家有关安检互认、减少重复安检的规定。
-/

/- 行政机关协作。公安机关会同交通运输部门开展业务指导，并推动落实国家有关安检互认、减少重复安检的规定。 -/
def departmentCoordinationRule (jointOperatorGuidance promotesMutualRecognition : Bool) : Bool :=
  jointOperatorGuidance && promotesMutualRecognition

theorem departmentCoordination (jointOperatorGuidance : Bool) :
    departmentCoordinationRule jointOperatorGuidance false = false := by
  simp [departmentCoordinationRule]

example : departmentCoordinationRule true true = true := by decide
example : departmentCoordinationRule true false = false := by decide
example : departmentCoordinationRule false true = false := by decide

/- 原文
第二十一条　单位或者个人在公共交通工具、场站范围内举办或者实施可能引发客流规模聚集、影响公共交通运营治安管理秩序的活动或者行为的，应当征得公共交通经营者的同意，公共交通经营者应当采取相应处置措施，并向公安机关、交通运输等部门报告。举办大型群众性活动的，按照国务院《大型群众性活动安全管理条例》的规定执行。
-/

/- 活动事先同意。单位或个人在公共交通工具、场站范围内举办或者实施具有条文所述影响的活动或行为，应当取得经营者同意。 -/
def eventConsentRule (qualifyingEvent operatorConsent : Bool) : Bool :=
  !qualifyingEvent || operatorConsent

theorem eventConsent (operatorConsent : Bool) :
    eventConsentRule true operatorConsent = operatorConsent := by
  simp [eventConsentRule]

example : eventConsentRule true true = true := by decide
example : eventConsentRule true false = false := by decide
example : eventConsentRule false false = true := by decide

/- 原文
第二十三条　城市轨道交通、公共汽电车等公共交通经营者应当采取措施监测客流状况，遇有客流规模聚集、影响公共交通运营秩序的，应当及时采取疏散乘客和车辆、临时限制客流、临时封站、暂停运营等应急处置措施，同时向公安机关、交通运输等部门报告。
-/

/- 客流情况报告。客流规模聚集并影响运营秩序时，经营者同时报告公安机关、交通运输等部门。 -/
def crowdReportRule (crowdDisruptsOperations concurrentReportToDepartments : Bool) : Bool :=
  !crowdDisruptsOperations || concurrentReportToDepartments

theorem crowdReport (concurrentReportToDepartments : Bool) :
    crowdReportRule true concurrentReportToDepartments = concurrentReportToDepartments := by
  simp [crowdReportRule]

example : crowdReportRule true true = true := by decide
example : crowdReportRule true false = false := by decide
example : crowdReportRule false false = true := by decide

/- 原文
第二十五条　公共汽电车、出租汽车从业人员应当履行安全注意义务，发现乘客携带违禁物品和管制物品的，应当制止其乘车；制止无效的，及时向公安机关报告。
-/

/- 制止无效后报告。公共汽电车、出租汽车从业人员对条文所指乘车行为制止无效的，应及时报告公安机关。 -/
def driverReportRule (interventionFailed timelyPoliceReport : Bool) : Bool :=
  !interventionFailed || timelyPoliceReport

theorem driverReport (timelyPoliceReport : Bool) :
    driverReportRule true timelyPoliceReport = timelyPoliceReport := by
  simp [driverReportRule]

example : driverReportRule true true = true := by decide
example : driverReportRule true false = false := by decide
example : driverReportRule false false = true := by decide

/- 原文
第二十九条　市、县（市）、双阳区、九台区人民政府应当将公共交通治安管理纳入平安建设、诚信体系建设内容，建立公共交通治安管理协调机制，及时协调解决公共交通治安管理中的重大问题。
-/

/- 政府协调机制。将公共交通治安管理纳入平安建设、诚信体系建设，并建立协调机制。 -/
def governmentCoordinationRule (includedInBothPrograms hasCoordinationMechanism : Bool) : Bool :=
  includedInBothPrograms && hasCoordinationMechanism

theorem governmentCoordination (includedInBothPrograms : Bool) :
    governmentCoordinationRule includedInBothPrograms false = false := by
  simp [governmentCoordinationRule]

example : governmentCoordinationRule true true = true := by decide
example : governmentCoordinationRule true false = false := by decide
example : governmentCoordinationRule false true = false := by decide

/- 原文
第三十条　编制公共交通专项规划，应当综合考虑乘客流量、无障碍使用需求、治安状况、地理环境等因素，合理确定治安防范设施设备的建设规模、建设内容和建设水平。
-/

/- 专项规划考量。编制公共交通专项规划时，客流量和无障碍使用需求均须纳入综合考虑。 -/
def planningFactorsRule (considersPassengerVolume considersAccessibility : Bool) : Bool :=
  considersPassengerVolume && considersAccessibility

theorem planningFactors (considersPassengerVolume : Bool) :
    planningFactorsRule considersPassengerVolume false = false := by
  simp [planningFactorsRule]

example : planningFactorsRule true true = true := by decide
example : planningFactorsRule true false = false := by decide
example : planningFactorsRule false true = false := by decide

/- 原文
第三十一条　新建、改建或者扩建城市轨道交通建设工程涉及公共安全方面的，应当按照国家有关规定配套建设治安管理的设施设备、场地和用房等，并与城市轨道交通建设工程同步规划、同步设计、同步施工、同步验收、同步投入使用，并加强运行维护管理。
-/

/- 配套项目同步验收。涉及公共安全的城市轨道交通新建、改建或扩建工程，应与其配套治安管理设施同步验收。 -/
def concurrentAcceptanceRule (qualifyingRailProject acceptanceAtSameTime : Bool) : Bool :=
  !qualifyingRailProject || acceptanceAtSameTime

theorem concurrentAcceptance (acceptanceAtSameTime : Bool) :
    concurrentAcceptanceRule true acceptanceAtSameTime = acceptanceAtSameTime := by
  simp [concurrentAcceptanceRule]

example : concurrentAcceptanceRule true true = true := by decide
example : concurrentAcceptanceRule true false = false := by decide
example : concurrentAcceptanceRule false false = true := by decide

/- 原文
第三十二条　城市轨道交通工程项目可行性研究和初步设计文件中应当设置公共安全专篇，发展和改革、规划和自然资源等部门在审批时应当以书面形式听取同级公安机关、交通运输部门意见。
公共安全专篇内容应当包括公安业务用房、必要的治安管理设施设备、应对治安突发事件处置预案等。
-/

/- 审批书面征求意见。相关部门审批时，应以书面形式听取同级公安机关和交通运输部门意见。 -/
def writtenConsultationRule (approvalOfRailProjectDocuments consultsBothDepartmentsInWriting : Bool) : Bool :=
  !approvalOfRailProjectDocuments || consultsBothDepartmentsInWriting

theorem writtenConsultation (consultsBothDepartmentsInWriting : Bool) :
    writtenConsultationRule true consultsBothDepartmentsInWriting = consultsBothDepartmentsInWriting := by
  simp [writtenConsultationRule]

example : writtenConsultationRule true true = true := by decide
example : writtenConsultationRule true false = false := by decide
example : writtenConsultationRule false false = true := by decide

/- 原文
第三十六条　违反本条例规定，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
-/

/- 治安管理处罚机关。违反条例规定且构成违反治安管理行为的，由公安机关依法给予治安管理处罚。 -/
def policeSanctionRule (constitutesPublicOrderViolation lawfulSanctionByPolice : Bool) : Bool :=
  !constitutesPublicOrderViolation || lawfulSanctionByPolice

theorem policeSanction (lawfulSanctionByPolice : Bool) :
    policeSanctionRule true lawfulSanctionByPolice = lawfulSanctionByPolice := by
  simp [policeSanctionRule]

example : policeSanctionRule true true = true := by decide
example : policeSanctionRule true false = false := by decide
example : policeSanctionRule false false = true := by decide

/- 原文
第三十七条　公安机关等部门及其工作人员在公共交通治安管理中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
-/

/- 工作人员处分。管理工作中存在滥用职权、玩忽职守或徇私舞弊的，应依法给予处分。 -/
def officialDisciplineRule (qualifyingMisconduct lawfulDisciplinaryAction : Bool) : Bool :=
  !qualifyingMisconduct || lawfulDisciplinaryAction

theorem officialDiscipline (lawfulDisciplinaryAction : Bool) :
    officialDisciplineRule true lawfulDisciplinaryAction = lawfulDisciplinaryAction := by
  simp [officialDisciplineRule]

example : officialDisciplineRule true true = true := by decide
example : officialDisciplineRule true false = false := by decide
example : officialDisciplineRule false false = true := by decide

end LocalLaw.«吉林省».«长春市».«长春市公共交通治安管理条例»


/- 《长春市公共交通治安管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
-/

namespace LocalLaw.«吉林省».«长春市».«长春市公共交通治安管理条例».Extra19

/- 原文
第十九条　城市轨道交通车站、汽车客运站应当配备防毒面具、空气呼吸机、防爆毯、防爆罐、防护服等必要的防护防爆器材和装备。
-/

/- 站点必要防护装备义务。轨道交通车站和汽车客运站须配备必要的防护防爆器材。仅建模场所与配置义务。 -/
def publicTransitProtectiveEquipmentCompliance (urbanRailOrPassengerCoachStation necessaryProtectiveAndExplosionProtectionEquipment : Bool) : Bool :=
  !(urbanRailOrPassengerCoachStation) || (necessaryProtectiveAndExplosionProtectionEquipment)
theorem publicTransitProtectiveEquipmentComplianceRequired (necessaryProtectiveAndExplosionProtectionEquipment : Bool) :
    publicTransitProtectiveEquipmentCompliance true necessaryProtectiveAndExplosionProtectionEquipment = true ↔ necessaryProtectiveAndExplosionProtectionEquipment = true := by
  simp [publicTransitProtectiveEquipmentCompliance]
example : publicTransitProtectiveEquipmentCompliance true true = true := by decide
example : publicTransitProtectiveEquipmentCompliance true false = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市公共交通治安管理条例».Extra19
