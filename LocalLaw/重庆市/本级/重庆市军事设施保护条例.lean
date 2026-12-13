import Std

/- 《重庆市军事设施保护条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
-/

namespace LocalLaw.«重庆市».«本级».«重庆市军事设施保护条例»

/- 原文
第一条　为了保护军事设施安全，保障军事设施使用效能和军事活动的正常进行，加强国防现代化建设，根据《中华人民共和国军事设施保护法》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 制定依据。依据军事设施保护法等法律行政法规并结合本市实际。 -/
def ordinanceBasis (statutoryBasis localCircumstances : Bool) : Bool :=
  statutoryBasis && localCircumstances

theorem ordinanceBasisRequiresBoth (statutoryBasis localCircumstances : Bool)
    (h : ordinanceBasis statutoryBasis localCircumstances = true) : statutoryBasis = true ∧ localCircumstances = true := by
  simpa [ordinanceBasis, Bool.and_eq_true] using h

example : ordinanceBasis true true = true := by decide
example : ordinanceBasis true false = false := by decide

/- 原文
第三条　军事设施保护工作坚持中国共产党的领导，贯彻总体国家安全观，实行分类保护、确保重点的方针，遵循全民保护、军地共管的原则，统筹兼顾经济建设、社会发展和军事设施保护，促进经济社会发展和军事设施保护协调发展。
-/

/- 发展协调原则。有关工作统筹经济建设、社会发展与设施保护。 -/
def developmentCoordination (protectionWork coordinatesEconomicAndSocialDevelopment : Bool) : Bool :=
  !protectionWork || coordinatesEconomicAndSocialDevelopment

theorem developmentCoordinationRequiresCoordinatesEconomicAndSocialDevelopment (coordinatesEconomicAndSocialDevelopment : Bool)
    (h : developmentCoordination true coordinatesEconomicAndSocialDevelopment = true) : coordinatesEconomicAndSocialDevelopment = true := by
  simpa [developmentCoordination] using h

example : developmentCoordination true true = true := by decide
example : developmentCoordination true false = false := by decide

/- 原文
第四条　市、区县（自治县）人民政府应当加强本行政区域内的军事设施保护工作，会同有关军事机关建立军地军事设施保护协调机制，监督、检查军事设施保护工作，协调解决军事设施保护工作中的问题。
军事设施所在地的乡镇人民政府、街道办事处应当配合有关军事机关做好军事设施保护工作。
村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好军事设施保护工作。
-/

/- 居民委员会协助职责。居民委员会应协助乡镇政府、街道办事处。 -/
def residentCommitteeCompliance (coveredNeighborhoodWork assistsLocalAuthorities : Bool) : Bool :=
  !coveredNeighborhoodWork || assistsLocalAuthorities

theorem residentCommitteeComplianceRequiresAssistsLocalAuthorities (assistsLocalAuthorities : Bool)
    (h : residentCommitteeCompliance true assistsLocalAuthorities = true) : assistsLocalAuthorities = true := by
  simpa [residentCommitteeCompliance] using h

example : residentCommitteeCompliance true true = true := by decide
example : residentCommitteeCompliance true false = false := by decide

/- 原文
第五条　市、区县（自治县）国防动员委员会负责组织、指导和协调本行政区域内的军事设施保护工作。国防动员主管部门和同级军事机关动员部门组成的国防动员委员会办事机构负责日常工作。
国防动员主管部门牵头负责地方军事设施保护工作。
发展改革、经济信息、公安、财政、规划自然资源、生态环境、城市管理、应急管理、住房城乡建设、交通运输、水利、农业农村、商务、保密、国家安全、海事、通信管理、民航监管等部门和单位依法在各自职责范围内做好军事设施保护工作。
-/

/- 办事机构日常工作。国防动员委员会办事机构负责日常工作。 -/
def officeCompliance (routineCommitteeWork handledByCommitteeOffice : Bool) : Bool :=
  !routineCommitteeWork || handledByCommitteeOffice

