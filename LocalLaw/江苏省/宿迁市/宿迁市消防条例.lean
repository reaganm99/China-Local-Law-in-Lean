import Std

/- 《宿迁市消防条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市消防条例»

/- 原文
第七条　市、县（区）人民政府相关部门应当按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，督促本行业、本领域相关单位落实消防安全主体责任。
新兴行业、领域的消防安全行业管理职责不明确的，由市、县（区）人民政府按照业务相近的原则依法确定消防安全行业管理部门。
-/

/- 新兴行业、领域消防安全行业管理部门的确定。新兴行业或领域的消防安全行业管理职责不明确时，由市、县（区）人民政府按照业务相近原则依法确定管理部门 -/
def emergingSectorDesignation
    (emerging unclear lawfulDesignation similarBusinessBasis : Prop) : Prop :=
  emerging ∧ unclear → lawfulDesignation ∧ similarBusinessBasis

theorem emergingSector_designation_required
    {emerging unclear lawfulDesignation similarBusinessBasis : Prop}
    (rule : emergingSectorDesignation emerging unclear lawfulDesignation similarBusinessBasis)
    (hEmerging : emerging) (hUnclear : unclear) :
    lawfulDesignation ∧ similarBusinessBasis :=
  rule ⟨hEmerging, hUnclear⟩

example : emergingSectorDesignation True True True True :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ emergingSectorDesignation True True True False := by
  intro rule
  exact (emergingSector_designation_required rule trivial trivial).2

example : emergingSectorDesignation True False False False :=
  fun h => False.elim h.2

/- 原文
第四十四条　住房和城乡建设、消防监管部门应当优化消防设计审查、消防验收、备案和投入使用、营业前消防安全检查协同、审批管理标准统一和审批结果衔接的工作机制。
消防监管部门在开展消防监督检查时，发现建设工程未按照规定进行消防设计审查、消防验收、备案和抽查的，属于住房和城乡建设部门职责的，应当告知住房和城乡建设部门，由住房和城乡建设部门依法查处。
-/

/- 消防监督检查中发现建设工程消防审验等程序违规后的部门衔接。消防监管部门在监督检查中发现建设工程存在条文规定的程序违规且事项属于住房和城乡建设部门职责时，应告知该部门，由该部门依法查处 -/
def inspectionReferral
    (foundDuringInspection proceduralViolation withinConstructionJurisdiction
      fireAuthorityNotified constructionAuthorityHandledLawfully : Prop) : Prop :=
  foundDuringInspection ∧ proceduralViolation ∧ withinConstructionJurisdiction →
    fireAuthorityNotified ∧ constructionAuthorityHandledLawfully

theorem inspection_findings_require_referral_and_handling
    {foundDuringInspection proceduralViolation withinConstructionJurisdiction
      fireAuthorityNotified constructionAuthorityHandledLawfully : Prop}
    (rule : inspectionReferral foundDuringInspection proceduralViolation
      withinConstructionJurisdiction fireAuthorityNotified constructionAuthorityHandledLawfully)
    (found : foundDuringInspection) (violation : proceduralViolation)
    (jurisdiction : withinConstructionJurisdiction) :
    fireAuthorityNotified ∧ constructionAuthorityHandledLawfully :=
  rule ⟨found, violation, jurisdiction⟩

example : inspectionReferral True True True True True :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ inspectionReferral True True True False True := by
  intro rule
  exact (inspection_findings_require_referral_and_handling rule trivial trivial trivial).1

end LocalLaw.«江苏省».«宿迁市».«宿迁市消防条例»


/- 《宿迁市消防条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市消防条例».Extra21

/- 原文
第二十一条　物业服务企业应当采取下列保障本物业服务区域消防安全的措施：
（一）承接物业项目时，对共用消防设施、器材和疏散通道、安全出口、消防车通道、消防车登高操作场地等进行查验并做好记录，对发现的问题及时报告住房和城乡建设、消防监管等部门；
（二）确定消防安全管理人，建立健全消防安全制度、消防安全操作规程和消防档案，落实消防安全措施；
（三）制定灭火和应急疏散预案，定期开展防火巡查和消防演练，及时消除火灾隐患；
（四）法律、法规规定和物业服务合同约定的其他措施。
-/

/- 承接物业项目的查验记录与报告。物业企业承接项目时应查验并记录，发现问题及时向有关部门报告 -/
def propertyAcceptanceReporting (propertyServiceEnterprise acceptingProject checkedAndRecorded issuesFound promptlyReported : Bool) : Bool :=
  propertyServiceEnterprise && acceptingProject && checkedAndRecorded && (!issuesFound || promptlyReported)

theorem propertyAcceptanceReportingBoundary :
    propertyAcceptanceReporting true true true true true = true ∧ propertyAcceptanceReporting true true true true false = false := by decide

