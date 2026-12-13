import Std

/- 《乌鲁木齐市突发公共卫生事件应急条例》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市突发公共卫生事件应急条例»

/- 原文
第一条　为提升公共卫生社会治理水平，有效预防、控制和应对突发公共卫生事件，保障公众生命安全和身体健康，维护公共安全和社会秩序，根据《中华人民共和国突发事件应对法》《中华人民共和国传染病防治法》《突发公共卫生事件应急条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目标。生命健康与社会秩序均为立法所保护的目标。 -/
def hasProtectedPurpose (protectsHealth : Bool) (protectsOrder : Bool) : Bool :=
  protectsHealth && protectsOrder

theorem hasProtectedPurposeCase : hasProtectedPurpose true true = true := by decide

example : hasProtectedPurpose true true = true := by decide
example : hasProtectedPurpose true false = false := by decide

/- 原文
第三条　本条例所称突发公共卫生事件，是指突然发生，造成或者可能造成社会公众健康严重损害的重大传染病疫情、群体性不明原因疾病、重大食物和职业中毒以及其他严重影响公众健康的事件。
突发公共卫生事件的等级按照国家有关规定执行。
-/

/- 定义中的发生与损害条件。突然发生且已经或可能严重损害公众健康，符合定义中的发生与损害条件。 -/
def meetsEventThreshold (sudden : Bool) (seriousHarm : Bool) (possibleSeriousHarm : Bool) : Bool :=
  sudden && (seriousHarm || possibleSeriousHarm)

theorem meetsEventThresholdCase : meetsEventThreshold true false true = true := by decide

example : meetsEventThreshold true false true = true := by decide
example : meetsEventThreshold false true true = false := by decide

/- 原文
第四条　突发公共卫生事件应急工作遵循预防为主、防治结合、常备不懈、生命至上的方针，实行党委统一领导、政府分级负责、兵地协调联动、社会共同参与，落实属地、部门、单位和个人责任，坚持联防联控、群防群控。
-/

/- 应急工作的治理原则。政府分级负责并由社会共同参与。 -/
def hasGovernancePrinciples (tieredResponsibility : Bool) (publicParticipation : Bool) : Bool :=
  tieredResponsibility && publicParticipation

theorem hasGovernancePrinciplesCase : hasGovernancePrinciples true true = true := by decide

example : hasGovernancePrinciples true true = true := by decide
example : hasGovernancePrinciples false true = false := by decide

/- 原文
第十条　本市机关、企业事业单位、社会组织和个人应当按照有关规定落实责任，积极参与、配合做好突发公共卫生事件应急工作。
任何单位和个人不得歧视突发公共卫生事件中的病人、疑似病人和传染病病人密切接触者。
-/

/- 反歧视义务。不得歧视病人、疑似病人或传染病病人的密切接触者。 -/
def isProtectedFromDiscrimination (patient : Bool) (suspectedPatient : Bool) (closeContact : Bool) : Bool :=
  patient || suspectedPatient || closeContact

theorem isProtectedFromDiscriminationCase : isProtectedFromDiscrimination false false true = true := by decide

example : isProtectedFromDiscrimination false false true = true := by decide
example : isProtectedFromDiscrimination false false false = false := by decide

/- 原文
第十三条　市人民政府根据突发公共卫生事件应急预案，建立药品、检测试剂、疫苗、医疗器械、救护设备和防护用品等公共卫生应急物资储备制度，组织发展和改革、卫生健康、财政、商务、工业和信息化、应急管理、市场监督管理等部门编制本市突发公共卫生事件应急物资储备目录，按照目录进行实物储备。
市工业和信息化部门应当建设和完善应急物资生产体系，引导和鼓励有关工业企业根据市场实际需要，丰富和提升应急物资的生产品种、数量、能力等。
乡镇人民政府、街道办事处（片区管委会）应当结合实际，引导单位和家庭根据本地区发布的疾病预防和健康提示，储备适量应急物资。
-/

