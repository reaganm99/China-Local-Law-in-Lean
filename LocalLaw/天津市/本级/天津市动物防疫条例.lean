import Std

/- 《天津市动物防疫条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
-/

namespace LocalLaw.«天津市».«本级».«天津市动物防疫条例»

/- 原文
第一条　为了加强对动物防疫活动的管理，预防、控制、净化和消灭动物疫病，促进养殖业发展，防控人畜共患传染病，保障公共卫生安全和人体健康，根据《中华人民共和国动物防疫法》等有关法律、行政法规，结合本市实际情况，制定本条例。
-/

/- 立法目的中的卫生与健康目标。公共卫生安全和人体健康均属立法目的 -/
def animalOrdinancePurposes (publicHealthProtected humanHealthProtected: Bool) : Bool :=
  publicHealthProtected && humanHealthProtected

theorem animalOrdinancePurposesRequires1 (publicHealthProtected humanHealthProtected: Bool)
    (h : animalOrdinancePurposes publicHealthProtected humanHealthProtected = true) : (publicHealthProtected) = true := by
  cases publicHealthProtected <;> cases humanHealthProtected <;> simp_all [animalOrdinancePurposes]

example : animalOrdinancePurposes true true = true := by decide
example : animalOrdinancePurposes true false = false := by decide

/- 原文
第三条　本市动物防疫实行预防为主，预防与控制、净化、消灭相结合的方针，建立健全政府主导、企业承担主体责任、行业自律、社会参与的工作机制。
-/

/- 工作机制。政府主导与企业主体责任并列，兼顾行业自律和社会参与 -/
def animalGovernanceMechanism (ledByGovernment enterpriseResponsible industrySelfRegulates publicParticipates: Bool) : Bool :=
  ledByGovernment && enterpriseResponsible && industrySelfRegulates && publicParticipates

theorem animalGovernanceMechanismRequires3 (ledByGovernment enterpriseResponsible industrySelfRegulates publicParticipates: Bool)
    (h : animalGovernanceMechanism ledByGovernment enterpriseResponsible industrySelfRegulates publicParticipates = true) : (ledByGovernment && enterpriseResponsible) = true := by
  cases ledByGovernment <;> cases enterpriseResponsible <;> cases industrySelfRegulates <;> cases publicParticipates <;> simp_all [animalGovernanceMechanism]

example : animalGovernanceMechanism true true true true = true := by decide
example : animalGovernanceMechanism true true true false = false := by decide

/- 原文
第五条　市农业农村主管部门、区农业农村主管部门或者区人民政府确定的动物防疫部门（以下统称动物防疫主管部门），负责本行政区域内动物防疫工作的组织、实施和监督检查。
发展改革、公安、财政、规划资源、城市管理、交通运输、卫生健康、应急、市场监管、林业等部门按照各自职责做好动物防疫工作。
-/

/- 主管部门组织职责。主管部门兼负组织实施与监督检查职责 -/
def animalAuthorityDuties (organises implements inspects: Bool) : Bool :=
  organises && implements && inspects

theorem animalAuthorityDutiesRequires5 (organises implements inspects: Bool)
    (h : animalAuthorityDuties organises implements inspects = true) : (implements && inspects) = true := by
  cases organises <;> cases implements <;> cases inspects <;> simp_all [animalAuthorityDuties]

example : animalAuthorityDuties true true true = true := by decide
example : animalAuthorityDuties true true false = false := by decide

/- 原文
第六条　市和区人民政府的动物卫生监督机构依照国家和本市规定，负责动物和动物产品的检疫工作。
市和区动物疫病预防控制机构承担动物疫病监测、检测、诊断、流行病学调查、疫情报告、动物防疫知识宣传以及其他预防、控制等技术工作；承担动物疫病净化、消灭的技术工作。
-/

/- 行政分工。监督机构承担动物与动物产品检疫职责 -/
def animalInspectionInstitution (inspectsAnimals inspectsProducts: Bool) : Bool :=
  inspectsAnimals && inspectsProducts

theorem animalInspectionInstitutionRequires6 (inspectsAnimals inspectsProducts: Bool)
    (h : animalInspectionInstitution inspectsAnimals inspectsProducts = true) : (inspectsProducts) = true := by
  cases inspectsAnimals <;> cases inspectsProducts <;> simp_all [animalInspectionInstitution]

example : animalInspectionInstitution true true = true := by decide
example : animalInspectionInstitution true false = false := by decide

/- 原文
第七条　从事动物饲养、屠宰、经营、隔离、运输、诊疗以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当依照国家和本市相关规定，做好免疫、消毒、检测、隔离、净化、消灭、无害化处理等动物防疫工作，依法承担动物防疫相关责任。
鼓励社会力量参与免疫接种、疫病检测、无害化处理等动物防疫工作，支持单位和个人参与动物防疫的宣传教育、疫情报告、志愿服务和捐赠等活动。
动物防疫相关行业协会应当加强行业自律，按照章程建立健全行业规范和奖惩机制，推动行业诚信建设，维护会员合法权益，提供动物防疫相关信息、技术、培训等服务，宣传动物防疫知识。
-/

/- 行业协会自律。依据章程建立行业规范和奖惩机制 -/
def animalAssociationGovernance (followsArticles maintainsStandards maintainsIncentiveRules: Bool) : Bool :=
  followsArticles && maintainsStandards && maintainsIncentiveRules

theorem animalAssociationGovernanceRequires7 (followsArticles maintainsStandards maintainsIncentiveRules: Bool)
    (h : animalAssociationGovernance followsArticles maintainsStandards maintainsIncentiveRules = true) : (maintainsStandards && maintainsIncentiveRules) = true := by
  cases followsArticles <;> cases maintainsStandards <;> cases maintainsIncentiveRules <;> simp_all [animalAssociationGovernance]

