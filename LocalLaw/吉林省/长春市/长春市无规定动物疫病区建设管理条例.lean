import Std

/- 《长春市无规定动物疫病区建设管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2023-04-24，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
-/

namespace LocalLaw.«吉林省».«长春市».«长春市无规定动物疫病区建设管理条例»

/- 原文
第一条　为了加强无规定动物疫病区的建设管理，预防、控制、净化、消灭动物疫病，促进养殖业发展，防控人畜共患传染病，保障公共卫生安全和人体健康，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的管理与产业目标。加强建设管理并促进养殖业发展 -/
def zoneManagementPurpose (strengthensManagement promotesHusbandry : Bool) : Bool :=
  strengthensManagement && promotesHusbandry

theorem zoneManagementPurposeRequiresPromotesHusbandry (strengthensManagement : Bool) : zoneManagementPurpose strengthensManagement false = false := by
  cases strengthensManagement <;> decide

example : zoneManagementPurpose true true = true := by decide
example : zoneManagementPurpose true false = false := by decide

/- 原文
第三条　本条例所称动物，是指家畜、家禽和人工饲养、捕获的其他动物。
本条例所称动物产品，是指动物的肉、生皮、原毛、绒、脏器、脂、血液、精液、卵、胚胎、骨、蹄、头、角、筋以及可能传播动物疫病的奶、蛋等。
本条例所称规定动物疫病，是指国家、省规定重点控制或者消灭的动物疫病。
本条例所称无规定动物疫病区（以下简称无疫区），是指具有天然屏障或者采取人工措施，在一定期限内没有发生规定的一种或者几种动物疫病，并经国务院农业农村主管部门验收合格的区域。
-/

/- 第一款所称动物的范围。家畜、家禽及人工饲养或捕获的其他动物纳入定义 -/
def animalInScope (livestockOrPoultry otherRaisedOrCaptured : Bool) : Bool :=
  livestockOrPoultry || otherRaisedOrCaptured

theorem animalInScopeRejectsNeither : animalInScope false false = false := by decide

example : animalInScope false true = true := by decide
example : animalInScope false false = false := by decide

/- 原文
第四条　市、县（市）区人民政府负责对无疫区建设管理工作的领导，健全动物疫病预防控制机构、动物卫生监督机构和乡（镇）人民政府、涉及畜牧兽医工作的街道办事处的畜牧兽医机构；加强基层动物防疫队伍建设，保障人员编制落实；加强动物防疫体系建设，采取有效措施，稳定基层机构队伍，制定并组织实施动物疫病防治规划。
乡（镇）人民政府、涉及畜牧兽医工作的街道办事处负责组织群众做好本辖区内的动物疫病预防与控制工作，居（村）民委员会应当予以协助。
-/

/- 第二款居（村）民委员会职责。乡镇或有关街道组织辖区工作时，居村民委员会协助 -/
def localCommitteeCooperation (localGovernmentOrganizes committeeAssists : Bool) : Bool :=
  !localGovernmentOrganizes || committeeAssists

theorem localCommitteeCooperationOnTrigger (committeeAssists : Bool) : localCommitteeCooperation true committeeAssists = committeeAssists := by
  cases committeeAssists <;> decide

example : localCommitteeCooperation true true = true := by decide
example : localCommitteeCooperation true false = false := by decide

/- 原文
第五条　畜牧兽医主管部门负责本行政区域内无疫区的建设管理工作。
市、县（市）区人民政府成立防治动物重大疫病指挥机构，畜牧兽医、发展和改革、公安、财政、交通、卫生健康、林业和园林、市场监管、海关等成员单位按照各自职责做好相关工作。
卫生健康和畜牧兽医、野生动物保护等主管部门应当健全人畜共患传染病防治协作机制。
市、县（市）、双阳区和九台区动物卫生监督机构，负责动物、动物产品的检疫工作。
动物疫病预防控制机构，承担动物疫病的监测、检测、诊断、流行病学调查、疫情报告，以及其他预防、控制、规定动物疫病净化、消灭等技术工作。
乡（镇）人民政府、街道办事处的畜牧兽医机构应当配合畜牧兽医主管部门做好本辖区的规定动物疫病预防控制、动物检疫、重大动物疫情处理、畜牧兽医行业政策宣传**、**技术推广等工作，并组织村级动物防疫人员和养殖企业兽医人员做好动物免疫接种、疫情监测和报告。
-/