/- 编制市级储备目录。市政府组织有关部门编制本市应急物资储备目录。 -/
def hasCatalogOrganization (cityGovernment : Bool) (organizesRelevantDepartments : Bool) : Bool :=
  cityGovernment && organizesRelevantDepartments

theorem hasCatalogOrganizationCase : hasCatalogOrganization true true = true := by decide

example : hasCatalogOrganization true true = true := by decide
example : hasCatalogOrganization false true = false := by decide

/- 原文
第十八条　市疾病预防控制机构应当加强对区（县）疾病预防控制机构的工作指导、业务培训和考核，建立上下联动的分工协作机制。
市、区（县）疾病预防控制机构应当提升专业技术能力，加强流行病学调查队伍建设，开展新发突发传染病病原检测技术或者方法学储备，规范信息收集、监测预警、风险评估、调查溯源、趋势研判和防疫指引发布等标准和流程。
-/

/- 市级机构对区县机构工作的指导与考核。市级机构承担对区县机构的工作指导、培训与考核职责。 -/
def hasInstitutionalOversight (cityInstitution : Bool) (districtInstitution : Bool) : Bool :=
  cityInstitution && districtInstitution

theorem hasInstitutionalOversightCase : hasInstitutionalOversight true true = true := by decide

example : hasInstitutionalOversight true true = true := by decide
example : hasInstitutionalOversight true false = false := by decide

/- 原文
第二十三条　市卫生健康部门应当会同有关部门将医疗卫生机构、病原微生物实验室等单位和口岸、机场、火车站、汽车客运站、药店、食品集中交易市场等公共场所的经营管理单位作为监测哨点单位，完善监测哨点网络和预警体系，提升公共卫生风险评估和早期预警能力。
监测哨点单位应当按照国家、自治区和本市有关规定上传监测信息，不得迟报、谎报、瞒报、漏报。
-/

/- 监测信息报告合规。监测信息不得迟报、谎报、瞒报或漏报。 -/
def compliesWithReportingDuty (late : Bool) (falseReport : Bool) (concealed : Bool) (omitted : Bool) : Bool :=
  !(late || falseReport || concealed || omitted)

theorem compliesWithReportingDutyCase : compliesWithReportingDuty false false false false = true := by decide

example : compliesWithReportingDuty false false false false = true := by decide
example : compliesWithReportingDuty false false false true = false := by decide

/- 原文
第二十七条　市、区（县）卫生健康部门应当根据国家、自治区有关规定，组织专业机构、专家进行综合评估，判断突发公共卫生事件的类型与等级、传染病的类别等，向本级人民政府提出是否启动应急预案的建议。
-/

/- 预案启动建议的报送。组织专业机构和专家进行综合评估后向本级政府提出建议。 -/
def hasPlanRecommendationProcess (expertAssessment : Bool) (submittedToSameLevel : Bool) : Bool :=
  expertAssessment && submittedToSameLevel

theorem hasPlanRecommendationProcessCase : hasPlanRecommendationProcess true true = true := by decide

example : hasPlanRecommendationProcess true true = true := by decide
example : hasPlanRecommendationProcess true false = false := by decide

/- 原文
第二十九条　市、区（县）人民政府应当按照突发公共卫生事件应急响应等级，依法采取下列一项或者多项措施：
（一）追踪、确定、管控、消除导致或者可能导致突发公共卫生事件的传染源、食品及其原料、有毒有害物品及其他严重影响公众健康的危险源；
（二）确定定点医疗救治医疗卫生机构、后备医疗卫生机构、集中安置场所、集中隔离场所等；
（三）实行交通管制以及其他控制措施；
（四）限制或者禁止影剧院、体育场馆、博物馆、展览馆、娱乐场所等开放或者人群聚集的活动；
（五）结合本辖区实际，实行停工、停业、停学；
（六）发布人群、地域、行业防控指引；
（七）对特定应急物资和基本生产生活必需品依法实施价格干预措施；
（八）法律法规规定的其他措施。
法律法规规定采取前款应急措施，须报请上级人民政府决定的，依法执行。
-/

