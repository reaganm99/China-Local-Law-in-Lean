import Std

/- 《济南市公共场所治安管理办法》
济南市人民代表大会常务委员会 · 索引公布日 2004-09-23
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
-/

namespace LocalLaw.«山东省».«济南市».«济南市公共场所治安管理办法»

/- 原文
第一条　为维护公共场所治安秩序、保障公共安全和公民的合法权益，根据《中华人民共和国治安管理处罚条例》和有关法律、法规的规定，结合本市实际，制定本办法。
-/

/- 公共安全及合法权益立法目的。保障公共安全和公民合法权益为并列目的。 -/
def publicProtectionPurposes (protectsPublicSafety : Bool) (protectsLawfulRights : Bool) : Prop :=
  protectsPublicSafety = true ∧ protectsLawfulRights = true

theorem publicProtectionPurposesCharacterization (protectsPublicSafety : Bool) (protectsLawfulRights : Bool) :
    publicProtectionPurposes protectsPublicSafety protectsLawfulRights ↔ protectsPublicSafety = true ∧ protectsLawfulRights = true := by
  rfl

example : publicProtectionPurposes true true := by
  unfold publicProtectionPurposes
  decide

example : ¬ publicProtectionPurposes true false := by
  unfold publicProtectionPurposes
  decide

/- 原文
第二条　本办法适用于本市行政区域内对外营业或开放的下列公共场所：
（一）影剧院、俱乐部、录像放映点、音乐厅、卡拉OK厅、曲艺厅、舞厅（场）、夜总会、游艺室、游乐场、电子游戏室；
（二）文化宫（馆、站）、青（少）年宫、群众艺术馆；
（三）体育场（馆）、游泳池（馆）、水上娱乐场、赛车场、跑马场、溜冰场、健身房、台球场（室）、武术馆、网球场、保龄球场、高尔夫球场（馆）、营业性射击场（室）；
（四）博物馆、美术馆、展览馆、图书馆、纪念馆；
（五）公园、广场、风景游览区、公墓、烈士陵园；
（六）饭店、酒馆（吧）、氧吧、冷饮店、茶馆（楼）、咖啡馆（厅）、理发店、美容厅、浴室；
（七）车站、码头、渡口、民用飞机场；
（八）各类市场及商场（店）；
（九）用于举办订货会、展览（销）会、物资交流会、灯会、庙会、山会、体育比赛、文艺演出等涉及公共安全活动的临时场所；
（十）市公安局确定应列入本办法管理的其它公共场所。
-/

/- 图书馆适用范围。在本市行政区域内且对外开放的图书馆属于列举场所。 -/
def libraryCovered (withinCity : Bool) (openToPublic : Bool) : Prop :=
  withinCity = true ∧ openToPublic = true

theorem libraryCoveredCharacterization (withinCity : Bool) (openToPublic : Bool) :
    libraryCovered withinCity openToPublic ↔ withinCity = true ∧ openToPublic = true := by
  rfl

example : libraryCovered true true := by
  unfold libraryCovered
  decide

example : ¬ libraryCovered true false := by
  unfold libraryCovered
  decide

/- 原文
第三条　市公安局是本市公共场所治安管理的主管机关，县（市、区）公安机关负责对所辖行政区域内公共场所的治安管理。
工商行政管理、文化、广播电视、新闻出版、体育、园林、旅游等部门应按照各自职责，配合公安机关做好公共场所的治安管理工作。
-/

/- 县级公安机关的属地管理。以该公共场所在本辖区内为县级公安机关的属地管理条件，分别示例县与区。 -/
def localJurisdiction (withinCounty : Bool) (withinDistrict : Bool) : Prop :=
  withinCounty = true ∨ withinDistrict = true

theorem localJurisdictionCharacterization (withinCounty : Bool) (withinDistrict : Bool) :
    localJurisdiction withinCounty withinDistrict ↔ withinCounty = true ∨ withinDistrict = true := by
  rfl

example : localJurisdiction false true := by
  unfold localJurisdiction
  decide

