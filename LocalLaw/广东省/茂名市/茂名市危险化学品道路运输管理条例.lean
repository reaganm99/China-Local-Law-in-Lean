import Std

/- 《茂名市危险化学品道路运输管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2020-10-28，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市危险化学品道路运输管理条例»

/- 原文
第一条　为了加强危险化学品道路运输管理，保障人民群众生命、财产安全，保护环境，根据《中华人民共和国安全生产法》《中华人民共和国道路运输条例》《危险化学品安全管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。本条例兼顾加强管理、保障生命和财产安全以及环境保护。 -/
def statedAims (management life property environment : Bool) : Bool :=
  management && life && property && environment

theorem environment_required_for_stated_aims (management life property : Bool) :
    statedAims management life property false = false := by
  simp [statedAims]

example : statedAims true true true true = true := by decide
example : statedAims true true true false = false := by decide

/- 原文
第六条　市、区（县级市）人民政府应当将危险化学品道路运输管理工作所需经费纳入年度本级财政预算。
-/

/- 年度财政预算。市和区（县级市）人民政府分别将管理工作经费纳入年度本级财政预算。 -/
def budgetEntryValid (includesNeededFunds currentAnnualBudget sameGovernmentLevel : Bool) : Bool :=
  includesNeededFunds && currentAnnualBudget && sameGovernmentLevel

theorem wrong_level_excluded (included annual : Bool) :
    budgetEntryValid included annual false = false := by
  simp [budgetEntryValid]

example : budgetEntryValid true true true = true := by decide
example : budgetEntryValid true false true = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市危险化学品道路运输管理条例»


/- 《茂名市危险化学品道路运输管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2020-10-28，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市危险化学品道路运输管理条例».Extra2

/- 原文
第二条　本条例适用于本市行政区域内从事危险化学品道路运输、装卸和相关服务，以及相关监督管理活动。
本条例所称危险化学品道路运输，是指使用专用车辆通过道路运输危险化学品的作业全过程。
本条例所称专用车辆，是指符合特定技术条件和要求，从事危险化学品道路运输的载货汽车。
本条例所称危险化学品是指国务院有关部门依法确定并公布的危险化学品目录范围内的物品。
法律、法规对剧毒化学品、民用爆炸物品的道路运输另有规定的，从其规定。
-/

/- 第一款。市域内的道路运输、装卸、相关服务和监督管理活动属于本条例的活动范围 -/
def activityInScope (inCity roadTransport loading relatedService supervision : Bool) : Bool :=
  inCity && (roadTransport || loading || relatedService || supervision)

theorem activityInScope_criterion (a b c d : Bool) : activityInScope false a b c d = false := by
  rfl

example : activityInScope true false false false true = true := by decide
example : activityInScope false true true true true = false := by decide

/- 原文
第三条　危险化学品道路运输管理，应当坚持安全第一、预防为主、综合治理、便利运输的原则，大力推广现代信息科技管理手段，保障危险化学品道路运输有序、安全。
-/

/- 管理原则。危险化学品道路运输管理应兼顾安全第一、预防为主、综合治理和便利运输 -/
def managementPrinciples (safetyFirst prevention integratedGovernance transportConvenience : Bool) : Bool :=
  safetyFirst && prevention && integratedGovernance && transportConvenience

theorem managementPrinciples_criterion (p g c : Bool) : managementPrinciples false p g c = false := by
  rfl

example : managementPrinciples true true true true = true := by decide
example : managementPrinciples true true true false = false := by decide

/- 原文
第八条　从事危险化学品道路运输的企业或者单位是危险化学品道路运输安全的责任主体，其主要负责人对本企业或者单位的危险化学品道路运输安全工作全面负责。
-/

/- 责任主体和主要负责人。从事危险化学品道路运输的企业或单位是安全责任主体，其主要负责人负全面责任 -/
inductive SafetyResponsibility where
  | operatingOrganization
  | principalOfOperatingOrganization
  | otherPerson