example : animalAssociationGovernance true true true = true := by decide
example : animalAssociationGovernance true true false = false := by decide

/- 原文
第八条　本市支持和鼓励开展动物疫病的科学研究与交流合作，推广先进适用的科学研究成果，推动使用信息化、智能化、大数据等手段开展动物防疫和动物防疫信息追溯管理，加强科技人才培养，提高动物疫病防治的科学技术水平。
各级人民政府和有关部门、新闻媒体，应当加强对动物防疫法律、法规和动物防疫知识的宣传。
-/

/- 法治宣传。政府、有关部门及新闻媒体加强法规和知识宣传 -/
def animalLegalOutreach (publicisesLegislation publicisesKnowledge: Bool) : Bool :=
  publicisesLegislation && publicisesKnowledge

theorem animalLegalOutreachRequires8 (publicisesLegislation publicisesKnowledge: Bool)
    (h : animalLegalOutreach publicisesLegislation publicisesKnowledge = true) : (publicisesLegislation) = true := by
  cases publicisesLegislation <;> cases publicisesKnowledge <;> simp_all [animalLegalOutreach]

example : animalLegalOutreach true true = true := by decide
example : animalLegalOutreach true false = false := by decide

/- 原文
第九条　本市与北京市、河北省以及周边地区建立健全区域联防联控机制，在动物检疫检验、防疫风险评估、疫情分析预警、动物疫病预防和控制等方面开展协作，推进信息共享，共同做好区域动物防疫联防协作工作。
-/

/- 区域协作。与京冀及周边地区完善联防联控并推进共享 -/
def animalRegionalGovernance (cooperationMechanism advancesInformationSharing: Bool) : Bool :=
  cooperationMechanism && advancesInformationSharing

theorem animalRegionalGovernanceRequires9 (cooperationMechanism advancesInformationSharing: Bool)
    (h : animalRegionalGovernance cooperationMechanism advancesInformationSharing = true) : (advancesInformationSharing) = true := by
  cases cooperationMechanism <;> cases advancesInformationSharing <;> simp_all [animalRegionalGovernance]

example : animalRegionalGovernance true true = true := by decide
example : animalRegionalGovernance true false = false := by decide

/- 原文
第十条　市动物防疫主管部门会同有关部门开展动物疫病风险评估，评估结果应当及时向有关部门通报，并按照国家规定落实动物疫病预防、控制、净化、消灭措施。
-/

/- 评估通报。会同有关部门开展风险评估，结果及时通报有关部门 -/
def animalAssessmentNotice (jointAssessment timelyNotice: Bool) : Bool :=
  jointAssessment && timelyNotice

theorem animalAssessmentNoticeRequires10 (jointAssessment timelyNotice: Bool)
    (h : animalAssessmentNotice jointAssessment timelyNotice = true) : (timelyNotice) = true := by
  cases jointAssessment <;> cases timelyNotice <;> simp_all [animalAssessmentNotice]

example : animalAssessmentNotice true true = true := by decide
example : animalAssessmentNotice true false = false := by decide

/- 原文
第十一条　市动物防疫主管部门根据国家确定的强制免疫动物疫病病种和区域，制订和组织实施本市强制免疫计划；根据动物疫病流行和控制情况，增加实施强制免疫的动物疫病病种和区域，报市人民政府批准后执行，并报国务院农业农村主管部门备案。区动物防疫主管部门根据本市强制免疫计划，制订和组织实施本行政区域强制免疫实施方案。
饲养动物的单位和个人应当履行动物疫病强制免疫义务，按照强制免疫计划和技术规范，对动物实施免疫接种，按照国家有关规定建立免疫档案，加施畜禽标识，保证可追溯。实施强制免疫接种的动物未达到免疫质量要求，实施补充免疫接种后仍不符合免疫质量要求的，有关单位和个人应当按照国家有关规定处理。
动物防疫主管部门应当加强对强制免疫生物制品和强制免疫工作的监督管理，定期对强制免疫计划实施情况和效果进行评估，并向社会公布评估结果。
乡镇人民政府、街道办事处组织本辖区内饲养动物的单位和个人做好动物疫病强制免疫工作，协助做好监督检查；村民委员会、居民委员会协助做好相关工作。
-/

/- 增加强制免疫范围的行政程序。增加实施范围须报市政府批准后执行，并报中央农业农村主管部门备案 -/
def animalPlanAdditionalApproval (cityApprovedBeforeImplementation nationalAuthorityFiled: Bool) : Bool :=
  cityApprovedBeforeImplementation && nationalAuthorityFiled

theorem animalPlanAdditionalApprovalRequires11 (cityApprovedBeforeImplementation nationalAuthorityFiled: Bool)
    (h : animalPlanAdditionalApproval cityApprovedBeforeImplementation nationalAuthorityFiled = true) : (cityApprovedBeforeImplementation) = true := by
  cases cityApprovedBeforeImplementation <;> cases nationalAuthorityFiled <;> simp_all [animalPlanAdditionalApproval]

example : animalPlanAdditionalApproval true true = true := by decide
example : animalPlanAdditionalApproval true false = false := by decide

/- 原文
第十三条　市人民政府制定并组织实施本市无规定动物疫病区建设方案，推动与北京市、河北省联合建立无规定动物疫病区。
本市支持和鼓励动物饲养场建设无规定动物疫病生物安全隔离区。
-/

/- 市政府建设安排。市政府制定并组织实施建设方案，并推动与京冀联合建立 -/
def animalJointZoneGovernance (makesCityPlan organisesCityPlan promotesJointEstablishment: Bool) : Bool :=
  makesCityPlan && organisesCityPlan && promotesJointEstablishment

