import Std

/- 《洛阳市森林公园管理条例》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612853ee1d137d
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市森林公园管理条例»

/- 原文
第一条　为了保护和合理利用森林风景资源，规范森林公园的建设和管理行为，改善生态环境，发展森林生态旅游，促进社会经济协调发展，根据《中国人民共和国森林法》、《中华人民共和国森林法实施条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。立法旨在保护和合理利用森林风景资源并规范公园建设管理 -/
def forestParkPurpose (protectsAndUsesForestSceneryRationally regulatesParkConstructionAndManagement : Bool) : Bool :=
  protectsAndUsesForestSceneryRationally && regulatesParkConstructionAndManagement

theorem forestParkPurposeRequiresProtectsAndUsesForestSceneryRationally (protectsAndUsesForestSceneryRationally regulatesParkConstructionAndManagement : Bool)
    (h : forestParkPurpose protectsAndUsesForestSceneryRationally regulatesParkConstructionAndManagement = true) : protectsAndUsesForestSceneryRationally = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestParkPurpose true true = true := rfl
example : forestParkPurpose false true = false := rfl

/- 原文
第二条　本条例所称森林公园，是指依法设立的以森林资源为依托，具有一定规模和质量的森林风景资源与环境条件，可供游览、休闲和进行科学研究、文化教育、科普教育等活动的区域。
森林公园分为经营性森林公园和公益性森林公园。经营性森林公园是指单位或者个人在国有林场、国有苗圃以及在集体林地范围内设立的从事经营开发活动的营利性森林公园；公益性森林公园是指采用政府投资或者单位、团体、个体捐资等方式设立的非营利性森林公园。
按照森林公园风景资源质量、环境质量等级和旅游开发利用条件，森林公园分为国家级、省级、市级、县级。
-/

/- 公益性森林公园定义。公益性森林公园经政府投资或社会捐资等方式设立，属非营利性 -/
def publicWelfareParkDefinition (governmentFundingOrDonation nonprofit : Bool) : Bool :=
  governmentFundingOrDonation && nonprofit

theorem publicWelfareParkDefinitionRequiresGovernmentFundingOrDonation (governmentFundingOrDonation nonprofit : Bool)
    (h : publicWelfareParkDefinition governmentFundingOrDonation nonprofit = true) : governmentFundingOrDonation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : publicWelfareParkDefinition true true = true := rfl
example : publicWelfareParkDefinition false true = false := rfl

/- 原文
第三条　本市行政区域内森林公园的规划、建设、经营、管理，适用本条例。
-/

/- 适用范围。本市行政区域内森林公园的规划建设经营管理适用条例 -/
def forestParkScope (withinCity forestParkPlanningConstructionOperationOrManagement : Bool) : Bool :=
  withinCity && forestParkPlanningConstructionOperationOrManagement

theorem forestParkScopeRequiresWithinCity (withinCity forestParkPlanningConstructionOperationOrManagement : Bool)
    (h : forestParkScope withinCity forestParkPlanningConstructionOperationOrManagement = true) : withinCity = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestParkScope true true = true := rfl
example : forestParkScope false true = false := rfl

/- 原文
第八条　未经批准，任何单位和个人不得设立森林公园。
-/

/- 设立审批。单位或个人不得未经批准设立森林公园 -/
def unapprovedParkProhibition (establishesForestPark lacksApproval : Bool) : Bool :=
  establishesForestPark && lacksApproval

theorem unapprovedParkProhibitionRequiresEstablishesForestPark (establishesForestPark lacksApproval : Bool)
    (h : unapprovedParkProhibition establishesForestPark lacksApproval = true) : establishesForestPark = true :=
  (Bool.and_eq_true_iff.mp h).1

example : unapprovedParkProhibition true true = true := rfl
example : unapprovedParkProhibition false true = false := rfl

/- 原文
第九条　森林、林木、林地的所有者或者使用者，可以申请设立森林公园。使用者申请设立森林公园的，应当征得所有者的同意。
-/

/- 使用者申请。森林、林木、林地使用者申请设立森林公园须征得所有者同意 -/
def forestUserApplication (applicantHoldsUseRight ownerConsents : Bool) : Bool :=
  applicantHoldsUseRight && ownerConsents