def safetyObligations (r : SafetyResponsibility) : Bool × Bool :=
  match r with
  | .operatingOrganization => (true, false)
  | .principalOfOperatingOrganization => (false, true)
  | .otherPerson => (false, false)

theorem principalAndOrganization :
    (safetyObligations .operatingOrganization).1 = true ∧
    (safetyObligations .principalOfOperatingOrganization).2 = true :=
  ⟨rfl, rfl⟩

example : safetyObligations .principalOfOperatingOrganization = (false, true) := by decide
example : safetyObligations .otherPerson = (false, false) := by decide

/- 原文
第十条　从事危险化学品道路运输的企业或者单位应当具备法律、法规等规定的条件，并依法取得危险货物道路运输许可。
通过道路运输危险化学品的，托运人应当委托依法取得相应类别危险货物道路运输许可的企业承运。
-/

/- 两款的许可条件。运输企业或单位须符合规定条件并依法取得许可，托运人须委托取得相应类别许可的企业 -/
def transportLicenseConditions (statutoryConditions licensed matchingCategory carrierIsEnterprise : Bool) : Bool :=
  statutoryConditions && licensed && matchingCategory && carrierIsEnterprise

theorem transportLicenseConditions_criterion (s l e : Bool) : transportLicenseConditions s l false e = false := by
  cases s <;> cases l <;> rfl

example : transportLicenseConditions true true true true = true := by decide
example : transportLicenseConditions true true false true = false := by decide

/- 原文
第十一条　危险化学品道路运输企业或者单位应当建立健全安全生产责任制、从业人员管理制度、教育培训制度、车辆管理及车辆动态监控制度、停车场管理制度、应急救援预案制度、安全生产作业规程、安全事故报告和处理制度等安全生产管理制度和职业卫生管理制度。
-/

/- 列明的制度和规程。运输企业或单位须建立安全生产责任、从业人员、教育培训、车辆管理和动态监控、停车场、应急救援预案、安全生产作业规程、事故报告处理及职业卫生管理制度 -/
def managementSystems (responsibility personnel training vehicles vehicleMonitoring parking emergencyPlan procedures accidentHandling occupationalHealth : Bool) : Bool :=
  responsibility && personnel && training && vehicles && vehicleMonitoring && parking &&
    emergencyPlan && procedures && accidentHandling && occupationalHealth

theorem managementSystems_criterion (r p t v m k e s h : Bool) : managementSystems r p t v m k e s false h = false := by
  simp [managementSystems]

example : managementSystems true true true true true true true true true true = true := by decide
example : managementSystems true true true true true true true true false true = false := by decide

/- 原文
第十二条　危险化学品道路运输企业或者单位聘用的从事危险化学品道路运输的驾驶人员、装卸管理人员、押运人员等从业人员，应当依法取得相应从业资格证。
-/

/- 从业资格。运输企业或单位聘用的驾驶、装卸管理、押运等从业人员须依法取得相应从业资格证 -/
def qualificationRequirement (engagedInTransport legallyCertified matchingRole : Bool) : Bool :=
  !engagedInTransport || (legallyCertified && matchingRole)

theorem qualificationRequirement_criterion (matchesRole : Bool) : qualificationRequirement true true matchesRole = matchesRole := by
  rfl

example : qualificationRequirement true true true = true := by decide
example : qualificationRequirement true true false = false := by decide

/- 原文
第十四条　危险化学品道路运输企业或者单位应当使用按国家标准生产并经检验合格的专用车辆及设备，确保使用的专用车辆及设备与承运的危险化学品的性质、重量相匹配。
危险化学品道路运输企业或者单位应当按照国家有关规定，维护和管理专用车辆，确保专用车辆技术条件符合国家标准的要求。
使用罐式专用车辆从事危险化学品道路运输的企业或者单位应当保持罐体完好，不得非法更换、改装或者加装，并按规定做好罐体的定期检验。
常压罐式专用车辆罐体存在严重缺陷或者事故损坏需维修的，应由具备资格的企业按国家标准及技术条件进行维修并经具备资质的检验检测机构检验合格。
-/