/- 第一款区域管理职责。畜牧兽医主管部门承担本行政区域的建设管理 -/
def regionalManagementAssignment (isRegionalLivestockAuthority managesZoneConstruction : Bool) : Bool :=
  !isRegionalLivestockAuthority || managesZoneConstruction

theorem regionalManagementAssignmentOnTrigger (managesZoneConstruction : Bool) : regionalManagementAssignment true managesZoneConstruction = managesZoneConstruction := by
  cases managesZoneConstruction <;> decide

example : regionalManagementAssignment true true = true := by decide
example : regionalManagementAssignment true false = false := by decide

/- 原文
第六条　市、县（市）区人民政府应当将无疫区建设纳入本级国民经济和社会发展规划及年度计划，并将规定动物疫病预防、监测、控制、净化、消灭、检疫、无害化处理场所、无疫区建设和运行、监督管理以及畜牧兽医医疗卫生津贴所需经费，重大规定动物疫病疫情确认、疫区封锁、扑杀及其补偿、消毒、无害化处理、疫源追踪、疫情监测、物资储备等应急经费列入本级财政预算。
-/

/- 建设纳入规划和计划。无疫区建设同时纳入本级发展规划及年度计划 -/
def zonePlansComplete (inDevelopmentPlan inAnnualPlan : Bool) : Bool :=
  inDevelopmentPlan && inAnnualPlan

theorem zonePlansCompleteRequiresInAnnualPlan (inDevelopmentPlan : Bool) : zonePlansComplete inDevelopmentPlan false = false := by
  cases inDevelopmentPlan <;> decide

example : zonePlansComplete true true = true := by decide
example : zonePlansComplete true false = false := by decide

/- 原文
第七条　市、县（市）区人民政府及其有关部门应当采取多种形式，广泛宣传无疫区建设管理和动物防疫相关法律、法规，鼓励、支持社会组织、企事业单位等社会力量参与无疫区建设和动物防疫相关活动。
市、县（市）区人民政府应当采取措施，鼓励和支持社会力量参与动物防疫活动，动物防疫社会化组织和个人可以依法从事免疫注射、清洗消毒、检测诊断、无害化处理和协助动物检疫等活动。
对在无疫区建设管理和动物防疫工作中做出显著贡献的单位和个人，市、县（市）区、乡（镇）人民政府及有关部门应当按照国家和省有关规定给予表彰、奖励。
有关单位应当依法为动物防疫人员缴纳工伤保险费。对因参与动物防疫工作致病、致残、死亡的人员，按照国家有关规定给予补助或者抚恤。
-/

/- 第四款工伤保险缴费。有关单位依法为动物防疫人员缴纳工伤保险费 -/
def staffInjuryInsurance (isRelevantEmployer paysStaffInjuryInsurance : Bool) : Bool :=
  !isRelevantEmployer || paysStaffInjuryInsurance

theorem staffInjuryInsuranceOnTrigger (paysStaffInjuryInsurance : Bool) : staffInjuryInsurance true paysStaffInjuryInsurance = paysStaffInjuryInsurance := by
  cases paysStaffInjuryInsurance <;> decide

example : staffInjuryInsurance true true = true := by decide
example : staffInjuryInsurance true false = false := by decide

/- 原文
第八条　对从事规定动物疫病预防、检疫、监督检查、现场处理疫情以及在工作中接触动物疫病病原体的人员，有关单位应当按照国家规定，采取有效的卫生防护、医疗保健措施，给予畜牧兽医医疗卫生津贴等相关待遇。
-/

/- 津贴等待遇。符合条款人员范围时有关单位按照国家规定给予津贴等待遇 -/
def staffAllowanceCompliance (workerCovered allowanceProvided : Bool) : Bool :=
  !workerCovered || allowanceProvided

theorem staffAllowanceComplianceOnTrigger (allowanceProvided : Bool) : staffAllowanceCompliance true allowanceProvided = allowanceProvided := by
  cases allowanceProvided <;> decide

example : staffAllowanceCompliance true true = true := by decide
example : staffAllowanceCompliance true false = false := by decide