theorem forestUserApplicationRequiresApplicantHoldsUseRight (applicantHoldsUseRight ownerConsents : Bool)
    (h : forestUserApplication applicantHoldsUseRight ownerConsents = true) : applicantHoldsUseRight = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestUserApplication true true = true := rfl
example : forestUserApplication false true = false := rfl

/- 原文
第十条　申请设立县级森林公园，应当具备下列条件：
（一）符合本市森林公园建设发展规划；
（二）面积不少于七十公顷，森林覆盖率百分之七十以上；
（三）森林风景资源质量等级达到《中国森林公园风景资源质量等级评定》（GB/T18005-1999）三级以上标准；
（四）森林、林木、林地权属清楚，界限明确；
（五）有相应的建设资金。
申请设立市级森林公园，除应当具备前款第（一）（四）（五）项条件外，还应当具备面积不少于一百公顷，森林覆盖率百分之七十以上；森林风景资源质量等级达到《中国森林公园风景资源质量等级评定》（GB/T18005-1999）二级以上标准的条件。
-/

/- 首款第二项面积门槛。申请设立县级森林公园面积不少于七十公顷 -/
def countyParkArea (hectares : Nat) : Bool :=
  decide (70 ≤ hectares)

theorem countyParkAreaBoundary : countyParkArea 70 = true := by decide

example : countyParkArea 70 = true := by decide
example : countyParkArea 69 = false := by decide

/- 原文
第十一条　申请设立市、县级森林公园的，应当向所在地县（市、区）林业行政主管部门提交以下材料：
（一）申请文件及可行性研究报告；
（二）森林、林木和林地的权属证明材料；
（三）森林风景资源的景观照片、光盘等影像资料；
（四）经营管理机构职责、制度和技术、管理人员配置等情况的说明材料。
-/

/- 提交机关与材料。申请市级或县级森林公园须向所在地县级林业主管部门提交四类材料 -/
def parkApplicationSubmission (localCountyForestryAuthority completeFourDocumentCategories : Bool) : Bool :=
  localCountyForestryAuthority && completeFourDocumentCategories

theorem parkApplicationSubmissionRequiresLocalCountyForestryAuthority (localCountyForestryAuthority completeFourDocumentCategories : Bool)
    (h : parkApplicationSubmission localCountyForestryAuthority completeFourDocumentCategories = true) : localCountyForestryAuthority = true :=
  (Bool.and_eq_true_iff.mp h).1

example : parkApplicationSubmission true true = true := rfl
example : parkApplicationSubmission false true = false := rfl

/- 原文
第十二条　县（市、区）林业行政主管部门应当对申请人提交的材料进行审核，设立县级森林公园的，应当在二十个工作日内作出许可或者不予许可的决定；设立市级森林公园的，在十个工作日内签署初审意见，报市林业行政主管部门。市林业行政主管部门应当在二十个工作日内作出许可或者不予许可的决定。
-/

/- 县级公园许可决定期限。县级林业行政主管部门应在二十个工作日内作出许可或不予许可的决定 -/
def countyParkDecisionDeadline (workingDays : Nat) : Bool :=
  decide (workingDays ≤ 20)

theorem countyParkDecisionDeadlineBoundary : countyParkDecisionDeadline 20 = true := by decide

example : countyParkDecisionDeadline 20 = true := by decide
example : countyParkDecisionDeadline 21 = false := by decide

/- 原文
第十三条　设立市级、县级森林公园的行政许可决定书，应当明确森林公园的名称、位置、面积和四至界线，报本级人民政府和上级林业行政主管部门备案，并向社会公告。
-/

/- 许可决定书及公告。决定书明确名称、位置、面积、四至界线，并向社会公告 -/
def establishmentDecision (statesNameLocationAreaAndBoundaries publicAnnouncement : Bool) : Bool :=
  statesNameLocationAreaAndBoundaries && publicAnnouncement

theorem establishmentDecisionRequiresStatesNameLocationAreaAndBoundaries (statesNameLocationAreaAndBoundaries publicAnnouncement : Bool)
    (h : establishmentDecision statesNameLocationAreaAndBoundaries publicAnnouncement = true) : statesNameLocationAreaAndBoundaries = true :=
  (Bool.and_eq_true_iff.mp h).1

example : establishmentDecision true true = true := rfl
example : establishmentDecision false true = false := rfl

/- 原文
第十四条　申请设立国家级、省级森林公园的，按照国家和省林业行政主管部门规定的条件、程序执行。
-/