example : ¬ localJurisdiction false false := by
  unfold localJurisdiction
  decide

/- 原文
第五条　对公共场所治安管理按照谁主办，谁负责的原则，实行治安责任制。公共场所经营的法定代表人或主要负责人为本场所的治安责任人，应当对经营的公共场所的安全负责，落实安全措施，维护治安秩序。
-/

/- 经营场所治安责任人身份。法定代表人或主要负责人为治安责任人。 -/
def responsibleOperator (legalRepresentative : Bool) (principalManager : Bool) : Prop :=
  legalRepresentative = true ∨ principalManager = true

theorem responsibleOperatorCharacterization (legalRepresentative : Bool) (principalManager : Bool) :
    responsibleOperator legalRepresentative principalManager ↔ legalRepresentative = true ∨ principalManager = true := by
  rfl

example : responsibleOperator false true := by
  unfold responsibleOperator
  decide

example : ¬ responsibleOperator false false := by
  unfold responsibleOperator
  decide

/- 原文
第七条　公共场所必须符合下列安全规定：
（一）建（构）筑物和各种设施坚固安全；
（二）疏散道口畅通；
（三）符合国家消防有关规定；
（四）设置明显的导向标志；
（五）有足够的照明设备和突然停电时的应急措施；
（六）配备安装必要的报警、监控等安全防范设施；
（七）危险的路段、部位，设置护栏等安全设施；
（八）禁止游客、顾客、观众进入的区域，应设置明显标志；
（九）市公安局依据法律、法规和规章制定的其他有关安全规定。
-/

/- 导向标志及照明要求。选择第四项和第五项中的明显导向标志、足够照明设备。 -/
def signageAndLighting (clearDirectionSigns : Bool) (adequateLighting : Bool) : Prop :=
  clearDirectionSigns = true ∧ adequateLighting = true

theorem signageAndLightingCharacterization (clearDirectionSigns : Bool) (adequateLighting : Bool) :
    signageAndLighting clearDirectionSigns adequateLighting ↔ clearDirectionSigns = true ∧ adequateLighting = true := by
  rfl

example : signageAndLighting true true := by
  unfold signageAndLighting
  decide

example : ¬ signageAndLighting true false := by
  unfold signageAndLighting
  decide

/- 原文
第八条　公共场所严禁下列行为：
（一）打架斗殴、寻衅滋事、侮辱妇女；
（二）卖淫、嫖娼或者组织、强迫、引诱、容留、介绍他人卖淫嫖娼；
（三）吸毒、贩毒；
（四）赌博或者为赌博提供条件；
（五）算命、测字及其他封建迷信活动；
（六）制作、复制、出售、出租或者传播淫秽物品；
（七）非法携带枪支弹药、管制刀具和易燃易爆、剧毒、腐蚀、放射性等危险物品；
（八）污损文物古迹、古树名木、雕塑、建筑设施；
（九）进行色情服务或者组织、雇佣、引诱、容留、介绍他人从事色情服务；
（十）法律、法规规定禁止的其他扰乱社会治安行为。
-/

/- 文物古迹和古树名木保护。选择第八项中的污损文物古迹或古树名木禁令。 -/
def heritageDamageProhibited (damagesHistoricSite : Bool) (damagesProtectedTree : Bool) : Prop :=
  damagesHistoricSite = true ∨ damagesProtectedTree = true

theorem heritageDamageProhibitedCharacterization (damagesHistoricSite : Bool) (damagesProtectedTree : Bool) :
    heritageDamageProhibited damagesHistoricSite damagesProtectedTree ↔ damagesHistoricSite = true ∨ damagesProtectedTree = true := by
  rfl

example : heritageDamageProhibited false true := by
  unfold heritageDamageProhibited
  decide

example : ¬ heritageDamageProhibited false false := by
  unfold heritageDamageProhibited
  decide