theorem animalJointZoneGovernanceRequires13 (makesCityPlan organisesCityPlan promotesJointEstablishment: Bool)
    (h : animalJointZoneGovernance makesCityPlan organisesCityPlan promotesJointEstablishment = true) : (makesCityPlan && organisesCityPlan) = true := by
  cases makesCityPlan <;> cases organisesCityPlan <;> cases promotesJointEstablishment <;> simp_all [animalJointZoneGovernance]

example : animalJointZoneGovernance true true true = true := by decide
example : animalJointZoneGovernance true true false = false := by decide

/- 原文
第十四条　市和区人民政府根据国家动物疫病净化、消灭规划，制定本行政区域动物疫病净化、消灭计划并组织实施。
动物疫病预防控制机构按照动物疫病净化、消灭规划、计划，开展动物疫病净化技术指导、培训，对动物疫病净化效果进行监测和评估。
鼓励和支持饲养动物的单位和个人开展动物疫病净化，达到国家规定的净化标准的，由市动物防疫主管部门予以公布。
-/

/- 达标公布。饲养者达到国家规定净化标准时，由市主管部门公布 -/
def animalAchievementAnnouncement (keepsAnimals reachesNationalStandard announcedByCityAuthority: Bool) : Bool :=
  keepsAnimals && reachesNationalStandard && announcedByCityAuthority

theorem animalAchievementAnnouncementRequires14 (keepsAnimals reachesNationalStandard announcedByCityAuthority: Bool)
    (h : animalAchievementAnnouncement keepsAnimals reachesNationalStandard announcedByCityAuthority = true) : (announcedByCityAuthority) = true := by
  cases keepsAnimals <;> cases reachesNationalStandard <;> cases announcedByCityAuthority <;> simp_all [animalAchievementAnnouncement]

example : animalAchievementAnnouncement true true true = true := by decide
example : animalAchievementAnnouncement true true false = false := by decide

/- 原文
第十五条　开办动物饲养场和隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，应当符合国家规定的动物防疫条件，并依法取得动物防疫条件合格证。
经营动物、动物产品的集贸市场应当具备国家规定的动物防疫条件，并接受动物防疫主管部门的监督检查。
市和区人民政府应当根据实际情况，决定禁止家畜家禽活体交易的区域和场所，并向社会公布。
-/

/- 开办场所的行政许可。开办所列场所须符合国家条件并依法取得合格证 -/
def animalPremisesOpening (meetsNationalConditions holdsCertificate: Bool) : Bool :=
  meetsNationalConditions && holdsCertificate

theorem animalPremisesOpeningRequires15 (meetsNationalConditions holdsCertificate: Bool)
    (h : animalPremisesOpening meetsNationalConditions holdsCertificate = true) : (holdsCertificate) = true := by
  cases meetsNationalConditions <;> cases holdsCertificate <;> simp_all [animalPremisesOpening]

example : animalPremisesOpening true true = true := by decide
example : animalPremisesOpening true false = false := by decide

/- 原文
第十六条　本市对猪、牛、羊实行定点屠宰、集中检疫，农村地区个人自宰自食的除外。
牛、羊定点屠宰、集中检疫的管理办法由市人民政府制定，向社会公布后实施。
-/

/- 牛羊管理办法的制定与公布。牛羊管理办法由市政府制定并在公布后实施 -/
def animalSlaughterAdministration (madeByCity publishedBeforeImplementation: Bool) : Bool :=
  madeByCity && publishedBeforeImplementation

theorem animalSlaughterAdministrationRequires16 (madeByCity publishedBeforeImplementation: Bool)
    (h : animalSlaughterAdministration madeByCity publishedBeforeImplementation = true) : (publishedBeforeImplementation) = true := by
  cases madeByCity <;> cases publishedBeforeImplementation <;> simp_all [animalSlaughterAdministration]

example : animalSlaughterAdministration true true = true := by decide
example : animalSlaughterAdministration true false = false := by decide

/- 原文
第十七条　从事动物诊疗活动的机构，应当符合国家规定的动物防疫条件，依法取得动物诊疗许可证，按照国家规定做好诊疗活动中的卫生安全防护、消毒、隔离和诊疗废弃物处置等工作。
-/

/- 诊疗机构许可。机构应当符合国家防疫条件并依法取得诊疗许可 -/
def animalClinicPermit (meetsNationalConditions holdsClinicLicence: Bool) : Bool :=
  meetsNationalConditions && holdsClinicLicence

theorem animalClinicPermitRequires17 (meetsNationalConditions holdsClinicLicence: Bool)
    (h : animalClinicPermit meetsNationalConditions holdsClinicLicence = true) : (holdsClinicLicence) = true := by
  cases meetsNationalConditions <;> cases holdsClinicLicence <;> simp_all [animalClinicPermit]

example : animalClinicPermit true true = true := by decide
example : animalClinicPermit true false = false := by decide

/- 原文
第十八条　禁止屠宰、经营、运输下列动物和生产、经营、加工、贮藏、运输下列动物产品:
（一）封锁疫区内与所发生动物疫病有关的；
（二）疫区内易感染的；
（三）依法应当检疫而未经检疫或者检疫不合格的；
（四）染疫或者疑似染疫的；
（五）病死或者死因不明的；
（六）其他不符合国家有关动物防疫规定的。
因实施集中无害化处理需要暂存、运输动物和动物产品并按照规定采取防疫措施的，不适用前款规定。
-/