/- 国家级和省级设立程序。国家级及省级森林公园设立申请执行相应林业行政主管部门的条件和程序 -/
def higherLevelParkApplication (followsCorrespondingEligibilityRules followsCorrespondingProcedure : Bool) : Bool :=
  followsCorrespondingEligibilityRules && followsCorrespondingProcedure

theorem higherLevelParkApplicationRequiresFollowsCorrespondingEligibilityRules (followsCorrespondingEligibilityRules followsCorrespondingProcedure : Bool)
    (h : higherLevelParkApplication followsCorrespondingEligibilityRules followsCorrespondingProcedure = true) : followsCorrespondingEligibilityRules = true :=
  (Bool.and_eq_true_iff.mp h).1

example : higherLevelParkApplication true true = true := rfl
example : higherLevelParkApplication false true = false := rfl

/- 原文
第十五条　鼓励国内外单位和个人采取合资、合作等形式，依法参与森林公园内景区景点、旅游项目、商业网点、服务接待设施、道路等基础设施的建设和经营。
-/

/- 合作参与。鼓励境内外单位或个人通过合资合作等方式依法参与森林公园基础设施建设和经营 -/
def cooperativeParkParticipation (jointInvestmentOrCooperation lawfulInfrastructureParticipation : Bool) : Bool :=
  jointInvestmentOrCooperation && lawfulInfrastructureParticipation

theorem cooperativeParkParticipationRequiresJointInvestmentOrCooperation (jointInvestmentOrCooperation lawfulInfrastructureParticipation : Bool)
    (h : cooperativeParkParticipation jointInvestmentOrCooperation lawfulInfrastructureParticipation = true) : jointInvestmentOrCooperation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : cooperativeParkParticipation true true = true := rfl
example : cooperativeParkParticipation false true = false := rfl

/- 原文
第十八条　森林公园的建设应当按照总体规划进行，各项设施建设要与周围景观和自然环境相协调。
建设项目的定点和设计方案，应当经原批准设立森林公园的林业行政主管部门同意后，按照国家基本建设程序依法报有关行政主管部门审批。
森林公园内的交通、游览、娱乐等设施，必须符合国家法律、法规和有关技术标准，依法由有关部门验收合格后，方可投入使用。
森林公园内不得建设破坏自然景观、人文景观、地质遗迹、古树名木、古生物遗迹和妨碍游览、污染环境的设施。
-/

/- 第二款项目审批。定点和设计方案先经原批准设立森林公园的林业主管部门同意，再按国家基本建设程序报批 -/
def forestProjectApproval (consentFromOriginalApprovingAuthority submittedUnderNationalConstructionProcedure : Bool) : Bool :=
  consentFromOriginalApprovingAuthority && submittedUnderNationalConstructionProcedure

theorem forestProjectApprovalRequiresConsentFromOriginalApprovingAuthority (consentFromOriginalApprovingAuthority submittedUnderNationalConstructionProcedure : Bool)
    (h : forestProjectApproval consentFromOriginalApprovingAuthority submittedUnderNationalConstructionProcedure = true) : consentFromOriginalApprovingAuthority = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestProjectApproval true true = true := rfl
example : forestProjectApproval false true = false := rfl

/- 原文
第二十三条　公益性森林公园不得出售门票，但可以按照森林公园总体规划开展的经营开发活动，取得的收入应当于森林公园的建设和维护。
经营性森林公园的经营管理机构应当按照价格主管部门审批的标准，出售门票。
-/

/- 经营性公园售票。经营性森林公园管理机构应按价格主管部门审批标准出售门票 -/
def commercialParkTickets (commercialParkOperatorSellsTickets followsApprovedPriceStandard : Bool) : Bool :=
  commercialParkOperatorSellsTickets && followsApprovedPriceStandard

theorem commercialParkTicketsRequiresCommercialParkOperatorSellsTickets (commercialParkOperatorSellsTickets followsApprovedPriceStandard : Bool)
    (h : commercialParkTickets commercialParkOperatorSellsTickets followsApprovedPriceStandard = true) : commercialParkOperatorSellsTickets = true :=
  (Bool.and_eq_true_iff.mp h).1

example : commercialParkTickets true true = true := rfl
example : commercialParkTickets false true = false := rfl