/- 原文
第十条　市、县（市）区人民政府应当根据本行政区域的无疫区建设规划和国家《无规定动物疫病区管理技术规范》规定的标准，建立和完善与无疫区建设管理和运行相适应的兽医系统实验室、人工屏障、冷链体系、追溯体系等基础设施；建设无疫区规定动物疫病防治信息化管理平台。
-/

/- 信息化管理平台建设。市、县（市）区人民政府应建设规定的信息化管理平台 -/
def zonePlatformDuty (isResponsibleGovernment platformEstablished : Bool) : Bool :=
  !isResponsibleGovernment || platformEstablished

theorem zonePlatformDutyOnTrigger (platformEstablished : Bool) : zonePlatformDuty true platformEstablished = platformEstablished := by
  cases platformEstablished <;> decide

example : zonePlatformDuty true true = true := by decide
example : zonePlatformDuty true false = false := by decide

/- 原文
第十二条　在本市行政区域的主要交通入口和动物饲养、交易集中区域的明显位置，设立无疫区警示标志。警示标志由市畜牧兽医主管部门统一规划，所在县（市）区人民政府负责设置、管理。
经省人民政府批准，市畜牧兽医主管部门在进出本市行政区域的重要交通入口设立动物卫生监督检查站，作为动物、动物产品输入本市行政区域的指定通道。
-/

/- 第一款警示标志管理分工。市主管部门统一规划且所在地政府设置管理 -/
def warningSignAdministration (centrallyPlanned locallyInstalledAndManaged : Bool) : Bool :=
  centrallyPlanned && locallyInstalledAndManaged

theorem warningSignAdministrationRequiresLocallyInstalledAndManaged (centrallyPlanned : Bool) : warningSignAdministration centrallyPlanned false = false := by
  cases centrallyPlanned <;> decide

example : warningSignAdministration true true = true := by decide
example : warningSignAdministration true false = false := by decide

/- 原文
第十四条　市、县（市）区人民政府应当按照国家、省有关规定建设动物隔离场，对输入无疫区的相关易感动物以及省外引进的种用、乳用动物进行隔离检疫。
-/

/- 隔离场建设职责。市、县（市）区人民政府按国家、省有关规定建设动物隔离场 -/
def isolationFacilityDuty (isResponsibleGovernment buildsFacilityUnderRules : Bool) : Bool :=
  !isResponsibleGovernment || buildsFacilityUnderRules

theorem isolationFacilityDutyOnTrigger (buildsFacilityUnderRules : Bool) : isolationFacilityDuty true buildsFacilityUnderRules = buildsFacilityUnderRules := by
  cases buildsFacilityUnderRules <;> decide

example : isolationFacilityDuty true true = true := by decide
example : isolationFacilityDuty true false = false := by decide

/- 原文
第十五条　县（市）区、乡（镇）人民政府、相关街道办事处应当加强村级动物防疫员队伍建设，设立村级防疫室，配备相应的防疫设备、器械，对动物防疫员的劳动报酬应当与免疫任务、免疫质量挂钩，与当地收入水平相适应，并按照国家规定采取有效的卫生防护和医疗保健措施。
-/

/- 村级防疫员报酬。报酬与免疫任务和质量挂钩，且与当地收入水平相适应 -/
def villageWorkerPayRule (linkedToTasksAndQuality alignedWithLocalIncome : Bool) : Bool :=
  linkedToTasksAndQuality && alignedWithLocalIncome

theorem villageWorkerPayRuleRequiresAlignedWithLocalIncome (linkedToTasksAndQuality : Bool) : villageWorkerPayRule linkedToTasksAndQuality false = false := by
  cases linkedToTasksAndQuality <;> decide

example : villageWorkerPayRule true true = true := by decide
example : villageWorkerPayRule true false = false := by decide

/- 原文
第十八条　动物饲养场、动物隔离场所、动物屠宰加工场所、动物和动物产品无害化处理场所，应当符合国家有关动物防疫条件规定，由其开办单位或者个人向畜牧兽医主管部门提出申请，并取得动物防疫条件合格证。
动物饲养场、动物隔离场所、动物屠宰加工场所、动物和动物产品无害化处理场所开办的单位或者个人，应当在每年1月底前将上一年的动物防疫条件情况和防疫制度执行情况向发证机关报告。
经营动物、动物产品的集贸市场，应当具备国家规定的动物防疫条件，并接受畜牧兽医主管部门的监督检查。
市、县（市）区人民政府应当根据本地情况，决定在城市特定区域禁止家畜家禽活体交易。
-/