/- 应检未检和不合格的经营限制。在非第二款例外情形中，法定应检而无合格结果时禁止条文所列行为 -/
def animalStatutoryQuarantineRestriction (quarantineRequired passedQuarantine statutoryException: Bool) : Bool :=
  quarantineRequired && !passedQuarantine && !statutoryException

theorem animalStatutoryQuarantineRestrictionRequires18 (quarantineRequired passedQuarantine statutoryException: Bool)
    (h : animalStatutoryQuarantineRestriction quarantineRequired passedQuarantine statutoryException = true) : (!passedQuarantine) = true := by
  cases quarantineRequired <;> cases passedQuarantine <;> cases statutoryException <;> simp_all [animalStatutoryQuarantineRestriction]

example : animalStatutoryQuarantineRestriction true false false = true := by decide
example : animalStatutoryQuarantineRestriction true true true = false := by decide

/- 原文
第十九条　饲养犬只的单位和个人，应当按照规定到动物防疫主管部门指定的狂犬病免疫点对犬只进行狂犬病疫苗的免疫接种，凭犬类免疫证明向公安机关申领养犬登记证和犬牌。
已办理养犬登记的单位和个人，应当按照规定定期到动物防疫主管部门指定的狂犬病免疫点对犬只进行狂犬病疫苗的免疫接种，领取犬类免疫证明，并凭免疫证明办理养犬注册。
携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播。
-/

/- 犬只初次登记材料。初次犬只登记以犬类免疫证明为凭，向公安机关申领证牌 -/
def dogRegistrationProof (proofSubmitted policeApplication requestsCertificateAndTag: Bool) : Bool :=
  proofSubmitted && policeApplication && requestsCertificateAndTag

theorem dogRegistrationProofRequires19 (proofSubmitted policeApplication requestsCertificateAndTag: Bool)
    (h : dogRegistrationProof proofSubmitted policeApplication requestsCertificateAndTag = true) : (proofSubmitted) = true := by
  cases proofSubmitted <;> cases policeApplication <;> cases requestsCertificateAndTag <;> simp_all [dogRegistrationProof]

example : dogRegistrationProof true true true = true := by decide
example : dogRegistrationProof true true false = false := by decide

/- 原文
第二十三条　饲养犬只防疫管理的具体办法，由市人民政府制定，向社会公布后实施。
-/

/- 管理办法公布。市政府制定犬只防疫具体办法，向社会公布后实施 -/
def dogManagementPublication (cityMade publiclyPostedBeforeImplementation: Bool) : Bool :=
  cityMade && publiclyPostedBeforeImplementation

theorem dogManagementPublicationRequires23 (cityMade publiclyPostedBeforeImplementation: Bool)
    (h : dogManagementPublication cityMade publiclyPostedBeforeImplementation = true) : (publiclyPostedBeforeImplementation) = true := by
  cases cityMade <;> cases publiclyPostedBeforeImplementation <;> simp_all [dogManagementPublication]

example : dogManagementPublication true true = true := by decide
example : dogManagementPublication true false = false := by decide

/- 原文
第二十六条　动物疫情报告内容包括：
（一）疫情发生的时间、地点；
（二）染疫、疑似染疫动物的种类和数量、同群动物数量、免疫情况、死亡数量、临床症状、病理变化、诊断情况；
（三）已采取的措施；
（四）按照国家规定需要报告的其他事项。
-/

/- 疫情报告的发生信息。动物疫情报告应包括发生时间及地点 -/
def animalReportOccurrenceDetails (includesOccurrenceTime includesOccurrencePlace: Bool) : Bool :=
  includesOccurrenceTime && includesOccurrencePlace

theorem animalReportOccurrenceDetailsRequires26 (includesOccurrenceTime includesOccurrencePlace: Bool)
    (h : animalReportOccurrenceDetails includesOccurrenceTime includesOccurrencePlace = true) : (includesOccurrencePlace) = true := by
  cases includesOccurrenceTime <;> cases includesOccurrencePlace <;> simp_all [animalReportOccurrenceDetails]

example : animalReportOccurrenceDetails true true = true := by decide
example : animalReportOccurrenceDetails true false = false := by decide

/- 原文
第三十二条　发生重大动物疫情时，动物防疫主管部门应当按照国家有关规定，立即划定疫点、疫区和受威胁区，溯源追踪，向本级人民政府提出启动重大动物疫情应急指挥系统、应急预案和对疫区实行封锁的建议。市或者区人民政府应当立即作出决定，采取应急处置措施，迅速控制、扑灭疫情。
-/

/- 政府应急决定。重大动物疫情发生时本级政府应立即作出决定并采取应急处置 -/
def animalEmergencyDecision (governmentDecidesImmediately governmentTakesResponse: Bool) : Bool :=
  governmentDecidesImmediately && governmentTakesResponse

theorem animalEmergencyDecisionRequires32 (governmentDecidesImmediately governmentTakesResponse: Bool)
    (h : animalEmergencyDecision governmentDecidesImmediately governmentTakesResponse = true) : (governmentDecidesImmediately) = true := by
  cases governmentDecidesImmediately <;> cases governmentTakesResponse <;> simp_all [animalEmergencyDecision]

example : animalEmergencyDecision true true = true := by decide
example : animalEmergencyDecision true false = false := by decide

/- 原文
第三十三条　疫区内的单位和个人，应当遵守市和区人民政府及其动物防疫主管部门依法作出的有关控制动物疫病的规定。
任何单位和个人不得藏匿、转移、盗掘已被依法隔离、封存、处理的动物和动物产品。
-/

/- 疫区服从依法决定。疫区内的单位和个人应遵守政府或主管部门依法作出的控制规定 -/
def animalControlOrdersObligation (insideAffectedArea coveredPerson validGovernmentOrder validAuthorityOrder: Bool) : Bool :=
  insideAffectedArea && coveredPerson && (validGovernmentOrder || validAuthorityOrder)