theorem officeComplianceRequiresHandledByCommitteeOffice (handledByCommitteeOffice : Bool)
    (h : officeCompliance true handledByCommitteeOffice = true) : handledByCommitteeOffice = true := by
  simpa [officeCompliance] using h

example : officeCompliance true true = true := by decide
example : officeCompliance true false = false := by decide

/- 原文
第六条　有关军事机关应当按照规定的权限和程序，通过军事设施所在地国防动员委员会办事机构，提出军事设施保护需求，市、区县（自治县）人民政府应当会同有关军事机关制定具体保护措施并予以落实。
-/

/- 提出需求的渠道。有关军事机关通过所在地国防动员委员会办事机构提出需求。 -/
def requestProcedureCompliance (protectionRequestRaised routedThroughLocalCommitteeOffice : Bool) : Bool :=
  !protectionRequestRaised || routedThroughLocalCommitteeOffice

theorem requestProcedureComplianceRequiresRoutedThroughLocalCommitteeOffice (routedThroughLocalCommitteeOffice : Bool)
    (h : requestProcedureCompliance true routedThroughLocalCommitteeOffice = true) : routedThroughLocalCommitteeOffice = true := by
  simpa [requestProcedureCompliance] using h

example : requestProcedureCompliance true true = true := by decide
example : requestProcedureCompliance true false = false := by decide

/- 原文
第七条　任何组织和个人都有保护军事设施的义务。
禁止任何组织或者个人破坏、危害军事设施。
任何组织或者个人对破坏、危害军事设施的行为都有权向当地人民政府，公安、国家安全、国防动员等部门，或者军事设施管理单位检举、控告。
-/

/- 检举控告权。组织或个人有权向当地政府检举危害军事设施行为。 -/
def reportingCompliance (coveredViolation mayReportToLocalGovernment : Bool) : Bool :=
  !coveredViolation || mayReportToLocalGovernment

theorem reportingComplianceRequiresMayReportToLocalGovernment (mayReportToLocalGovernment : Bool)
    (h : reportingCompliance true mayReportToLocalGovernment = true) : mayReportToLocalGovernment = true := by
  simpa [reportingCompliance] using h

example : reportingCompliance true true = true := by decide
example : reportingCompliance true false = false := by decide

/- 原文
第九条　本市对在军事设施保护工作中作出突出贡献的组织和个人，按照有关规定给予表彰和奖励。
-/

/- 表彰奖励。作出突出贡献的组织和个人按有关规定给予表彰奖励。 -/
def awardCompliance (outstandingContribution recognizedUnderRules : Bool) : Bool :=
  !outstandingContribution || recognizedUnderRules

theorem awardComplianceRequiresRecognizedUnderRules (recognizedUnderRules : Bool)
    (h : awardCompliance true recognizedUnderRules = true) : recognizedUnderRules = true := by
  simpa [awardCompliance] using h

example : awardCompliance true true = true := by decide
example : awardCompliance true false = false := by decide

/- 原文
第十条　本市应当依法划定或者调整陆地和水域军事禁区、军事管理区、军事禁区外围安全控制范围、作战工程安全保护范围，以及临时军事禁区、临时军事管理区等军事设施保护区域。
陆地和水域的军事禁区、军事管理区、军事禁区外围安全控制范围、作战工程安全保护范围，以及临时军事禁区、临时军事管理区等军事设施保护区域的划定或者调整方案，由国防动员委员会办事机构会同发展改革、经济信息、规划自然资源、生态环境、住房城乡建设、城市管理、交通运输、水利、农业农村、海事等部门以及有关军事机关共同拟定，并按照国家有关规定报批。
军事设施保护区域划定成果或者调整结果应当按照程序纳入国土空间规划。
-/