/- 原文
第二十四条　在森林公园内进行科学研究、标本采集、影视拍摄的，应当制定保护措施和活动计划，并报林业行政主管部门审核同意。
在森林公园内进行文艺演出和从事其他大型团体活动的，应当向森林公园经营管理机构提交申请和活动计划，制定保护措施，并到有关部门办理批准手续。
-/

/- 第二款大型团体活动程序。大型团体活动须向经营管理机构提交申请和活动计划，并制定保护措施及办理批准手续 -/
def groupActivityApplication (submitsApplicationAndPlanToOperator hasProtectiveMeasuresAndApprovals : Bool) : Bool :=
  submitsApplicationAndPlanToOperator && hasProtectiveMeasuresAndApprovals

theorem groupActivityApplicationRequiresSubmitsApplicationAndPlanToOperator (submitsApplicationAndPlanToOperator hasProtectiveMeasuresAndApprovals : Bool)
    (h : groupActivityApplication submitsApplicationAndPlanToOperator hasProtectiveMeasuresAndApprovals = true) : submitsApplicationAndPlanToOperator = true :=
  (Bool.and_eq_true_iff.mp h).1

example : groupActivityApplication true true = true := rfl
example : groupActivityApplication false true = false := rfl

/- 原文
第二十五条　森林公园所在地的森林公安机关，可以根据需要依法在森林公园设置派出机构，维护森林公园内的治安秩序。
-/

/- 派出机构设立权限。所在地森林公安机关可以根据需要依法在森林公园设立派出机构 -/
def forestPoliceBranchDecision (localForestPoliceActs necessaryAndLawfullyEstablished : Bool) : Bool :=
  localForestPoliceActs && necessaryAndLawfullyEstablished

theorem forestPoliceBranchDecisionRequiresLocalForestPoliceActs (localForestPoliceActs necessaryAndLawfullyEstablished : Bool)
    (h : forestPoliceBranchDecision localForestPoliceActs necessaryAndLawfullyEstablished = true) : localForestPoliceActs = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestPoliceBranchDecision true true = true := rfl
example : forestPoliceBranchDecision false true = false := rfl

/- 原文
第二十八条　森林公园景区内禁止下列行为：
（一）毁林开垦，擅自开矿、采石、挖沙；
（二）毁坏或者擅自移动园内设施和游览服务警示标志；
（三）擅自取土、放牧或者采集花木、种子、果实、药材和其他林副产品；
（四）在林木、公共设施上涂写、刻划；
（五）排放超标准的废水、废气和生活污水，乱倒乱扔生活垃圾、废弃物、污染物；
（六）填堵或者擅自改变自然水系；
（七）不按指定地点进行经营活动；
（八）采伐、损毁森林公园内古树名木；
（九）擅自在森林公园内采集或者猎捕、伤害国家和省保护的野生动植物。因特殊情况确需采集或者猎捕的，应当依法办理采集证或者猎捕证，并按照采集证或者猎捕证规定的种类、数量、地点和期限进行采集或者猎捕。
-/

/- 第七项指定经营地点。森林公园景区内不得在非指定地点经营 -/
def designatedTradingArea (conductsBusinessInScenicArea outsideDesignatedLocation : Bool) : Bool :=
  conductsBusinessInScenicArea && outsideDesignatedLocation

theorem designatedTradingAreaRequiresConductsBusinessInScenicArea (conductsBusinessInScenicArea outsideDesignatedLocation : Bool)
    (h : designatedTradingArea conductsBusinessInScenicArea outsideDesignatedLocation = true) : conductsBusinessInScenicArea = true :=
  (Bool.and_eq_true_iff.mp h).1

example : designatedTradingArea true true = true := rfl
example : designatedTradingArea false true = false := rfl

/- 原文
第二十九条　在森林公园的主要景点和核心景区，除必要的保护设施外，不得擅自建设宾馆、招待所、疗养院和其他工程设施。
-/

/- 核心景区设施管理。主要景点和核心景区未经许可不得建设宾馆等非必要保护设施 -/
def coreAreaConstructionControl (inMainAttractionOrCoreArea unauthorizedNonProtectionConstruction : Bool) : Bool :=
  inMainAttractionOrCoreArea && unauthorizedNonProtectionConstruction

theorem coreAreaConstructionControlRequiresInMainAttractionOrCoreArea (inMainAttractionOrCoreArea unauthorizedNonProtectionConstruction : Bool)
    (h : coreAreaConstructionControl inMainAttractionOrCoreArea unauthorizedNonProtectionConstruction = true) : inMainAttractionOrCoreArea = true :=
  (Bool.and_eq_true_iff.mp h).1