/- 第一款的检验合格要求。承运企业或单位须使用经检验合格的专用车辆及设备 -/
def vehicleEquipmentInspection (vehiclePassed equipmentPassed : Bool) : Bool :=
  vehiclePassed && equipmentPassed

theorem vehicleEquipmentInspection_criterion (equipmentPassed : Bool) : vehicleEquipmentInspection true equipmentPassed = equipmentPassed := by
  rfl

example : vehicleEquipmentInspection true true = true := by decide
example : vehicleEquipmentInspection true false = false := by decide

/- 原文
第十五条　危险化学品道路运输企业或者单位应当为专用车辆安装符合国家和省相关标准的卫星定位装置等动态监控装置。鼓励运输企业或者单位为专用车辆安装防碰撞装置及其他先进的车辆安全运行监控技术装备。
危险化学品道路运输企业或者单位应当确保卫星定位装置等动态监控设备运行正常，并按照国家规定妥善保存动态监控数据。
-/

/- 第二款的数据保存要求。运输企业或单位应按国家规定妥善保存动态监控数据，且应确保相关设备正常运行 -/
def monitoringAdministration (equipmentOperating storageCompliant : Bool) : Bool :=
  equipmentOperating && storageCompliant

theorem monitoringAdministration_criterion (storage : Bool) : monitoringAdministration true storage = storage := by
  rfl

example : monitoringAdministration true true = true := by decide
example : monitoringAdministration true false = false := by decide

/- 原文
第十六条　危险化学品道路运输企业或者单位应当配备专职动态监控人员。动态监控人员在工作期间，应当严格遵守动态监控制度，实时分析、处理专用车辆行驶动态信息，及时提醒纠正违法驾驶行为，不得擅自离开工作岗位。
-/

/- 配备专职人员和不得擅离岗位。运输企业或单位须配备专职动态监控人员，工作人员在工作期间不得擅离岗位 -/
def monitoringStaffing (hasDedicatedStaff onDuty leftWithoutAuthorization : Bool) : Bool :=
  hasDedicatedStaff && !(onDuty && leftWithoutAuthorization)

theorem monitoringStaffing_criterion : monitoringStaffing true true true = false := by
  rfl

example : monitoringStaffing true true false = true := by decide
example : monitoringStaffing true true true = false := by decide

/- 原文
第十八条　危险化学品道路运输企业或者单位的专用停车场应当设置相应的消防、安全防护设施，实行封闭管理，分类、分区停放，并设立明显的警示标志，不得妨碍居民生活和威胁公共安全。
-/

/- 居民生活和公共安全边界。专用停车场不得妨碍居民生活或威胁公共安全 -/
def parkingImpact (interferesWithResidents threatensPublicSafety : Bool) : Bool :=
  !interferesWithResidents && !threatensPublicSafety

theorem parkingImpact_criterion (interference : Bool) : parkingImpact interference false = !interference := by
  cases interference <;> rfl

example : parkingImpact false false = true := by decide
example : parkingImpact true false = false := by decide

/- 原文
第二十条　危险化学品道路运输企业或者单位应当到具有污染物处理能力的机构对常压罐体进行清洗（置换）作业。废气、污水等污染物应当集中收集，消除污染，不得超标排放，污染环境。
鼓励有条件的危险化学品道路运输企业或者单位建设具有污染物处理能力的罐体清洗场所，并对社会开放。
-/

/- 第一款清洗机构及排放义务。常压罐体清洗应委托具有污染物处理能力的机构，并集中收集污染物、消除污染、避免超标排放和污染环境 -/
def cleaningEnvironmentalDuties (qualifiedTreatment centralizedCollection pollutionAbated excessiveDischarge environmentalPollution : Bool) : Bool :=
  qualifiedTreatment && centralizedCollection && pollutionAbated && !excessiveDischarge && !environmentalPollution