/- 纳入国土空间规划。区域划定成果或调整结果按程序纳入国土空间规划。 -/
def spatialPlanningCompliance (boundaryDecisionCompleted incorporatedInSpatialPlan : Bool) : Bool :=
  !boundaryDecisionCompleted || incorporatedInSpatialPlan

theorem spatialPlanningComplianceRequiresIncorporatedInSpatialPlan (incorporatedInSpatialPlan : Bool)
    (h : spatialPlanningCompliance true incorporatedInSpatialPlan = true) : incorporatedInSpatialPlan = true := by
  simpa [spatialPlanningCompliance] using h

example : spatialPlanningCompliance true true = true := by decide
example : spatialPlanningCompliance true false = false := by decide

/- 原文
第十二条　军事设施因军事任务调整、周边环境变化和自然损毁等原因，失去使用效能，且无需恢复重建的，军事设施管理单位应当按照国家规定报经批准后，及时予以拆除或者改作民用。
-/

/- 拆除或改作民用报批。失去使用效能且无需恢复重建的设施拆除或改作民用以前报经批准。 -/
def conversionCompliance (coveredRemovalOrConversion approvedUnderNationalRules : Bool) : Bool :=
  !coveredRemovalOrConversion || approvedUnderNationalRules

theorem conversionComplianceRequiresApprovedUnderNationalRules (approvedUnderNationalRules : Bool)
    (h : conversionCompliance true approvedUnderNationalRules = true) : approvedUnderNationalRules = true := by
  simpa [conversionCompliance] using h

example : conversionCompliance true true = true := by decide
example : conversionCompliance true false = false := by decide

/- 原文
第十三条　有下列情形之一的，市、区县（自治县）人民政府有关部门应当按照规定通过同级国防动员委员会办事机构书面征求有关军事机关的意见：
（一）编制国民经济和社会发展规划、国土空间规划等规划；
（二）毗邻军事设施安排改变地形或者水文环境、影响电磁环境、驻留境外人员、安装探测监控设施、开发地下空间、开辟旅游景点、实施爆破作业等可能影响军事设施安全保密和使用效能的建设项目；
（三）在军用机场净空保护区域内建设高大建筑物、构筑物等可能影响军事设施安全保密和使用效能的建设项目；
（四）承办口岸开放申报、涉外科考、涉外勘探、外国人到非开放区活动，对外提供频管、测绘、导航、气象、水文等管制信息和涉及军事设施影像资料；
（五）其他可能影响军事设施保护的情形。
有前款第二项、第三项情形的，必要时，可以由市、区县（自治县）人民政府会同有关部门、有关军事机关对建设项目进行评估。
-/

/- 编制规划征求意见。编制所列规划时通过同级办事机构书面征求有关军事机关意见。 -/
def planningConsultationCompliance (coveredPlanPrepared writtenConsultationThroughCommitteeOffice : Bool) : Bool :=
  !coveredPlanPrepared || writtenConsultationThroughCommitteeOffice

theorem planningConsultationComplianceRequiresWrittenConsultationThroughCommitteeOffice (writtenConsultationThroughCommitteeOffice : Bool)
    (h : planningConsultationCompliance true writtenConsultationThroughCommitteeOffice = true) : writtenConsultationThroughCommitteeOffice = true := by
  simpa [planningConsultationCompliance] using h

example : planningConsultationCompliance true true = true := by decide
example : planningConsultationCompliance true false = false := by decide

/- 原文
第十四条　市、区县（自治县）人民政府有关部门审批本条例第十三条第一款第二项、第三项规定的建设项目时，应当审查征求军事机关意见情况；对未按照规定征求军事机关意见的，应当要求补充征求意见。军事机关提出意见的，应当采取有效措施进行调整。建设项目内容在审批过程中发生的改变可能影响军事设施保护的，应当再次征求军事机关意见。
-/

/- 补充征求意见。审批该条所指项目时发现未按规定征求意见的，要求补充征求。 -/
def supplementCompliance (requiredConsultationMissing supplementaryConsultationRequested : Bool) : Bool :=
  !requiredConsultationMissing || supplementaryConsultationRequested