example : coreAreaConstructionControl true true = true := rfl
example : coreAreaConstructionControl false true = false := rfl

/- 原文
第三十条　森林公园经营管理机构应当组织专业人员对森林公园内有害生物进行调查和监测；发现有害生物危害严重的，应当采取应急措施，并报告当地人民政府和林业行政主管部门。
-/

/- 严重危害报告程序。发现严重危害后报告当地政府和林业行政主管部门 -/
def forestGovernmentNotification (reportedToLocalGovernment reportedToForestryAuthority : Bool) : Bool :=
  reportedToLocalGovernment && reportedToForestryAuthority

theorem forestGovernmentNotificationRequiresReportedToLocalGovernment (reportedToLocalGovernment reportedToForestryAuthority : Bool)
    (h : forestGovernmentNotification reportedToLocalGovernment reportedToForestryAuthority = true) : reportedToLocalGovernment = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestGovernmentNotification true true = true := rfl
example : forestGovernmentNotification false true = false := rfl

/- 原文
第三十二条　违反本条例规定，有下列行为之一的，由林业行政主管部门按照下列规定给予处罚：
（一）违反第八条规定擅自设立森林公园的，责令限期改正，没收违法所得；逾期不改正的，可处以一万元以上三万元以下罚款；
（二）违反第十八条规定森林公园的建设没有按照总体规划进行的，责令停止建设，恢复原状；造成森林资源等破坏的，依法赔偿损失，并处以被破坏森林资源价值一倍以上五倍以下罚款；
（三）违反第二十八条第（二）项规定的，责令赔偿损失、恢复原状；
（四）违反第二十八条第（三）项规定的，责令改正；情节严重的，可处以二百元以下罚款；
（五）违反第二十八条第（四）项规定的，责令采取补救措施，可处以二百元以下罚款；
（六）违反第二十八条第（八）项规定的，按古树名木的价值赔偿损失，并处以五万元以上十万元以下罚款；
（七）违反第十十八条第（九）项规定的，按《中华人民共和国野生动物保护法》的有关规定处罚；
（八）违反第二十九条规定擅自建设宾馆、招待所、疗养院和其他工程设施的，责令停止建设，限期恢复原状，并处以一万元以上五万元以下罚款。
违反本条例第二十八条第（一）、（五）、（六）、（七）项规定的，由相关行政管理部门依据有关法律、法规给予处罚。
-/

/- 第一项罚款区间。擅自设立森林公园并逾期不改可以罚款一万至三万元 -/
def unauthorizedForestParkFine (yuan : Nat) : Bool :=
  decide (10000 ≤ yuan ∧ yuan ≤ 30000)

theorem unauthorizedForestParkFineBoundary : unauthorizedForestParkFine 10000 = true := by decide

example : unauthorizedForestParkFine 10000 = true := by decide
example : unauthorizedForestParkFine 9999 = false := by decide

/- 原文
第三十三条　林业行政主管部门和森林公园经营管理机构及其工作人员违反本条例规定，有下列行为之一的，对主管人员和直接责任人依法给予行政处分；构成犯罪的，依法追究刑事责任：
（一）不依照本条例规定实施行政许可的；
（二）发现违法行为不查处的；
（三）违法实施行政或者作出其他行政处理决定的；
（四）其他徇私舞弊、滥用职权、玩忽职守的。
-/

/- 第一项行政责任。林业主管部门或管理机构及工作人员未依法实施行政许可的，依法处分主管人员和直接责任人 -/
def licensingAccountability (coveredAuthorityOrStaff violatedLicensingRules : Bool) : Bool :=
  coveredAuthorityOrStaff && violatedLicensingRules

theorem licensingAccountabilityRequiresCoveredAuthorityOrStaff (coveredAuthorityOrStaff violatedLicensingRules : Bool)
    (h : licensingAccountability coveredAuthorityOrStaff violatedLicensingRules = true) : coveredAuthorityOrStaff = true :=
  (Bool.and_eq_true_iff.mp h).1

example : licensingAccountability true true = true := rfl
example : licensingAccountability false true = false := rfl

end LocalLaw.«河南省».«洛阳市».«洛阳市森林公园管理条例»