/- 原文
第九条　公共场所的经营单位和个体经营者必须遵守下列治安规定：
（一）建立治安保卫组织、配备治安保卫人员或保安人员。治安保卫、保安人员应当选用思想品德好、具有一定工作能力的人员担任；
（二）治安责任人和治安保卫或保安人员上岗前应当按照公安机关的要求进行业务培训；
（三）建立健全各项安全管理规章制度；在醒目位置悬挂张贴顾客、游客或观众须知和有关安全规定；
（四）文化娱乐、服务场所内禁止设置封闭式包间，包间门离地面一点四至一点八米之间须设置能展示室内整体环境的通体透明玻璃，包间内不得设暗门或反锁；照明度每平方米不得低于五勒克斯；
（五）核定人员容量，严禁超员；
（六）禁止醉酒者和精神病患者入场；
（七）禁止中小学生和学龄前儿童进入的场所应设置明显的禁入标志；
（八）对场所内发生的违法犯罪行为，应及时制止并向公安机关报告；
（九）公共场所的营业结束时间超过午夜零时的，应将采取的安全措施报当地公安机关同意；
（十）应遵守的其他各项治安管理规定。
-/

/- 核定容量与超员判断。在核定人员容量后，到场人数严格超过容量即属超员。 -/
def operatorOverCapacity (attendance : Nat) (approvedCapacity : Nat) : Prop :=
  approvedCapacity < attendance

theorem operatorOverCapacityCharacterization (attendance : Nat) (approvedCapacity : Nat) :
    operatorOverCapacity attendance approvedCapacity ↔ attendance > approvedCapacity := by
  rfl

example : operatorOverCapacity 101 100 := by
  unfold operatorOverCapacity
  decide

example : ¬ operatorOverCapacity 100 100 := by
  unfold operatorOverCapacity
  decide

/- 原文
第十四条　经批准举办的活动，主办单位和个人必须做好以下安全保卫工作：
（一）对参加活动的人员进行安全教育；
（二）参加活动人数不得超过核定的容量；临时搭建的设施和使用的电器、照明设备、装饰材料等应当符合规定，并经有关部门鉴定合格；
（三）活动期间，不得擅自变更活动的项目、内容和日程安排；应当组织足够的治安、保安人员，保障活动的安全；
（四）按照公安机关要求，设置临时停车场和交通标志，负责组织车辆的停放和管理；
（五）公安机关提出的其他安全措施。
-/

/- 批准活动的参加人数限制。人数不得超过核定容量，等于容量仍满足本项。 -/
def eventWithinCapacity (attendance : Nat) (approvedCapacity : Nat) : Prop :=
  attendance ≤ approvedCapacity

theorem eventWithinCapacityCharacterization (attendance : Nat) (approvedCapacity : Nat) :
    eventWithinCapacity attendance approvedCapacity ↔ approvedCapacity ≥ attendance := by
  rfl

example : eventWithinCapacity 100 100 := by
  unfold eventWithinCapacity
  decide

example : ¬ eventWithinCapacity 101 100 := by
  unfold eventWithinCapacity
  decide

/- 原文
第十五条　对批准举办的活动，公安机关必须做好以下安全保卫工作：
（一）对场地、设施进行安全检查；
（二）监制、监发各类票证，核定人员容量；
（三）需要时派出警力协助主办单位维持治安、交通秩序，做好处置治安事件的应急准备；
（四）其他安全保卫工作。
-/

/- 批准活动的票证管理与容量核定。第二项涉及监制监发票证与核定人员容量。 -/
def ticketAndCapacityDuties (supervisesTicketing : Bool) (assessesCapacity : Bool) : Prop :=
  supervisesTicketing = true ∧ assessesCapacity = true

theorem ticketAndCapacityDutiesCharacterization (supervisesTicketing : Bool) (assessesCapacity : Bool) :
    ticketAndCapacityDuties supervisesTicketing assessesCapacity ↔ supervisesTicketing = true ∧ assessesCapacity = true := by
  rfl

example : ticketAndCapacityDuties true true := by
  unfold ticketAndCapacityDuties
  decide

example : ¬ ticketAndCapacityDuties true false := by
  unfold ticketAndCapacityDuties
  decide