example : propertyAcceptanceReporting true true true true true = true := by decide
example : propertyAcceptanceReporting true true true true false = false := by decide

/- 原文
第二十八条　从事木材加工、家具生产的经营场所应当按照规定配备必要的消防设施器材和粉尘防爆型电气设备，落实锯切、打磨、喷漆等工序消防安全操作规程，制定消防应急预案并定期开展演练。
-/

/- 经营场所的应急预案及演练职责。木材加工或家具生产场所制定应急预案并定期演练 -/
def woodworkingBusinessEmergencyPlan (woodProcessing furnitureProduction emergencyPlan periodicDrills : Bool) : Bool :=
  (woodProcessing || furnitureProduction) && emergencyPlan && periodicDrills

theorem woodworkingBusinessEmergencyPlanBoundary :
    woodworkingBusinessEmergencyPlan true true true true = true ∧ woodworkingBusinessEmergencyPlan true true true false = false := by decide

example : woodworkingBusinessEmergencyPlan true true true true = true := by decide
example : woodworkingBusinessEmergencyPlan true true true false = false := by decide

/- 原文
第三十条　福利院、养老机构（含老年人照料设施）、婴幼儿照护服务机构、母婴照料服务机构、未成年人校外培训或者托管机构等经营服务场所，现行消防技术标准未强制要求设置火灾自动报警系统、自动灭火系统的，鼓励产权人、管理人或者使用人在服务对象居住和主要活动的区域安装具有联网功能的火灾探测报警器、声光报警装置、简易喷淋装置，并确保设施处于正常工作状态。
具备条件的村（居）民委员会可以为无人照料的儿童及残疾人、独居老人、精神障碍患者的住宅安装具有联网功能的火灾探测报警器和简易喷淋装置等消防设施。
-/

/- 鼓励采取附加防火措施的适用条件。所列经营服务场所未受现行消防技术标准强制要求时，鼓励产权人、管理人或使用人采取本条措施 -/
def careSiteProtectionEncouraged (listedCareOrTrainingSite mandatoryUnderCurrentStandard owner manager user : Bool) : Bool :=
  listedCareOrTrainingSite && !mandatoryUnderCurrentStandard && (owner || manager || user)

theorem careSiteProtectionEncouragedBoundary :
    careSiteProtectionEncouraged true false true true true = true ∧ careSiteProtectionEncouraged true true true true true = false := by decide

example : careSiteProtectionEncouraged true false true true true = true := by decide
example : careSiteProtectionEncouraged true true true true true = false := by decide

/- 原文
第三十二条　除单位消防安全责任人、消防安全管理人外，下列负有消防安全管理职责或者从事具有火灾危险作业的人员，应当接受消防安全培训：
（一）消防控制室、消防物联网远程监控系统值班人员；
（二）消防工程施工管理人员，消防设施的安装、维护、操作人员；
（三）消防技术服务机构从业人员；
（四）从事电气焊接、切割等具有火灾危险作业的人员；
（五）法律、法规规定的其他应当接受消防安全培训的人员。
-/

/- 列举从业人员必须接受培训。消防管理岗位和具有火灾危险作业人员按本条应接受培训 -/
def specialistFireTrainingDuty (listedOccupationalRole safetyManagementDuty fireHazardWork : Bool) : Bool :=
  listedOccupationalRole && (safetyManagementDuty || fireHazardWork)

theorem specialistFireTrainingDutyBoundary :
    specialistFireTrainingDuty true true true = true ∧ specialistFireTrainingDuty false true true = false := by decide

example : specialistFireTrainingDuty true true true = true := by decide
example : specialistFireTrainingDuty false true true = false := by decide

/- 原文
第四十一条　生产、经营、储存易燃易爆危险品的消防安全重点单位，应当指定掌握工艺流程、具备应急处置能力的相关人员兼职承担专业处置工作；发生事故时，应当立即启动应急救援预案，调派专业处置人员及时采取措施，防止引发爆炸、中毒、环境污染等其他事故，并为消防救援提供技术支持，协助做好堵漏、关阀、输转等应急处置工作。
-/

/- 消防重点单位事故应急响应义务。生产经营储存易燃易爆危险品的消防安全重点单位发生事故应立即启动预案 -/
def emergencyPlanActivationDuty (keyFireSafetyUnit handlesListedHazardousGoods accidentOccurred : Bool) : Bool :=
  keyFireSafetyUnit && handlesListedHazardousGoods && accidentOccurred

theorem emergencyPlanActivationDutyBoundary :
    emergencyPlanActivationDuty true true true = true ∧ emergencyPlanActivationDuty true true false = false := by decide

example : emergencyPlanActivationDuty true true true = true := by decide
example : emergencyPlanActivationDuty true true false = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市消防条例».Extra21