theorem animalControlOrdersObligationRequires33 (insideAffectedArea coveredPerson validGovernmentOrder validAuthorityOrder: Bool)
    (h : animalControlOrdersObligation insideAffectedArea coveredPerson validGovernmentOrder validAuthorityOrder = true) : (insideAffectedArea && coveredPerson) = true := by
  cases insideAffectedArea <;> cases coveredPerson <;> cases validGovernmentOrder <;> cases validAuthorityOrder <;> simp_all [animalControlOrdersObligation]

example : animalControlOrdersObligation true true true true = true := by decide
example : animalControlOrdersObligation true true false false = false := by decide

/- 原文
第三十四条　市和区卫生健康主管部门和同级动物防疫、规划资源、林业等主管部门应当建立人畜共患传染病防治的协作机制，及时相互通报人畜共患传染病相关情况。
发生人畜共患传染病时，卫生健康主管部门应当对疫区易感染的人群进行监测，并采取相应的预防、控制措施。
-/

/- 部门通报责任。同级有关主管部门建立协作机制并及时相互通报 -/
def zoonosisAgencyCoordination (hasCoordinationMechanism promptMutualNotice: Bool) : Bool :=
  hasCoordinationMechanism && promptMutualNotice

theorem zoonosisAgencyCoordinationRequires34 (hasCoordinationMechanism promptMutualNotice: Bool)
    (h : zoonosisAgencyCoordination hasCoordinationMechanism promptMutualNotice = true) : (promptMutualNotice) = true := by
  cases hasCoordinationMechanism <;> cases promptMutualNotice <;> simp_all [zoonosisAgencyCoordination]

example : zoonosisAgencyCoordination true true = true := by decide
example : zoonosisAgencyCoordination true false = false := by decide

/- 原文
第三十六条　动物卫生监督机构依照国家规定，对动物、动物产品实施检疫。
动物卫生监督机构的官方兽医具体实施动物、动物产品检疫。
-/

/- 检疫实施主体。监督机构中的官方兽医具体实施检疫并依国家规定开展 -/
def animalOfficialInspector (officialInSupervisionBody followsNationalRules: Bool) : Bool :=
  officialInSupervisionBody && followsNationalRules

theorem animalOfficialInspectorRequires36 (officialInSupervisionBody followsNationalRules: Bool)
    (h : animalOfficialInspector officialInSupervisionBody followsNationalRules = true) : (officialInSupervisionBody) = true := by
  cases officialInSupervisionBody <;> cases followsNationalRules <;> simp_all [animalOfficialInspector]

example : animalOfficialInspector true true = true := by decide
example : animalOfficialInspector true false = false := by decide

/- 原文
第三十九条　因科研、药用、展示等特殊情形需要非食用性利用的野生动物，应当按照国家有关规定报动物卫生监督机构检疫，检疫合格的，方可利用。
-/

/- 非食用利用的检疫程序。有特殊利用需要时，依法报监督机构检疫且取得合格结果后方可利用 -/
def wildlifeQualifiedNonFoodUse (declaredToSupervisionBody passedInspection specialNonFoodUse: Bool) : Bool :=
  declaredToSupervisionBody && passedInspection && specialNonFoodUse

theorem wildlifeQualifiedNonFoodUseRequires39 (declaredToSupervisionBody passedInspection specialNonFoodUse: Bool)
    (h : wildlifeQualifiedNonFoodUse declaredToSupervisionBody passedInspection specialNonFoodUse = true) : (passedInspection) = true := by
  cases declaredToSupervisionBody <;> cases passedInspection <;> cases specialNonFoodUse <;> simp_all [wildlifeQualifiedNonFoodUse]

example : wildlifeQualifiedNonFoodUse true true true = true := by decide
example : wildlifeQualifiedNonFoodUse true true false = false := by decide

/- 原文
第四十条　屠宰、经营、运输的动物，以及用于科研、展示、演出和比赛等非食用性利用的动物，应当附有检疫证明；经营和运输的动物产品，应当附有检疫证明、检疫标志。
-/

/- 动物产品经营运输凭证。经营或运输动物产品须同时附有检疫证明和检疫标志 -/
def animalProductTradeDocumentation (hasInspectionCertificate hasInspectionMark: Bool) : Bool :=
  hasInspectionCertificate && hasInspectionMark

theorem animalProductTradeDocumentationRequires40 (hasInspectionCertificate hasInspectionMark: Bool)
    (h : animalProductTradeDocumentation hasInspectionCertificate hasInspectionMark = true) : (hasInspectionMark) = true := by
  cases hasInspectionCertificate <;> cases hasInspectionMark <;> simp_all [animalProductTradeDocumentation]

example : animalProductTradeDocumentation true true = true := by decide
example : animalProductTradeDocumentation true false = false := by decide

/- 原文
第四十一条　从事动物运输的单位、个人以及车辆，应当按照国家规定向所在区动物防疫主管部门备案，妥善保存行程路线和托运人提供的动物名称、检疫证明编号、数量等信息，并按照检疫证明载明的目的地运输动物。
-/

/- 运输备案和记录。运输主体及车辆应按规定备案并保存规定的运输信息 -/
def animalTransportAdministrativeRecords (recordFiled routeRecord retainedConsignmentInfo: Bool) : Bool :=
  recordFiled && routeRecord && retainedConsignmentInfo

