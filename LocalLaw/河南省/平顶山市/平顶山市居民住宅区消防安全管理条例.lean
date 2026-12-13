import Std

/- 《平顶山市居民住宅区消防安全管理条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2023-10-23，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市居民住宅区消防安全管理条例»

/- 原文
第三条　居民住宅区消防安全管理贯彻预防为主、防消结合的方针，按照政府领导、部门监管、单位负责、居民参与、科技支撑的原则，实行消防安全责任制，增强居民住宅区火灾防控能力。
-/

/- 消防安全原则。方针同时包含预防为主和防消结合 -/
def preventionPolicyRule (preventionFirst preventionAndResponse : Bool) := preventionFirst && preventionAndResponse
theorem preventionPolicy (preventionFirst : Bool) : preventionPolicyRule preventionFirst false = false := by simp [preventionPolicyRule]
example : preventionPolicyRule true true = true := by decide
example : preventionPolicyRule false true = false := by decide

/- 原文
第八条　消防救援机构依法实施居民住宅区消防安全综合监管，履行下列消防安全职责：
（一）加强消防法律、法规的宣传，督促、指导有关单位做好消防宣传教育工作；
（二）指导乡镇人民政府、街道办事处和负有消防安全监督管理职责的部门开展消防安全检查；
（三）对居民住宅区中性质重要、功能复杂、规模大、消防安全技术要求高的消防安全重点单位开展消防监督检查；
（四）负责居民住宅区火灾扑救、火灾事故调查工作；
（五）受理消防安全违法行为的举报、投诉；
（六）法律、法规规定的其他消防安全职责。
-/

/- 第一项、第五项。综合监管职责包括宣传消防法律法规及受理消防安全违法举报投诉 -/
def rescueAgencyDutiesRule (publicizedLaw acceptedReports : Bool) := publicizedLaw && acceptedReports
theorem rescueAgencyDuties (publicizedLaw : Bool) : rescueAgencyDutiesRule publicizedLaw false = false := by simp [rescueAgencyDutiesRule]
example : rescueAgencyDutiesRule true true = true := by decide
example : rescueAgencyDutiesRule false true = false := by decide

/- 原文
第九条　公安机关应当履行下列消防安全职责：
（一）负责查处消防救援机构依法移送的消防违法行为；
（二）协助开展火灾扑救中消防车辆通行、停靠保障以及火灾扑救现场及周边道路的交通管制、指挥、疏导工作；
（三）公安派出所对居民住宅区的物业服务企业、村（居）民委员会履行消防安全职责的情况开展日常消防监督检查。
-/

/- 第一项。公安机关负责查处消防救援机构依法移送的消防违法行为 -/
def referredViolationRule (lawfullyReferred investigated : Bool) := !lawfullyReferred || investigated
theorem referredViolation (investigated : Bool) : referredViolationRule true investigated = investigated := by simp [referredViolationRule]
example : referredViolationRule true false = false := by decide
example : referredViolationRule false false = true := by decide

/- 原文
第十条　住房城乡建设部门应当履行下列消防安全职责：
（一）按照有关规定做好居民住宅区特殊建设工程的消防设计审查、消防验收以及其他建设工程的消防验收备案、抽查；
（二）依法对居民住宅区建设工程中的建设单位、设计单位、施工单位、工程监理单位等责任主体遵守消防法律、法规的情况进行监督检查；
（三）指导、督促物业服务企业按照法律规定和合同约定履行消防安全职责；
（四）指导业主依照有关规定使用专项维修资金对共用的消防设施进行维修、更新和改造；
（五）负责居民住宅外墙保温材料的监督管理；
（六）法律、法规规定的其他消防安全职责。
-/

/- 第四项。住房城乡建设部门指导业主依规使用专项维修资金处理共用消防设施 -/
def maintenanceFundGuidanceRule (guidesFundUse coversCommonFacilityWorks : Bool) := guidesFundUse && coversCommonFacilityWorks
theorem maintenanceFundGuidance (guidesFundUse : Bool) : maintenanceFundGuidanceRule guidesFundUse false = false := by simp [maintenanceFundGuidanceRule]
example : maintenanceFundGuidanceRule true true = true := by decide
example : maintenanceFundGuidanceRule false true = false := by decide

/- 原文
第十一条　村（居）民委员会应当履行下列消防安全职责：
（一）确定消防安全管理人员，落实消防安全网格化管理工作，健全消防安全制度；
（二）制定防火安全公约，开展群众性自防自救工作，组织村（居）民开展灭火和应急疏散演练，协助开展消防宣传教育活动；
（三）开展防火检查；
（四）按照规定建立微型消防站，配备必要的消防器材；
（五）协助消防救援机构及有关部门进行火灾扑救、火灾现场保护和火灾事故处理；
（六）对空巢老人和独居残疾人、瘫痪病人等人员登记造册，帮助其排查消除火灾隐患；
（七）法律、法规规定的其他消防安全职责。
-/