/- 应急措施上报程序。法律法规规定须报请上级政府决定的，应履行上报程序。 -/
def satisfiesSuperiorDecisionRequirement (decisionRequired : Bool) (submittedForDecision : Bool) : Bool :=
  !decisionRequired || submittedForDecision

theorem satisfiesSuperiorDecisionRequirementCase : satisfiesSuperiorDecisionRequirement true true = true := by decide

example : satisfiesSuperiorDecisionRequirement true true = true := by decide
example : satisfiesSuperiorDecisionRequirement true false = false := by decide

/- 原文
第三十条　市、区（县）人民政府根据突发公共卫生事件防控需要，可以依法向单位或者个人征用相关设施、设备和场所等，在使用完毕或者突发公共卫生事件应急处置工作结束后，应当及时予以返还、补偿。
-/

/- 征用返还补偿的触发。使用结束或者应急处置结束后须及时返还并补偿。 -/
def returnAndCompensationDue (useEnded : Bool) (responseHandlingEnded : Bool) : Bool :=
  useEnded || responseHandlingEnded

theorem returnAndCompensationDueCase : returnAndCompensationDue false true = true := by decide

example : returnAndCompensationDue false true = true := by decide
example : returnAndCompensationDue false false = false := by decide

/- 原文
第三十二条　居民委员会（社区工作委员会）、村民委员会应当落实下列防控措施：
（一）组织居（村）民和辖区单位开展群防群治；
（二）按照要求做好居（村）民的信息告知、宣传教育和健康提示；
（三）开展单位、居民小区出入人员、车辆登记排查；
（四）实施环境卫生治理，对人员密集场所进行清洁、消毒;
（五）协助实施人员分类管理、居家医学观察，为居（村）民提供日常生活服务保障，发现异常及时报告；
（六）组织开展邻里互助和志愿服务；
（七）组织对无人照料的儿童、孤寡和失能老人、精神障碍患者等特殊人群予以临时生活照料。
-/

/- 基层委员会的志愿服务职责。居民委员会和村民委员会均承担组织邻里互助和志愿服务职责。 -/
def mustOrganizeVolunteerService (residentsCommittee : Bool) (villagersCommittee : Bool) : Bool :=
  residentsCommittee || villagersCommittee

theorem mustOrganizeVolunteerServiceCase : mustOrganizeVolunteerService false true = true := by decide

example : mustOrganizeVolunteerService false true = true := by decide
example : mustOrganizeVolunteerService false false = false := by decide

/- 原文
第三十三条　机关、企事业单位、社会组织应当建立健全公共卫生管理制度，完善环境卫生管理机制，配备必要的防护物资、设施，对公共区域进行清洁、消毒、通风，做好公共卫生健康宣传、教育、培训、应急演练等工作，落实突发公共卫生事件控制处置等措施。
-/

/- 单位的公共卫生管理职责。机关、企事业单位和社会组织应建立健全公共卫生管理制度。 -/
def requiresManagementSystem (publicAgency : Bool) (enterpriseOrInstitution : Bool) (socialOrganization : Bool) : Bool :=
  publicAgency || enterpriseOrInstitution || socialOrganization

theorem requiresManagementSystemCase : requiresManagementSystem false false true = true := by decide

example : requiresManagementSystem false false true = true := by decide
example : requiresManagementSystem false false false = false := by decide

/- 原文
第四十三条　突发公共卫生事件得到控制或者消除后，经本级相关专业机构和突发公共卫生事件应对专家组评估，提出终止应急响应的建议，由市、区（县）人民政府适时宣布终止应急响应，并组织受影响区域尽快恢复正常社会秩序。
-/