theorem animalTransportAdministrativeRecordsRequires41 (recordFiled routeRecord retainedConsignmentInfo: Bool)
    (h : animalTransportAdministrativeRecords recordFiled routeRecord retainedConsignmentInfo = true) : (recordFiled && retainedConsignmentInfo) = true := by
  cases recordFiled <;> cases routeRecord <;> cases retainedConsignmentInfo <;> simp_all [animalTransportAdministrativeRecords]

example : animalTransportAdministrativeRecords true true true = true := by decide
example : animalTransportAdministrativeRecords true true false = false := by decide

/- 原文
第四十四条　输入到无规定动物疫病区的动物、动物产品，货主应当按照国家规定向无规定动物疫病区所在地动物卫生监督机构申报检疫，经检疫合格的，方可进入。
-/

/- 无规定动物疫病区进入审批。货主向所在地监督机构申报检疫，通过后方能入区 -/
def animalZoneEntryApproval (ownerDeclaredToLocalBody passedInspection: Bool) : Bool :=
  ownerDeclaredToLocalBody && passedInspection

theorem animalZoneEntryApprovalRequires44 (ownerDeclaredToLocalBody passedInspection: Bool)
    (h : animalZoneEntryApproval ownerDeclaredToLocalBody passedInspection = true) : (passedInspection) = true := by
  cases ownerDeclaredToLocalBody <;> cases passedInspection <;> simp_all [animalZoneEntryApproval]

example : animalZoneEntryApproval true true = true := by decide
example : animalZoneEntryApproval true false = false := by decide

/- 原文
第四十五条　经检疫不合格的动物、动物产品，货主应当在动物防疫主管部门的监督下按照国家有关规定处理，处理费用由货主承担。
-/

/- 检疫不合格处理的监督与费用。货主按规定在主管部门监督下处理并自行承担费用 -/
def rejectedAnimalOwnerLiability (underAuthoritySupervision nationalRulesFollowed ownerPays: Bool) : Bool :=
  underAuthoritySupervision && nationalRulesFollowed && ownerPays

theorem rejectedAnimalOwnerLiabilityRequires45 (underAuthoritySupervision nationalRulesFollowed ownerPays: Bool)
    (h : rejectedAnimalOwnerLiability underAuthoritySupervision nationalRulesFollowed ownerPays = true) : (underAuthoritySupervision && ownerPays) = true := by
  cases underAuthoritySupervision <;> cases nationalRulesFollowed <;> cases ownerPays <;> simp_all [rejectedAnimalOwnerLiability]

example : rejectedAnimalOwnerLiability true true true = true := by decide
example : rejectedAnimalOwnerLiability true true false = false := by decide

/- 原文
第四十八条　从事动物饲养、屠宰、经营、隔离以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当按照国家有关规定做好病死动物、病害动物产品的无害化处理，或者委托动物和动物产品无害化处理场所处理。
动物防疫主管部门应当为有关单位和个人提供信息咨询、技术指导等服务，加强对病死动物和病害动物产品无害化处理的监督管理。
-/

/- 法定义务履行主体。经营主体可依法自行履行无害化处理义务或委托规定场所 -/
def animalDisposalResponsibility (regulatedOperator selfHandlesLawfully entrustsEligibleFacility: Bool) : Bool :=
  regulatedOperator && (selfHandlesLawfully || entrustsEligibleFacility)

theorem animalDisposalResponsibilityRequires48 (regulatedOperator selfHandlesLawfully entrustsEligibleFacility: Bool)
    (h : animalDisposalResponsibility regulatedOperator selfHandlesLawfully entrustsEligibleFacility = true) : (selfHandlesLawfully || entrustsEligibleFacility) = true := by
  cases regulatedOperator <;> cases selfHandlesLawfully <;> cases entrustsEligibleFacility <;> simp_all [animalDisposalResponsibility]

example : animalDisposalResponsibility true true true = true := by decide
example : animalDisposalResponsibility true false false = false := by decide

/- 原文
第五十条　动物和动物产品集中无害化处理场所转运病死动物和病害动物产品，应当符合下列动物防疫要求：
（一）使用符合国家标准的车辆或者专用封闭厢式运载车辆，并采取防渗措施；
（二）转运车辆应当加装车载定位系统，记录转运时间和路径等信息；
（三）转运车辆驶离暂存、养殖等场所前和卸载后，应当对车辆及相关工具等进行清洗、消毒；
（四）国家和本市规定的其他动物防疫要求。
-/

/- 转运记录义务。集中处理场所的转运记录包括时间和路径 -/
def animalTransferRecordkeeping (recordsTransferTime recordsTransferRoute: Bool) : Bool :=
  recordsTransferTime && recordsTransferRoute

theorem animalTransferRecordkeepingRequires50 (recordsTransferTime recordsTransferRoute: Bool)
    (h : animalTransferRecordkeeping recordsTransferTime recordsTransferRoute = true) : (recordsTransferRoute) = true := by
  cases recordsTransferTime <;> cases recordsTransferRoute <;> simp_all [animalTransferRecordkeeping]

example : animalTransferRecordkeeping true true = true := by decide
example : animalTransferRecordkeeping true false = false := by decide

/- 原文
第五十一条　市和区财政对病死动物无害化处理提供补助。具体补助标准和补助办法由财政部门会同本级动物防疫、规划资源、林业等有关部门制定。
-/

/- 补助办法制定。财政部门会同本级有关部门制定补助标准及办法 -/
def animalDisposalFundingRules (financeCoordinates formulatesSubsidyStandards formulatesSubsidyMeasures: Bool) : Bool :=
  financeCoordinates && formulatesSubsidyStandards && formulatesSubsidyMeasures