/- 第二项。村（居）民委员会应制定防火安全公约并协助开展消防宣传教育 -/
def committeeEducationRule (adoptedCovenant assistedEducation : Bool) := adoptedCovenant && assistedEducation
theorem committeeEducation (adoptedCovenant : Bool) : committeeEducationRule adoptedCovenant false = false := by simp [committeeEducationRule]
example : committeeEducationRule true true = true := by decide
example : committeeEducationRule false true = false := by decide

/- 原文
第十二条　居民住宅区的物业服务企业或者管理单位应当履行下列消防安全责任：
（一）实行逐级消防安全责任制和岗位消防安全责任制，明确具体部门或者人员负责消防安全管理工作，成立志愿消防队伍，制定并落实管理区域的消防安全制度和操作规程；
（二）配合相关部门开展消防工作，按照法律规定和物业服务合同约定落实消防安全防范服务事项；
（三）开展消防安全宣传教育，在显著位置设置固定消防安全知识宣传设施，对物业服务企业员工进行消防安全培训，指导、督促业主和物业使用人遵守消防安全管理规定，定期向业主委员会、业主、物业使用人通报消防安全情况，提示消防安全风险；
（四）按照规定建立微型消防站，配备必要的消防器材；
（五）制定灭火和应急疏散预案，每年至少开展一次消防演练；
（六）每年对建筑共用消防设施至少进行一次全面检测，每月至少进行一次防火检查，每日进行防火巡查，及时发现和消除火灾隐患；
（七）对管理区域内的共用消防设施、器材及消防安全标志进行维护管理，确保完好有效；保障疏散通道、安全出口、消防车道畅通，保障消防车作业场地不被占用；
（八）督促业主、物业使用人履行消防安全义务，对业主、物业使用人违反消防安全管理规定的行为予以劝阻、制止，不听劝阻、制止的，及时向负有消防安全监督管理职责的部门报告；
（九）法律、法规规定的其他消防安全责任。
没有物业服务企业或者管理单位的居民住宅区，乡镇人民政府、街道办事处和村（居）民委员会应当组织业主委员会或者业主、物业使用人签订防火协议，确定消防安全管理人，按照规定和约定履行消防安全管理责任；居民住宅区涉及有关单位的，单位应当予以协助。
-/

/- 第一款第八项。业主或物业使用人不听劝阻、制止的，物业服务企业或管理单位及时向监管部门报告 -/
def managementReportRule (disregardedIntervention promptlyReported : Bool) := !disregardedIntervention || promptlyReported
theorem managementReport (promptlyReported : Bool) : managementReportRule true promptlyReported = promptlyReported := by simp [managementReportRule]
example : managementReportRule true false = false := by decide
example : managementReportRule false false = true := by decide

/- 原文
第十三条　居民住宅区的业主大会、业主委员会应当履行下列消防安全职责：
（一）督促业主、物业使用人遵守消防安全管理规定，落实防火安全公约和物业服务合同约定的消防安全事项；
（二）监督物业服务企业或者其他管理人落实消防安全防范服务事项；
（三）配合村（居）民委员会依法履行消防安全自治管理职责；
（四）依法审核、列支、筹集专项维修资金用于共用消防设施的维修、更新和改造；
（五）法律、法规规定的其他消防安全职责。
-/

/- 第二、三项。业主大会、业主委员会监督物业防范服务并配合村（居）委履行消防安全自治管理职责 -/
def ownersOversightRule (oversawServices cooperatedWithCommittee : Bool) := oversawServices && cooperatedWithCommittee
theorem ownersOversight (oversawServices : Bool) : ownersOversightRule oversawServices false = false := by simp [ownersOversightRule]
example : ownersOversightRule true true = true := by decide
example : ownersOversightRule false true = false := by decide

/- 原文
第十四条　居民住宅区的业主、物业使用人应当依法履行下列消防安全责任：
（一）遵守所在居民住宅区消防安全公约和消防安全管理规定的消防安全事项；
（二）按照自然资源和规划部门批准或者不动产权证书载明的用途使用建筑；
（三）按照规定承担消防设施维护保养、更新和改造的相关费用；
（四）维护消防安全，保护消防设施，预防火灾，及时报告火警；
（五）法律、法规规定的其他消防安全责任。
-/