/- 原文
第十六条　执行本办法，符合下列条件之一的，由所在单位、上级主管部门、公安机关或者人民政府给予表彰或奖励：
（一）认真落实安全和治安防范措施成绩显著的；
（二）制止违法犯罪行为或抓获违法犯罪分子的；
（三）积极协助公安机关查破案件的；
（四）在同治安灾害事故斗争中作出突出贡献的。
-/

/- 协助查破案件的表彰条件。第三项将积极协助公安机关查破案件列为独立条件。 -/
def recognitionForCaseAssistance (activelyAssistedCase : Bool) : Prop :=
  activelyAssistedCase = true

theorem recognitionForCaseAssistanceCharacterization (activelyAssistedCase : Bool) :
    recognitionForCaseAssistance activelyAssistedCase ↔ activelyAssistedCase = true := by
  rfl

example : recognitionForCaseAssistance true := by
  unfold recognitionForCaseAssistance
  decide

example : ¬ recognitionForCaseAssistance false := by
  unfold recognitionForCaseAssistance
  decide

/- 原文
第十七条　违反本办法第七条、第十四条规定的，责令限期改正；逾期不改正的，依据《中华人民共和国治安管理处罚条例》第二十条规定予以处罚；对有发生重大治安灾害事故可能的公共场所和活动，责令限期停业整改或者责令停止举办活动。\
-/

/- 进入援引条款处罚程序。违反第七条或第十四条且逾期不改正。 -/
def citedPenaltyTrigger (coveredViolation : Bool) (uncorrectedAfterDeadline : Bool) : Prop :=
  coveredViolation = true ∧ uncorrectedAfterDeadline = true

theorem citedPenaltyTriggerCharacterization (coveredViolation : Bool) (uncorrectedAfterDeadline : Bool) :
    citedPenaltyTrigger coveredViolation uncorrectedAfterDeadline ↔ coveredViolation = true ∧ uncorrectedAfterDeadline = true := by
  rfl

example : citedPenaltyTrigger true true := by
  unfold citedPenaltyTrigger
  decide

example : ¬ citedPenaltyTrigger true false := by
  unfold citedPenaltyTrigger
  decide

/- 原文
第二十六条　本办法自1997年1月1日起施行。
-/

/- 施行日。以 YYYYMMDD 表示可比较日历日期，1997 年 1 月 1 日为起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterStatedStart (calendarDate : Nat) : Prop :=
  19970101 ≤ calendarDate

theorem onOrAfterStatedStartCharacterization (calendarDate : Nat) :
    onOrAfterStatedStart calendarDate ↔ calendarDate ≥ 19970101 := by
  rfl

example : onOrAfterStatedStart 19970101 := by
  unfold onOrAfterStatedStart
  decide

example : ¬ onOrAfterStatedStart 19961231 := by
  unfold onOrAfterStatedStart
  decide

end LocalLaw.«山东省».«济南市».«济南市公共场所治安管理办法»


/- 《济南市公共场所治安管理办法》
济南市人民代表大会常务委员会 · 索引公布日 2004-09-23
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
-/

namespace LocalLaw.«山东省».«济南市».«济南市公共场所治安管理办法».Extra10

/- 原文
第十条　开办营业性射击场（室）的，须经省级人民政府公安机关批准，办理持枪证件，并领取营业执照后，方可从事射击经营活动。
-/

/- 行政许可。经营性场所开办须省级公安批准、办理有关证件并领取营业执照。 -/
def shootingVenueBusinessLicenses10 (commercialVenue provincialPoliceApproval firearmsDocument businessLicense : Bool) : Bool := commercialVenue && provincialPoliceApproval && firearmsDocument && businessLicense
theorem shootingVenueBusinessLicenses10Positive : shootingVenueBusinessLicenses10 true true true true = true := rfl
example : shootingVenueBusinessLicenses10 true true true true = true := rfl
example : shootingVenueBusinessLicenses10 true true false true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市公共场所治安管理办法».Extra10