theorem animalDisposalFundingRulesRequires51 (financeCoordinates formulatesSubsidyStandards formulatesSubsidyMeasures: Bool)
    (h : animalDisposalFundingRules financeCoordinates formulatesSubsidyStandards formulatesSubsidyMeasures = true) : (financeCoordinates) = true := by
  cases financeCoordinates <;> cases formulatesSubsidyStandards <;> cases formulatesSubsidyMeasures <;> simp_all [animalDisposalFundingRules]

example : animalDisposalFundingRules true true true = true := by decide
example : animalDisposalFundingRules true true false = false := by decide

/- 原文
第五十三条　动物防疫主管部门执行监督检查任务，可以采取下列措施，有关单位和个人不得拒绝或者阻碍：
（一）对动物、动物产品按照规定采样、留验、抽检；
（二）对染疫或者疑似染疫的动物、动物产品及相关物品进行隔离、查封、扣押和处理；
（三）对依法应当检疫而未经检疫的动物和动物产品，具备补检条件的实施补检，不具备补检条件的予以收缴销毁；
（四）查验检疫证明、检疫标志和畜禽标识；
（五）进入有关场所调查取证，查阅、复制与动物防疫有关的资料。
动物防疫主管部门根据动物疫病预防、控制需要，经本级人民政府批准，可以在车站、港口、机场等相关场所派驻官方兽医或者工作人员。
-/

/- 派驻工作人员的行政程序。主管部门因工作需要经本级政府批准，可在相关场所派驻官方兽医或工作人员 -/
def animalOfficialAssignmentApproval (hasPreventionOrControlNeed approvedBySameLevelGovernment appropriateSite: Bool) : Bool :=
  hasPreventionOrControlNeed && approvedBySameLevelGovernment && appropriateSite

theorem animalOfficialAssignmentApprovalRequires53 (hasPreventionOrControlNeed approvedBySameLevelGovernment appropriateSite: Bool)
    (h : animalOfficialAssignmentApproval hasPreventionOrControlNeed approvedBySameLevelGovernment appropriateSite = true) : (approvedBySameLevelGovernment) = true := by
  cases hasPreventionOrControlNeed <;> cases approvedBySameLevelGovernment <;> cases appropriateSite <;> simp_all [animalOfficialAssignmentApproval]

example : animalOfficialAssignmentApproval true true true = true := by decide
example : animalOfficialAssignmentApproval true true false = false := by decide

/- 原文
第五十四条　为控制动物疫病，区动物防疫主管部门应当派人在本市依法设立的动物防疫监督检查站执行监督检查任务。必要时，经市人民政府批准，区人民政府可以设立临时性的动物防疫检查站，执行监督检查任务。
-/

/- 临时检查站设立程序。区政府设临时检查站需有必要且经市政府批准 -/
def animalTemporaryCheckpointApproval (necessary approvedByCity districtEstablishes: Bool) : Bool :=
  necessary && approvedByCity && districtEstablishes

theorem animalTemporaryCheckpointApprovalRequires54 (necessary approvedByCity districtEstablishes: Bool)
    (h : animalTemporaryCheckpointApproval necessary approvedByCity districtEstablishes = true) : (approvedByCity) = true := by
  cases necessary <;> cases approvedByCity <;> cases districtEstablishes <;> simp_all [animalTemporaryCheckpointApproval]

example : animalTemporaryCheckpointApproval true true true = true := by decide
example : animalTemporaryCheckpointApproval true true false = false := by decide

/- 原文
第五十六条　市和区人民政府按照本级政府职责，将动物疫病的监测、预防、控制、净化、消灭，动物、动物产品的检疫和病死动物、病害动物产品的无害化处理，以及监督管理所需经费纳入本级预算。
-/

/- 本级财政预算。市区政府按各自职责将检疫及监督管理等所需经费列入本级预算 -/
def animalBudgetRequirements (budgetIncludesInspection budgetIncludesSupervision: Bool) : Bool :=
  budgetIncludesInspection && budgetIncludesSupervision

theorem animalBudgetRequirementsRequires56 (budgetIncludesInspection budgetIncludesSupervision: Bool)
    (h : animalBudgetRequirements budgetIncludesInspection budgetIncludesSupervision = true) : (budgetIncludesSupervision) = true := by
  cases budgetIncludesInspection <;> cases budgetIncludesSupervision <;> simp_all [animalBudgetRequirements]

example : animalBudgetRequirements true true = true := by decide
example : animalBudgetRequirements true false = false := by decide

/- 原文
第六十条　各级人民政府、街道办事处及其工作人员未依法履行动物防疫职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 直接责任人员处分。政府或街道办方面未依法履责时，对直接负责的主管或其他直接责任人员依法处分 -/
def animalOfficialDiscipline (authorityFailedDuty directlyResponsibleManager otherDirectlyResponsibleStaff: Bool) : Bool :=
  authorityFailedDuty && (directlyResponsibleManager || otherDirectlyResponsibleStaff)

theorem animalOfficialDisciplineRequires60 (authorityFailedDuty directlyResponsibleManager otherDirectlyResponsibleStaff: Bool)
    (h : animalOfficialDiscipline authorityFailedDuty directlyResponsibleManager otherDirectlyResponsibleStaff = true) : (authorityFailedDuty) = true := by
  cases authorityFailedDuty <;> cases directlyResponsibleManager <;> cases otherDirectlyResponsibleStaff <;> simp_all [animalOfficialDiscipline]

example : animalOfficialDiscipline true true true = true := by decide
example : animalOfficialDiscipline true false false = false := by decide

/- 原文
第六十一条　动物防疫主管部门及其工作人员有下列行为之一的，由本级人民政府责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未及时采取预防、控制、扑灭等措施的；
（二）对不符合条件的颁发动物防疫条件合格证、动物诊疗许可证，或者对符合条件的拒不颁发动物防疫条件合格证、动物诊疗许可证的；
（三）从事与动物防疫有关的经营性活动，或者违法收取费用的；
（四）其他未依照国家和本市规定履行职责的行为。
-/