/- 第二款年度报告。每年一月底前向发证机关报告上一年条件和制度执行情况 -/
def annualConditionsReport (containsBothPriorYearTopics sentToIssuerByJanuaryEnd : Bool) : Bool :=
  containsBothPriorYearTopics && sentToIssuerByJanuaryEnd

theorem annualConditionsReportRequiresSentToIssuerByJanuaryEnd (containsBothPriorYearTopics : Bool) : annualConditionsReport containsBothPriorYearTopics false = false := by
  cases containsBothPriorYearTopics <;> decide

example : annualConditionsReport true true = true := by decide
example : annualConditionsReport true false = false := by decide

/- 原文
第十九条　动物饲养、屠宰、经营、隔离以及动物产品生产、经营、加工、贮藏等有关场所实行消毒制度。
动物交易市场应当在休市后立即进行清理消毒；动物屠宰加工场所、动物产品加工场应当每日进行清空消毒；动物产品冷藏场所应当每月清空消毒一次，冷冻场所应当每六个月至少清空消毒一次，并做好记录，以备监督检查与追溯。
-/

/- 第二款记录要求。相关场所做好记录供监督检查与追溯 -/
def siteRecordsDuty (isCoveredSite keepsRequiredRecords : Bool) : Bool :=
  !isCoveredSite || keepsRequiredRecords

theorem siteRecordsDutyOnTrigger (keepsRequiredRecords : Bool) : siteRecordsDuty true keepsRequiredRecords = keepsRequiredRecords := by
  cases keepsRequiredRecords <;> decide

example : siteRecordsDuty true true = true := by decide
example : siteRecordsDuty true false = false := by decide

/- 原文
第二十二条　本市行政区域内饲养的动物应当实行舍饲圈养或者在划定的区域内放养。饲养家畜家禽的单位和个人，应当采取相应防疫措施，防止动物疫病传播。
-/

/- 第一句饲养方式。舍饲圈养或在划定区域内放养 -/
def permittedHusbandryMode (housedOrEnclosed grazesInDesignatedArea : Bool) : Bool :=
  housedOrEnclosed || grazesInDesignatedArea

theorem permittedHusbandryModeRejectsNeither : permittedHusbandryMode false false = false := by decide

example : permittedHusbandryMode false true = true := by decide
example : permittedHusbandryMode false false = false := by decide

/- 原文
第二十四条　禁止屠宰、经营、运输下列动物和生产、经营、加工、贮藏、运输下列动物产品：
（一）封锁疫区内与所发生动物疫病有关的；
（二）疫区内易感染的；
（三）依法应当检疫而未经检疫或者检疫不合格的；
（四）染疫或者疑似染疫的；
（五）病死或者死因不明的；
（六）其他不符合国务院农业农村主管部门有关动物防疫规定的。
因实施集中无害化处理需要暂存、运输动物和动物产品并按照规定采取防疫措施的，不适用前款规定。
-/

/- 末款禁令例外适用条件。因集中无害化处理需要暂存或运输，且已按规定采取防疫措施 -/
def centralDisposalException (storageOrTransportNeededForCentralDisposal requiredMeasuresTaken : Bool) : Bool :=
  storageOrTransportNeededForCentralDisposal && requiredMeasuresTaken

theorem centralDisposalExceptionRequiresRequiredMeasuresTaken (storageOrTransportNeededForCentralDisposal : Bool) : centralDisposalException storageOrTransportNeededForCentralDisposal false = false := by
  cases storageOrTransportNeededForCentralDisposal <;> decide

example : centralDisposalException true true = true := by decide
example : centralDisposalException true false = false := by decide

/- 原文
第二十五条　市、县（市）区人民政府应当根据上级重大动物疫情应急预案和本地区实际，制定本行政区域重大动物疫情的应急预案，报上一级畜牧兽医主管部门备案，并抄送上一级应急管理部门。畜牧兽医主管部门按照不同动物疫病病种、流行特点和危害程度，分别制定实施方案。
重大动物疫情应急预案和实施方案根据疫情状况及时调整。
-/