theorem cleaningEnvironmentalDuties_criterion (pollutes : Bool) : cleaningEnvironmentalDuties true true true true pollutes = false := by
  rfl

example : cleaningEnvironmentalDuties true true true false false = true := by decide
example : cleaningEnvironmentalDuties true true true true false = false := by decide

/- 原文
第二十一条　市、区（县级市）公安机关应当依法确定本辖区专用车辆限制通行的区域、路段和时间，设置明显标志，并于实施前十五日予以公布。未经公安机关批准，专用车辆不得进入限制通行的区域。
-/

/- 第一款的公告期限。公安机关应于限制通行实施前十五日公布有关措施 -/
def timelyTrafficNotice (announcementDay effectiveDay : Nat) : Bool :=
  decide (announcementDay + 15 ≤ effectiveDay)

theorem noticeFifteenDaysBoundary (effectiveDay : Nat) (h : 15 ≤ effectiveDay) :
    timelyTrafficNotice (effectiveDay - 15) effectiveDay = true ∧
    timelyTrafficNotice (effectiveDay - 14) effectiveDay = false := by
  simp [timelyTrafficNotice]
  omega

example : timelyTrafficNotice 5 20 = true := by decide
example : timelyTrafficNotice 6 20 = false := by decide

/- 原文
第二十四条　负责危险化学品装卸作业的企业或者单位应当建立充装、装卸的查验、记录制度及安全生产责任制，严格落实充装、装卸各项安全操作规程，不得超限超载充装。
负责危险化学品装卸作业的企业或者单位可以采取预约等方式，合理安排专用车辆分批次进行装卸作业，减少专用车辆等候装卸的时间。
-/

/- 第一款的制度义务。装卸作业企业或单位须建立充装及装卸的查验和记录制度，并建立安全生产责任制 -/
def handlingManagementSystems (checking recording responsibility : Bool) : Bool :=
  checking && recording && responsibility

theorem handlingManagementSystems_criterion (recorded : Bool) : handlingManagementSystems true recorded true = recorded := by
  cases recorded <;> rfl

example : handlingManagementSystems true true true = true := by decide
example : handlingManagementSystems true false true = false := by decide

/- 原文
第二十八条　从事危险化学品道路运输、装卸的企业或者单位应当配合人民政府相关主管部门做好茂名市危险化学品道路运输安全信息化管理平台的建设工作，及时录入真实、有效、完整的信息。
-/

/- 平台建设和录入义务。运输、装卸企业或单位应配合主管部门建设信息化平台，并及时录入真实、有效、完整的信息 -/
def platformInformation (cooperates timely truthful valid complete : Bool) : Bool :=
  cooperates && timely && truthful && valid && complete

theorem platformInformation_criterion (cooperation timely truthful valid : Bool) : platformInformation cooperation timely truthful valid false = false := by
  simp [platformInformation]

example : platformInformation true true true true true = true := by decide
example : platformInformation true true true true false = false := by decide

/- 原文
第二十九条　危险化学品道路运输企业或者单位应当制作危险化学品道路运输电子运单，并将运单信息报送危险化学品道路运输监管信息系统共享。特殊情况需要使用纸质运单的，需加盖企业公章。
-/

/- 电子运单及特殊情况下的纸质运单。制作电子运单并报送监管系统共享，特殊情况需用纸质运单时须盖企业公章 -/
inductive Waybill where
  | electronic (created sharedWithRegulator : Bool)
  | paper (specialNeed companySeal : Bool)

def waybillCompliant : Waybill → Bool
  | .electronic created shared => created && shared
  | .paper needed sealed => needed && sealed

theorem paperWaybillNeedsSeal (needed : Bool) :
    waybillCompliant (.paper needed false) = false := by
  cases needed <;> rfl