/- 违法收费的责令改正与通报。防疫主管部门及其工作人员违法收费的，由本级政府责令改正并通报批评 -/
def animalAdministrativeCorrection (illegallyCharges sameLevelGovernmentOrdersCorrection governmentCriticises: Bool) : Bool :=
  illegallyCharges && sameLevelGovernmentOrdersCorrection && governmentCriticises

theorem animalAdministrativeCorrectionRequires61 (illegallyCharges sameLevelGovernmentOrdersCorrection governmentCriticises: Bool)
    (h : animalAdministrativeCorrection illegallyCharges sameLevelGovernmentOrdersCorrection governmentCriticises = true) : (sameLevelGovernmentOrdersCorrection && governmentCriticises) = true := by
  cases illegallyCharges <;> cases sameLevelGovernmentOrdersCorrection <;> cases governmentCriticises <;> simp_all [animalAdministrativeCorrection]

example : animalAdministrativeCorrection true true true = true := by decide
example : animalAdministrativeCorrection true true false = false := by decide

/- 原文
第六十二条　动物卫生监督机构及其工作人员有下列行为之一的，由本级人民政府或者动物防疫主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对未经检疫或者检疫不合格的动物、动物产品出具检疫证明、加施检疫标志，或者对检疫合格的动物、动物产品拒不出具检疫证明、加施检疫标志的；
（二）对附有检疫证明、检疫标志的动物、动物产品重复检疫的；
（三）从事与动物防疫有关的经营性活动，或者违法收取费用的；
（四）其他未依照国家和本市规定履行职责的行为。
-/

/-  重复检疫的纠正机关。监督机构重复检疫时，由本级政府或防疫主管部门责令改正并通报批评 -/
def animalInspectionCorrectionAuthority (repeatInspection sameLevelGovernmentActs preventionAuthorityActs criticismIssued: Bool) : Bool :=
  repeatInspection && (sameLevelGovernmentActs || preventionAuthorityActs) && criticismIssued

theorem animalInspectionCorrectionAuthorityRequires62 (repeatInspection sameLevelGovernmentActs preventionAuthorityActs criticismIssued: Bool)
    (h : animalInspectionCorrectionAuthority repeatInspection sameLevelGovernmentActs preventionAuthorityActs criticismIssued = true) : (criticismIssued) = true := by
  cases repeatInspection <;> cases sameLevelGovernmentActs <;> cases preventionAuthorityActs <;> cases criticismIssued <;> simp_all [animalInspectionCorrectionAuthority]

example : animalInspectionCorrectionAuthority true true true true = true := by decide
example : animalInspectionCorrectionAuthority true true true false = false := by decide

/- 原文
第六十三条　动物疫病预防控制机构及其工作人员有下列行为之一的，由本级人民政府或者动物防疫主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未履行动物疫病监测、检测、评估职责或者伪造监测、检测、评估结果的；
（二）发生动物疫情时未及时进行诊断、调查的；
（三）接到染疫或者疑似染疫报告后，未及时按照国家规定采取措施、上报的；
（四）其他未依照国家和本市规定履行职责的行为。
-/

/- 伪造评估结果的责任。预防控制机构或其工作人员伪造评估结果时，应由本级政府或主管部门责令改正并通报批评 -/
def animalFalseAssessmentCorrection (fakesAssessment sameLevelGovernmentActs preventionAuthorityActs criticismIssued: Bool) : Bool :=
  fakesAssessment && (sameLevelGovernmentActs || preventionAuthorityActs) && criticismIssued

theorem animalFalseAssessmentCorrectionRequires63 (fakesAssessment sameLevelGovernmentActs preventionAuthorityActs criticismIssued: Bool)
    (h : animalFalseAssessmentCorrection fakesAssessment sameLevelGovernmentActs preventionAuthorityActs criticismIssued = true) : (sameLevelGovernmentActs || preventionAuthorityActs) = true := by
  cases fakesAssessment <;> cases sameLevelGovernmentActs <;> cases preventionAuthorityActs <;> cases criticismIssued <;> simp_all [animalFalseAssessmentCorrection]

example : animalFalseAssessmentCorrection true true true true = true := by decide
example : animalFalseAssessmentCorrection true true true false = false := by decide

/- 原文
第六十四条　本市各级人民政府、有关部门及其工作人员瞒报、谎报、迟报、漏报或者授意他人瞒报、谎报、迟报动物疫情，或者阻碍他人报告动物疫情的，由上级人民政府或者有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 阻碍他人报告的责任。政府及有关部门等阻碍疫情报告的，由上级政府或者有关部门责令改正并通报批评 -/
def animalObstructedReportCorrection (obstructsReport upperGovernmentActs relevantAgencyActs criticismIssued: Bool) : Bool :=
  obstructsReport && (upperGovernmentActs || relevantAgencyActs) && criticismIssued

theorem animalObstructedReportCorrectionRequires64 (obstructsReport upperGovernmentActs relevantAgencyActs criticismIssued: Bool)
    (h : animalObstructedReportCorrection obstructsReport upperGovernmentActs relevantAgencyActs criticismIssued = true) : (upperGovernmentActs || relevantAgencyActs) = true := by
  cases obstructsReport <;> cases upperGovernmentActs <;> cases relevantAgencyActs <;> cases criticismIssued <;> simp_all [animalObstructedReportCorrection]

example : animalObstructedReportCorrection true true true true = true := by decide
example : animalObstructedReportCorrection true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市动物防疫条例»