/- 第一款预案报送。预案报上一级畜牧兽医主管部门备案并抄送上一级应急管理部门 -/
def emergencyPlanFiling (filedWithHigherLivestockAuthority copiedToHigherEmergencyAuthority : Bool) : Bool :=
  filedWithHigherLivestockAuthority && copiedToHigherEmergencyAuthority

theorem emergencyPlanFilingRequiresCopiedToHigherEmergencyAuthority (filedWithHigherLivestockAuthority : Bool) : emergencyPlanFiling filedWithHigherLivestockAuthority false = false := by
  cases filedWithHigherLivestockAuthority <;> decide

example : emergencyPlanFiling true true = true := by decide
example : emergencyPlanFiling true false = false := by decide

/- 原文
第二十七条　重大动物疫情发生后，畜牧兽医主管部门应当立即划定疫点、疫区和受威胁区，调查疫源，并向本级人民政府提出启动重大动物疫情应急指挥系统、应急预案和对疫区实行封锁的建议，有关人民政府应当立即作出决定。
对重大动物疫情应急处理实行属地管理、分级负责，按照应急预案确定的疫情等级，由市、县（市）区人民政府对疫点、疫区和受威胁区采取相应的应急控制措施。
-/

/- 第一款政府决定程序。有关政府收到主管部门的建议后应立即作出决定 -/
def promptGovernmentDecision (receivedDepartmentRecommendation decidedImmediately : Bool) : Bool :=
  !receivedDepartmentRecommendation || decidedImmediately

theorem promptGovernmentDecisionOnTrigger (decidedImmediately : Bool) : promptGovernmentDecision true decidedImmediately = decidedImmediately := by
  cases decidedImmediately <;> decide

example : promptGovernmentDecision true true = true := by decide
example : promptGovernmentDecision true false = false := by decide

/- 原文
第三十条　畜牧兽医主管部门，组织开展创建动物疫病净化示范场及无规定动物疫病小区。
鼓励从事动物饲养、生产的单位和个人，开展动物疫病及人畜共患传染病净化。
-/

/- 第一款创建组织职责。主管部门组织示范场及无规定动物疫病小区创建 -/
def demonstrationCreationDuty (isLivestockAuthority organizesBothCreationPrograms : Bool) : Bool :=
  !isLivestockAuthority || organizesBothCreationPrograms

theorem demonstrationCreationDutyOnTrigger (organizesBothCreationPrograms : Bool) : demonstrationCreationDuty true organizesBothCreationPrograms = organizesBothCreationPrograms := by
  cases organizesBothCreationPrograms <;> decide

example : demonstrationCreationDuty true true = true := by decide
example : demonstrationCreationDuty true false = false := by decide

/- 原文
第三十二条　输入到无疫区内的动物、动物产品，货主应当按照国务院农业农村主管部门的规定向输入地动物卫生监督机构申报检疫，经检疫合格的，方可进入。
-/

/- 输入申报和准入。货主向输入地动物卫生监督机构申报，检疫合格方可进入 -/
def entryAfterInspection (declaredToDestinationAuthority passedInspection : Bool) : Bool :=
  declaredToDestinationAuthority && passedInspection

theorem entryAfterInspectionRequiresPassedInspection (declaredToDestinationAuthority : Bool) : entryAfterInspection declaredToDestinationAuthority false = false := by
  cases declaredToDestinationAuthority <;> decide

example : entryAfterInspection true true = true := by decide
example : entryAfterInspection true false = false := by decide

/- 原文
第三十三条　市、县（市）、双阳区和九台区动物卫生监督机构应当向依法设立的屠宰加工场所派驻（出）官方兽医实施检疫。屠宰加工场所应当提供与检疫工作相适应的官方兽医驻场检疫室、工作室和检疫操作台等设施。
进入屠宰加工场所的待宰动物应当附有动物检疫证明并加施有符合规定的畜禽标识。
屠宰加工场所应当严格执行动物入场查验登记、待宰巡查等制度，查验进场待宰动物的动物检疫证明和畜禽标识。
官方兽医应当检查待宰动物健康状况，在动物屠宰过程中开展同步检疫和必要的实验室疫病检测，并填写屠宰检疫记录。
官方兽医应当回收进入屠宰加工场所待宰动物附有的动物检疫证明，并将有关信息上传至动物检疫管理系统。回收的动物检疫证明保存期限不得少于十二个月。
-/