/- 终止应急响应的程序。事件受控或消除后，经专业评估并提出终止建议，由本级政府适时宣布。 -/
def hasTerminationPrerequisites (controlled : Bool) (eliminated : Bool) (assessed : Bool) (recommended : Bool) : Bool :=
  (controlled || eliminated) && assessed && recommended

theorem hasTerminationPrerequisitesCase : hasTerminationPrerequisites false true true true = true := by decide

example : hasTerminationPrerequisites false true true true = true := by decide
example : hasTerminationPrerequisites true false true false = false := by decide

/- 原文
第四十六条　任何单位和个人有权向监察机关举报有关公职人员应急工作中的违法行为，有权劝阻、制止不配合突发公共卫生事件防控措施的行为。
-/

/- 举报公职人员应急工作违法行为。单位和个人有权向监察机关举报。 -/
def canReportEmergencyMisconduct (organization : Bool) (individual : Bool) (emergencyMisconduct : Bool) : Bool :=
  (organization || individual) && emergencyMisconduct

theorem canReportEmergencyMisconductCase : canReportEmergencyMisconduct false true true = true := by decide

example : canReportEmergencyMisconduct false true true = true := by decide
example : canReportEmergencyMisconduct true false false = false := by decide

/- 原文
第四十七条　违反本条例规定，有下列行为之一，由负有突发公共卫生事件监督管理职责的部门责令改正；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）编造、故意传播有关突发公共卫生事件事态发展或者应急处置工作虚假信息，造成严重影响的；
（二）阻碍公职人员依法履行为应对突发公共卫生事件而采取的流行病学调查、监测、医学观察、隔离治疗措施或拒不执行公共场所佩戴口罩、保持社交距离等防控措施的；
（三）对依法履行职务的医疗卫生人员、社区（村）工作人员等实施侮辱、恐吓、故意伤害或者破坏安全防护装备等行为的；
（四）其他扰乱公共秩序，妨害应对突发公共卫生事件的行为。
-/

/- 虚假信息导致严重影响的责令改正。编造或故意传播虚假信息并造成严重影响的，由有监督管理职责的部门责令改正。 -/
def mustOrderCorrectionForMisinformation (fabricated : Bool) (intentionallySpread : Bool) (seriousImpact : Bool) : Bool :=
  (fabricated || intentionallySpread) && seriousImpact

theorem mustOrderCorrectionForMisinformationCase : mustOrderCorrectionForMisinformation false true true = true := by decide

example : mustOrderCorrectionForMisinformation false true true = true := by decide
example : mustOrderCorrectionForMisinformation true false false = false := by decide

/- 原文
第四十八条　违反本条例规定，有下列行为之一，扰乱市场秩序的，由市场监督管理部门依法进行处罚；构成犯罪的，依法追究刑事责任：
（一）违反有关市场经营、价格管理等规定，哄抬应急物资或者其他涉及民生的物品价格，囤积居奇的；
（二）利用广告对所推销的防疫、防护用品作虚假宣传，欺骗消费者，造成严重后果的；
（三）生产、销售不符合国家强制标准的应急物资的；
（四）其他扰乱市场秩序，妨害应对突发公共卫生事件的行为。
-/

/- 虚假广告的行政处罚事项。相关用品虚假宣传欺骗消费者，造成严重后果且扰乱市场秩序的，属于市场监管部门处罚事项。 -/
def isMarketPenaltyMatter (falseAdvertising : Bool) (consumerDeception : Bool) (seriousConsequences : Bool) (marketDisruption : Bool) : Bool :=
  falseAdvertising && consumerDeception && seriousConsequences && marketDisruption

theorem isMarketPenaltyMatterCase : isMarketPenaltyMatter true true true true = true := by decide

example : isMarketPenaltyMatter true true true true = true := by decide
example : isMarketPenaltyMatter true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市突发公共卫生事件应急条例»