/- 第二项。建筑在有批准或不动产权证书记载用途的情形下，应按相应用途使用 -/
def buildingUseRule (documentedUseApplies useConforms : Bool) := !documentedUseApplies || useConforms
theorem buildingUse (useConforms : Bool) : buildingUseRule true useConforms = useConforms := by simp [buildingUseRule]
example : buildingUseRule true false = false := by decide
example : buildingUseRule false false = true := by decide

/- 原文
第十五条　供水、供电、供气、供热、通信等专业运营单位依法对居民住宅区内由其管理的设施设备消防安全负责，并定期进行检查和维护。
-/

/- 定期检查和维护。专业运营单位对所管理设施设备定期检查及维护 -/
def utilityMaintenanceRule (regularInspection regularMaintenance : Bool) := regularInspection && regularMaintenance
theorem utilityMaintenance (regularInspection : Bool) : utilityMaintenanceRule regularInspection false = false := by simp [utilityMaintenanceRule]
example : utilityMaintenanceRule true true = true := by decide
example : utilityMaintenanceRule false true = false := by decide

/- 原文
第十六条　市、县（市）、石龙区人民政府应当将公共消防设施与其他公共基础设施统一规划、统一设计、同步建设，做好消防救援站、市政消火栓、消防取水设施、智慧消防系统等公共消防设施及消防装备的规划、建设工作。
-/

/- 公共设施统筹。公共消防设施与其他公共基础设施统一规划、统一设计和同步建设 -/
def coordinateInfrastructureRule (jointPlanning jointDesign simultaneousConstruction : Bool) := jointPlanning && jointDesign && simultaneousConstruction
theorem coordinateInfrastructure (synchronized : Bool) : coordinateInfrastructureRule true true synchronized = synchronized := by simp [coordinateInfrastructureRule]
example : coordinateInfrastructureRule true true true = true := by decide
example : coordinateInfrastructureRule true false true = false := by decide

/- 原文
第二十条　物业服务企业或者管理单位应当在居民住宅区的出入口、电梯口、防火门等醒目位置，设置提示火灾危险性、安全逃生路线、安全出口、消防设施器材使用方法的明显标志和警示标语；在疏散通道以及消火栓、灭火器、防火门、防火卷帘等消防设施器材附近，设置禁止占用、遮挡的明显标志；在消防车通道和消防车登高作业场地设置明显标志，实行划线管理，并保持畅通。
-/

/- 第一处标志设置要求。物业服务企业或管理单位须在醒目位置设置明显标志及警示标语 -/
def visibleWarningsRule (visibleSigns warningSlogans : Bool) := visibleSigns && warningSlogans
theorem visibleWarnings (visibleSigns : Bool) : visibleWarningsRule visibleSigns false = false := by simp [visibleWarningsRule]
example : visibleWarningsRule true true = true := by decide
example : visibleWarningsRule false true = false := by decide

/- 原文
第二十五条　用于居住的出租房屋应当以原设计为居住空间的卧室或者起居室为最小出租单位，不得分隔搭建后出租。
出租人与承租人应当约定双方的消防安全责任，出租人应当保证出租房屋符合消防安全管理规定，承租人应当在其使用范围内履行消防安全责任。
用于居住的出租房屋作为集体宿舍使用的，承租人应当按照规定办理相关手续，明确消防安全管理人，履行消防安全管理职责，配备相应的消防设施、器材。出租人应当对承租人履行消防安全职责的情况进行监督。
-/

/- 第三款第一句的手续要求。作为集体宿舍使用的居住出租房，承租人须依规办理相关手续 -/
def dormitoryFormalitiesRule (usedAsCollectiveDormitory formalitiesCompleted : Bool) := !usedAsCollectiveDormitory || formalitiesCompleted
theorem dormitoryFormalities (formalitiesCompleted : Bool) : dormitoryFormalitiesRule true formalitiesCompleted = formalitiesCompleted := by simp [dormitoryFormalitiesRule]
example : dormitoryFormalitiesRule true false = false := by decide
example : dormitoryFormalitiesRule false false = true := by decide

/- 原文
第三十四条　平顶山高新技术产业开发区管委会、平顶山市城乡一体化示范区管委会根据市人民政府的授权，依据本条例做好本辖区居民住宅区消防安全管理工作。
-/

/- 两管委会的属地管理。两管委会根据市人民政府授权依据条例做好辖区内管理 -/
def fireManagementDelegationRule (municipallyAuthorized localManagementPerformed : Bool) := !municipallyAuthorized || localManagementPerformed
theorem fireManagementDelegation (localManagementPerformed : Bool) : fireManagementDelegationRule true localManagementPerformed = localManagementPerformed := by simp [fireManagementDelegationRule]
example : fireManagementDelegationRule true false = false := by decide
example : fireManagementDelegationRule false false = true := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市居民住宅区消防安全管理条例»