/- 末款检疫证明保存期限。回收的检疫证明至少保存十二个月 -/
def certificateRetentionMeetsMinimum (months : Nat) : Prop :=
  12 ≤ months

theorem retentionNeedsTwelveMonths (months : Nat)
    (h : certificateRetentionMeetsMinimum months) : 12 ≤ months := h

example : certificateRetentionMeetsMinimum 12 := by unfold certificateRetentionMeetsMinimum; decide
example : ¬ certificateRetentionMeetsMinimum 11 := by unfold certificateRetentionMeetsMinimum; decide

/- 原文
第三十四条　经检疫不合格的动物、动物产品，由官方兽医出具检疫处理通知单，货主或者屠宰加工场所应当在畜牧兽医主管部门的监督下按照国家有关规定处理。
市、县（市）、双阳区和九台区动物卫生监督机构应当及时向本级畜牧兽医主管部门报告检疫不合格情况。
-/

/- 第二款检疫不合格报告。列举的监督机构及时向本级主管部门报告检疫不合格情况 -/
def failedInspectionReport (isCoveredInspectionFailure reportedPromptlyToSameLevelAuthority : Bool) : Bool :=
  !isCoveredInspectionFailure || reportedPromptlyToSameLevelAuthority

theorem failedInspectionReportOnTrigger (reportedPromptlyToSameLevelAuthority : Bool) : failedInspectionReport true reportedPromptlyToSameLevelAuthority = reportedPromptlyToSameLevelAuthority := by
  cases reportedPromptlyToSameLevelAuthority <;> decide

example : failedInspectionReport true true = true := by decide
example : failedInspectionReport true false = false := by decide

/- 原文
第三十五条　经航空、铁路、道路、水路运输动物、动物产品时，托运人托运时应当提供检疫证明；没有检疫证明的，承运人不得承运。
从事动物运输的单位、个人以及车辆，应当向所在地县（市）区畜牧兽医主管部门备案，妥善保存行程路线和托运人提供的动物名称、检疫证明编号、数量等信息。
运载工具在装载前和卸载后应当及时清洗、消毒。
-/

/- 第一款承运条件。所列运输方式承运时须有托运人提供的检疫证明 -/
def animalCarriageCertificate (isCoveredCarriage consignorSuppliedCertificate : Bool) : Bool :=
  !isCoveredCarriage || consignorSuppliedCertificate

theorem animalCarriageCertificateOnTrigger (consignorSuppliedCertificate : Bool) : animalCarriageCertificate true consignorSuppliedCertificate = consignorSuppliedCertificate := by
  cases consignorSuppliedCertificate <;> decide

example : animalCarriageCertificate true true = true := by decide
example : animalCarriageCertificate true false = false := by decide

/- 原文
第三十七条　无害化处理场应当建立独立的洗消中心，安装视频监控设备。配备与生产规模相适应的执业兽医或者动物防疫技术人员。对相关人员进行有关法律、法规、专业技术、安全防护等相关知识和技能的培训。
-/

/- 人员培训。无害化处理场对相关人员开展规定培训 -/
def disposalPersonnelTraining (isCoveredWorker receivedRequiredTraining : Bool) : Bool :=
  !isCoveredWorker || receivedRequiredTraining

theorem disposalPersonnelTrainingOnTrigger (receivedRequiredTraining : Bool) : disposalPersonnelTraining true receivedRequiredTraining = receivedRequiredTraining := by
  cases receivedRequiredTraining <;> decide

example : disposalPersonnelTraining true true = true := by decide
example : disposalPersonnelTraining true false = false := by decide

/- 原文
第三十九条　在江河、湖泊、水库等水域的动物尸体以及动物产品，由所在地县（市）区人民政府组织打捞收集、处理及溯源。
在城市公共场所和乡村的动物尸体以及动物产品，由所在地街道办事处、乡（镇）人民政府组织收集、处理并溯源。
在野外环境发现的死亡野生动物，由所在地野生动物保护主管部门收集、处理。
在动物诊疗、科研、教学活动中产生的病死动物、动物病理组织和污染物，由动物诊疗机构、科研单位、教学单位负责处理。
-/