example : waybillCompliant (.paper true true) = true := by decide
example : waybillCompliant (.electronic true false) = false := by decide

/- 原文
第三十条　交通运输、应急管理、住房城乡建设主管部门和公安机关对从事危险化学品运输、装卸的企业或者单位填报的资料、数据等信息应当加强互认共享，避免重复索要。
-/

/- 信息互认共享义务。有关主管部门及公安机关应对运输、装卸企业或单位填报的信息互认共享，避免重复索要 -/
def agencyInformationPractice (mutualRecognition sharing duplicateRequest : Bool) : Bool :=
  mutualRecognition && sharing && !duplicateRequest

theorem agencyInformationPractice_criterion (duplicate : Bool) : agencyInformationPractice true true duplicate = !duplicate := by
  rfl

example : agencyInformationPractice true true false = true := by decide
example : agencyInformationPractice true true true = false := by decide

/- 原文
第三十一条　交通运输、应急管理、住房城乡建设主管部门和公安机关的执法人员实施检查监督时，可以向从事危险化学品运输、装卸的企业或者单位及其相关管理人员了解情况，查阅、复制有关资料。但是，应当保守被检查单位和个人的商业秘密，并妥善保管相关单位和个人的资料，防止信息外泄。
-/

/- 检查监督时的保密和资料保管义务。执法人员实施检查监督时，应保守被检查单位及个人的商业秘密并妥善保管相关资料 -/
def inspectionConfidentiality (inspecting protectsBusinessSecrets safeguardsMaterials : Bool) : Bool :=
  !inspecting || (protectsBusinessSecrets && safeguardsMaterials)

theorem inspectionConfidentiality_criterion (safeguards : Bool) : inspectionConfidentiality true false safeguards = false := by
  rfl

example : inspectionConfidentiality true true true = true := by decide
example : inspectionConfidentiality true false true = false := by decide

/- 原文
第三十二条　应急管理部门负责危险化学品生产、储存企业装卸的监督管理;交通运输主管部门负责危险化学品港口储存企业装卸的监督管理;住房城乡建设主管部门负责城镇燃气企业装卸的监督管理。
-/

/- 装卸监督管理分工。生产和一般储存企业由应急管理部门监管，港口储存企业由交通运输主管部门监管，城镇燃气企业由住房城乡建设主管部门监管 -/
inductive HandlingSector where
  | productionOrNonPortStorage
  | portStorage
  | urbanGas
  deriving DecidableEq

inductive HandlingAuthority where
  | emergencyManagement
  | transport
  | housingUrbanRuralDevelopment
  deriving DecidableEq

def handlingAuthority : HandlingSector → HandlingAuthority
  | .productionOrNonPortStorage => .emergencyManagement
  | .portStorage => .transport
  | .urbanGas => .housingUrbanRuralDevelopment

theorem portStorageTransportAuthority :
    handlingAuthority .portStorage = .transport := rfl

example : handlingAuthority .urbanGas = .housingUrbanRuralDevelopment := by decide
example : handlingAuthority .portStorage ≠ .emergencyManagement := by decide

/- 原文
第三十七条　市、区（县级市）人民政府以及化工产业园区应当建立或者整合本区域危险化学品事故应急救援队伍，加强事故应急救援物资储备。
-/

/- 应急组织和物资职责。市、区（县级市）政府和化工产业园区应建立或整合本区救援队伍，并加强救援物资储备 -/
def rescuePreparedness (establishesTeam integratesTeam strengthensSupplies : Bool) : Bool :=
  (establishesTeam || integratesTeam) && strengthensSupplies

theorem rescuePreparedness_criterion (supplies : Bool) : rescuePreparedness false true supplies = supplies := by
  rfl

example : rescuePreparedness false true true = true := by decide
example : rescuePreparedness false true false = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市危险化学品道路运输管理条例».Extra2