theorem supplementComplianceRequiresSupplementaryConsultationRequested (supplementaryConsultationRequested : Bool)
    (h : supplementCompliance true supplementaryConsultationRequested = true) : supplementaryConsultationRequested = true := by
  simpa [supplementCompliance] using h

example : supplementCompliance true true = true := by decide
example : supplementCompliance true false = false := by decide

/- 原文
第二十四条　违反本条例规定，在军用机场净空保护区域内从事影响飞行安全和机场助航设施使用效能活动的，由当地乡镇人民政府、街道办事处采取有效措施予以制止；不听制止的，由公安机关依法给予治安管理处罚。
-/

/- 不听制止的处罚程序。违反该条规定且不听制止的由公安机关依法给予治安管理处罚。 -/
def penaltyProcedureCompliance (coveredViolationContinuesAfterIntervention publicOrderPenaltyByPolice : Bool) : Bool :=
  !coveredViolationContinuesAfterIntervention || publicOrderPenaltyByPolice

theorem penaltyProcedureComplianceRequiresPublicOrderPenaltyByPolice (publicOrderPenaltyByPolice : Bool)
    (h : penaltyProcedureCompliance true publicOrderPenaltyByPolice = true) : publicOrderPenaltyByPolice = true := by
  simpa [penaltyProcedureCompliance] using h

example : penaltyProcedureCompliance true true = true := by decide
example : penaltyProcedureCompliance true false = false := by decide

/- 原文
第二十五条　违反本条例规定，有下列行为之一的，军事设施管理单位应当予以制止；不听制止的，由公安机关依法给予治安管理处罚：
（一）擅自设置、移动军事禁区、军事管理区、军事禁区外围安全控制范围等军事设施保护区域的标志牌、安全警戒标志、界线标志、路由标石等警示标志或者障碍物的；
（二）擅自利用军事设施或者利用军事禁区、军事管理区的围墙、铁丝网、障碍物等围界设施搭建民用设施的。
-/

/- 不听制止的处罚程序。实施本条所列违规行为且不听制止的由公安机关依法给予治安管理处罚。 -/
def penaltyAfterInterventionCompliance (listedViolationContinuesAfterIntervention publicOrderPenaltyByPolice : Bool) : Bool :=
  !listedViolationContinuesAfterIntervention || publicOrderPenaltyByPolice

theorem penaltyAfterInterventionComplianceRequiresPublicOrderPenaltyByPolice (publicOrderPenaltyByPolice : Bool)
    (h : penaltyAfterInterventionCompliance true publicOrderPenaltyByPolice = true) : publicOrderPenaltyByPolice = true := by
  simpa [penaltyAfterInterventionCompliance] using h

example : penaltyAfterInterventionCompliance true true = true := by decide
example : penaltyAfterInterventionCompliance true false = false := by decide

/- 原文
第二十六条　国家工作人员在军事设施保护工作中有玩忽职守、滥用职权、徇私舞弊等行为的，依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 构成犯罪的责任。国家工作人员所列失职等行为构成犯罪时依法追究刑事责任。 -/
def criminalLiabilityCompliance (staffMisconductConstitutesCrime criminalLiabilityPursued : Bool) : Bool :=
  !staffMisconductConstitutesCrime || criminalLiabilityPursued

theorem criminalLiabilityComplianceRequiresCriminalLiabilityPursued (criminalLiabilityPursued : Bool)
    (h : criminalLiabilityCompliance true criminalLiabilityPursued = true) : criminalLiabilityPursued = true := by
  simpa [criminalLiabilityCompliance] using h

example : criminalLiabilityCompliance true true = true := by decide
example : criminalLiabilityCompliance true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市军事设施保护条例»


/- 《重庆市军事设施保护条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
-/

namespace LocalLaw.«重庆市».«本级».«重庆市军事设施保护条例».Extra15