/- 第一款水域的组织职责。所列水域发现动物尸体或动物产品，由所在地县（市）区政府组织收集、处理及溯源 -/
def waterwayCollectionAssignment (coveredFindingInWaterway countyGovernmentOrganizes : Bool) : Bool :=
  !coveredFindingInWaterway || countyGovernmentOrganizes

theorem waterwayCollectionAssignmentOnTrigger (countyGovernmentOrganizes : Bool) : waterwayCollectionAssignment true countyGovernmentOrganizes = countyGovernmentOrganizes := by
  cases countyGovernmentOrganizes <;> decide

example : waterwayCollectionAssignment true true = true := by decide
example : waterwayCollectionAssignment true false = false := by decide

/- 原文
第四十一条　畜牧兽医主管部门根据动物疫病预防、控制需要，经本级人民政府批准，可以在车站、机场等场所派驻官方兽医或者工作人员。
-/

/- 派驻批准。主管部门根据防控需要且经本级政府批准，可在所列场所派驻人员 -/
def stationStaffDeployment (deploymentNeeded approvedBySameLevelGovernment : Bool) : Bool :=
  deploymentNeeded && approvedBySameLevelGovernment

theorem stationStaffDeploymentRequiresApprovedBySameLevelGovernment (deploymentNeeded : Bool) : stationStaffDeployment deploymentNeeded false = false := by
  cases deploymentNeeded <;> decide

example : stationStaffDeployment true true = true := by decide
example : stationStaffDeployment true false = false := by decide

/- 原文
第四十三条　畜牧兽医主管部门及其工作人员不得从事与动物防疫有关的经营性活动，进行监督检查不得收取任何费用。
-/

/- 监督检查收费禁止。进行监督检查不得收取任何费用 -/
def inspectionFeeCompliance (conductsSupervisoryInspection chargesNoFees : Bool) : Bool :=
  !conductsSupervisoryInspection || chargesNoFees

theorem inspectionFeeComplianceOnTrigger (chargesNoFees : Bool) : inspectionFeeCompliance true chargesNoFees = chargesNoFees := by
  cases chargesNoFees <;> decide

example : inspectionFeeCompliance true true = true := by decide
example : inspectionFeeCompliance true false = false := by decide

/- 原文
第五十一条　畜牧兽医主管部门、动物卫生监督机构、动物疫病预防控制机构及其工作人员，以及其他参与动物疫病防控的工作人员，在无规定动物疫病区建设管理和动物防疫工作中，违反法律、法规有关规定的，由本级人民政府或者有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 第一项行政处理。列举主体违反法律法规规定时，由本级政府或有关部门责令改正并通报批评 -/
def administrativeResponseComplete (orderedCorrection circulatedCriticism : Bool) : Bool :=
  orderedCorrection && circulatedCriticism

theorem administrativeResponseCompleteRequiresCirculatedCriticism (orderedCorrection : Bool) : administrativeResponseComplete orderedCorrection false = false := by
  cases orderedCorrection <;> decide

example : administrativeResponseComplete true true = true := by decide
example : administrativeResponseComplete true false = false := by decide

/- 原文
第五十三条　实验动物防疫有特殊要求的，按照实验动物管理的有关规定执行。
-/

/- 特别管理规定适用。实验动物防疫有特殊要求时，按照实验动物管理有关规定执行 -/
def laboratoryAnimalSpecialRules (hasSpecialRequirements followsLaboratoryAnimalRules : Bool) : Bool :=
  !hasSpecialRequirements || followsLaboratoryAnimalRules

theorem laboratoryAnimalSpecialRulesOnTrigger (followsLaboratoryAnimalRules : Bool) : laboratoryAnimalSpecialRules true followsLaboratoryAnimalRules = followsLaboratoryAnimalRules := by
  cases followsLaboratoryAnimalRules <;> decide

example : laboratoryAnimalSpecialRules true true = true := by decide
example : laboratoryAnimalSpecialRules true false = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市无规定动物疫病区建设管理条例»