/- 原文
第十五条　禁止在军事禁区外围安全控制范围内从事爆破、射击、烧窑、烧荒等危害军事设施安全保密和使用效能的活动。
在军事禁区外围安全控制范围内从事探矿、采矿、采石、挖砂、采伐林木、设立通信设施等活动和项目建设时，不得危害军事设施安全保密和使用效能。
-/

/- 外围安全区域禁限范围节选。进入法定外围安全控制范围的项目不得危及安全、保密和使用效能。仅核对行政约束。 -/
def militaryPeripheralActivityRestriction (withinLegallyDesignatedPeripheralArea coveredActivityOrProject wouldEndangerProtectedInterest : Bool) : Bool :=
  withinLegallyDesignatedPeripheralArea && coveredActivityOrProject && wouldEndangerProtectedInterest

theorem militaryPeripheralActivityRestrictionIff (withinLegallyDesignatedPeripheralArea coveredActivityOrProject wouldEndangerProtectedInterest : Bool) :
    militaryPeripheralActivityRestriction withinLegallyDesignatedPeripheralArea coveredActivityOrProject wouldEndangerProtectedInterest = true ↔ withinLegallyDesignatedPeripheralArea = true ∧ coveredActivityOrProject = true ∧ wouldEndangerProtectedInterest = true := by
  simp [militaryPeripheralActivityRestriction, Bool.and_eq_true, and_assoc]

example : militaryPeripheralActivityRestriction true true true = true := by decide
example : militaryPeripheralActivityRestriction false true true = false := by decide
example : militaryPeripheralActivityRestriction true false true = false := by decide
example : militaryPeripheralActivityRestriction true true false = false := by decide

/- 原文
第十八条　在军用机场净空保护区域内，禁止从事下列活动：
（一）修建超出机场净空标准的建筑物、构筑物或者其他设施；
（二）修建影响飞行安全的靶场、爆炸物仓库以及影响机场通信、导航的建筑物或者设施；
（三）设置影响飞行安全和机场助航设施使用效能的灯光、标识或者物体；
（四）放飞影响飞行安全的鸟类动物；
（五）升放影响飞行安全和机场助航设施使用效能的风筝、孔明灯、气球、三角翼、滑翔伞、动力伞、热气球、无人驾驶航空器等；
（六）排放影响飞行安全和机场助航设施使用效能的烟雾、粉尘、火焰、废气等；
（七）种植影响飞行安全和机场助航设施使用效能的植物；
（八）进行影响飞行安全和机场助航设施使用效能的爆破作业；
（九）其他影响飞行安全和机场助航设施使用效能的活动。
-/

/- 净空保护行政范围节选。在法定净空保护范围内，影响飞行安全的建设活动及违反净空标准的建筑纳入禁止。仅核对管辖和法律条件。 -/
def protectedAirspaceDevelopmentBan (withinLawfulProtectedAirspace coveredConstruction violatesClearanceOrAffectsFlightSafety : Bool) : Bool :=
  withinLawfulProtectedAirspace && coveredConstruction && violatesClearanceOrAffectsFlightSafety

theorem protectedAirspaceDevelopmentBanIff (withinLawfulProtectedAirspace coveredConstruction violatesClearanceOrAffectsFlightSafety : Bool) :
    protectedAirspaceDevelopmentBan withinLawfulProtectedAirspace coveredConstruction violatesClearanceOrAffectsFlightSafety = true ↔ withinLawfulProtectedAirspace = true ∧ coveredConstruction = true ∧ violatesClearanceOrAffectsFlightSafety = true := by
  simp [protectedAirspaceDevelopmentBan, Bool.and_eq_true, and_assoc]

example : protectedAirspaceDevelopmentBan true true true = true := by decide
example : protectedAirspaceDevelopmentBan false true true = false := by decide
example : protectedAirspaceDevelopmentBan true false true = false := by decide
example : protectedAirspaceDevelopmentBan true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市军事设施保护条例».Extra15
