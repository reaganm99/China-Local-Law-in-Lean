import Std

/- 《蚌埠市院前医疗急救条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2025-07-18，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市院前医疗急救条例»

/- 原文
第一条　为了规范院前医疗急救行为，提高院前医疗急救水平，促进院前医疗急救事业发展，保障公民生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 制定目的。规范急救行为、提高水平、促进事业发展，保障生命安全和身体健康。 -/
inductive EmergencyCarePurposeCase where
  | regulateCare | improveCare | developServices | protectLife | protectHealth | commercialAdvertising

def EmergencyCarePurposeMatches : EmergencyCarePurposeCase → Bool
  | .regulateCare => true
  | .improveCare => true
  | .developServices => true
  | .protectLife => true
  | .protectHealth => true
  | .commercialAdvertising => false

theorem EmergencyCarePurposeListedCase : EmergencyCarePurposeMatches .regulateCare = true := by decide

example : EmergencyCarePurposeMatches .protectHealth = true := by decide
example : EmergencyCarePurposeMatches .commercialAdvertising = false := by decide

/- 原文
第三条　本条例所称院前医疗急救，是指急救中心、急救网络医院、急救站等（以下统称院前医疗急救机构）按照统一指挥调度，将患者送达医疗机构救治前开展的以现场抢救、运送途中紧急救治和监护为主的医疗活动。
本条例所称急救中心，是指接受卫生健康主管部门委托，负责本行政区域内院前医疗急救服务的指挥调度、组织实施工作的机构。
本条例所称急救网络医院，是指由卫生健康主管部门按照规定条件和程序确定，接受急救中心指令，承担急救任务的医疗机构。
本条例所称急救站，是指根据规划由急救中心、急救网络医院设置，用于院前医疗急救人员值守备勤、具体开展院前医疗急救服务的单位。
本条例所称急救车辆，是指符合卫生行业标准、用于院前医疗急救的救护车。
-/

/- 机构分类。列举具名的院前医疗急救机构类型。 -/
inductive EmergencyProviderTypesCase where
  | emergencyCenter | networkHospital | station | dispatchVehicle

def EmergencyProviderTypesMatches : EmergencyProviderTypesCase → Bool
  | .emergencyCenter => true
  | .networkHospital => true
  | .station => true
  | .dispatchVehicle => false

theorem EmergencyProviderTypesListedCase : EmergencyProviderTypesMatches .emergencyCenter = true := by decide

example : EmergencyProviderTypesMatches .station = true := by decide
example : EmergencyProviderTypesMatches .dispatchVehicle = false := by decide

/- 原文
第十三条　市、县（区）人民政府应当按照医疗急救网络设置规划确定的配置数量和标准配备院前医疗急救车辆。
院前医疗急救车辆实行编号管理，按照规定喷涂统一的院前医疗急救标志以及名称，安装定位系统、通讯设备和视频监控系统，配备警报器、标志灯具、急救设备和药品。
市、县急救中心应当至少配备一辆急救指挥车。
-/

/- 急救指挥车数量。市、县急救中心应至少配备一辆急救指挥车。 -/
def meetsCommandVehicleMinimum (vehicles : Nat) : Bool :=
  decide (1 ≤ vehicles)

theorem meetsCommandVehicleMinimumAtBoundary : meetsCommandVehicleMinimum 1 = true := by decide

example : meetsCommandVehicleMinimum 2 = true := by decide
example : meetsCommandVehicleMinimum 0 = false := by decide

/- 原文
第十四条　急救车辆由急救中心统一指挥调度，任何单位和个人不得擅自使用。
急救网络医院、急救站应当设立急救车辆专用通道和停车位，保证通畅，禁止其他车辆停放；不具备停车条件的，公安机关和城市管理部门可以根据具体条件，保障安全的前提下，就近在公共区域施划专用停车泊位。
-/

/- 统一调度主体。急救车辆由急救中心统一指挥调度。 -/
inductive DispatchAuthorityCase where
  | emergencyCenter | individual

def DispatchAuthorityMatches : DispatchAuthorityCase → Bool
  | .emergencyCenter => true
  | .individual => false

theorem DispatchAuthorityListedCase : DispatchAuthorityMatches .emergencyCenter = true := by decide

example : DispatchAuthorityMatches .emergencyCenter = true := by decide
example : DispatchAuthorityMatches .individual = false := by decide

/- 原文
第十六条　公共交通工具、公共场所和其他人员密集场所的经营单位或者管理单位，应当制定具体的应急预案，配置必要的急救药品和自动体外除颤器等急救设备设施，组织人员接受急救知识和技能培训，在灾害事故发生时协助院前医疗急救人员进行现场救治。
-/

/- 预案制定主体。场所或公共交通工具的经营单位或者管理单位应制定具体应急预案。 -/
inductive EmergencyPlanningCase where
  | operator | manager | visitor

def EmergencyPlanningMatches : EmergencyPlanningCase → Bool
  | .operator => true
  | .manager => true
  | .visitor => false

theorem EmergencyPlanningListedCase : EmergencyPlanningMatches .operator = true := by decide

example : EmergencyPlanningMatches .manager = true := by decide
example : EmergencyPlanningMatches .visitor = false := by decide

/- 原文
第十八条　院前医疗急救专用呼叫号码为“120”，实行二十四小时急救呼叫受理服务。
急救中心应当设置“120”指挥调度中心，并根据人口规模、急救呼叫业务量设置足够数量的“120”专线电话线路、应急通信终端、受理席位和指挥调度人员。
-/

/- 急救专用呼叫号码。院前医疗急救专用呼叫号码为120。 -/
def isEmergencyServiceNumber (number : String) : Bool :=
  number == "120"

theorem emergencyServiceNumberIs120 : isEmergencyServiceNumber "120" = true := by decide

example : isEmergencyServiceNumber "120" = true := by decide
example : isEmergencyServiceNumber "020" = false := by decide

/- 原文
第二十条　“120”指挥调度中心接到急救呼叫信息后，指挥调度人员应当及时接听呼救电话，向急救站发出调度指令，必要时可以对患者或者现场其他人员提供急救指导建议。
-/

/- 调度职责。调度人员应及时接听呼救电话并向急救站发出指令。 -/
inductive DispatchResponseCase where
  | answerPromptly | issueStationOrder | processBilling

def DispatchResponseMatches : DispatchResponseCase → Bool
  | .answerPromptly => true
  | .issueStationOrder => true
  | .processBilling => false

theorem DispatchResponseListedCase : DispatchResponseMatches .answerPromptly = true := by decide

example : DispatchResponseMatches .issueStationOrder = true := by decide
example : DispatchResponseMatches .processBilling = false := by decide

/- 原文
第二十九条　生活无着的流浪、乞讨人员符合救助条件的，其院前医疗急救救治费用按照国家、省和本市有关规定执行。
对在本市行政区域内发生急危重症需要急救且符合救助条件的患者所产生的急救费用，院前医疗急救机构和医疗机构可以按照国家、省和本市有关规定，申请使用疾病应急救助基金。
-/

/- 疾病应急救助基金申请。对本市发生急危重症且需要急救并符合救助条件的患者，具名机构可依法申请使用基金。 -/
def mayApplyForEmergencyAid (listedInstitution localEmergency needsCare eligible : Bool) : Bool :=
  listedInstitution && localEmergency && needsCare && eligible

theorem aidEligibilityIsRequired (institution localEmergency needsCare : Bool) :
    mayApplyForEmergencyAid institution localEmergency needsCare false = false := by
  simp [mayApplyForEmergencyAid]

example : mayApplyForEmergencyAid true true true true = true := by decide
example : mayApplyForEmergencyAid true false true true = false := by decide

/- 原文
第三十二条　禁止下列扰乱院前医疗急救秩序的行为：
（一）冒用院前医疗急救标志图案；
（二）设置“120”以外的急救服务电话；
（三）假冒“120”急救车辆开展院前医疗急救活动；
（四）恶意拨打“120”急救服务电话；
（五）阻碍“120”急救车辆通行；
（六）损毁“120”急救车辆及急救器械、设备；
（七）侮辱、殴打院前医疗急救人员；
（八）阻碍院前医疗急救人员施救；
（九）扰乱院前医疗急救秩序的其他行为。
有前款第五项至第八项行为之一，院前医疗急救人员拨打“110”求助的，公安机关接到求助后应当及时到达现场处置。
-/

/- 急救服务电话秩序。设置120以外的急救服务电话和恶意拨打120属于禁止行为。 -/
inductive ServiceOrderCase where
  | otherServiceNumber | malicious120Call | legitimate120Call

def ServiceOrderMatches : ServiceOrderCase → Bool
  | .otherServiceNumber => true
  | .malicious120Call => true
  | .legitimate120Call => false

theorem ServiceOrderListedCase : ServiceOrderMatches .otherServiceNumber = true := by decide

example : ServiceOrderMatches .malicious120Call = true := by decide
example : ServiceOrderMatches .legitimate120Call = false := by decide

/- 原文
第三十三条　市、县（区）人民政府应当统筹保障院前医疗急救经费，纳入财政预算管理。
院前医疗急救经费主要用于下列事项：
（一）急救中心、急救站的建设和运行；
（二）购置、更新和维护急救车辆、急救设备、急救器械、通讯设备等，储备应急药品和其他急救物资；
（三）重大活动和突发事件的医疗急救保障处置；
（四）院前医疗急救人员培训和演练，群众性自救、互救知识的宣传教育和公益培训；
（五）其他应当由政府保障的与院前医疗急救相关的事项。
鼓励公民、法人和其他组织对院前医疗急救事业进行捐助和捐赠。
-/

/- 经费保障主体。市、县（区）政府统筹保障并纳入财政预算管理。 -/
inductive BudgetAuthorityCase where
  | city | county | district | village

def BudgetAuthorityMatches : BudgetAuthorityCase → Bool
  | .city => true
  | .county => true
  | .district => true
  | .village => false

theorem BudgetAuthorityListedCase : BudgetAuthorityMatches .city = true := by decide

example : BudgetAuthorityMatches .district = true := by decide
example : BudgetAuthorityMatches .village = false := by decide

/- 原文
第三十五条　急救车辆执行院前医疗急救任务时，享有下列权利：
（一）使用警报器、标志灯具；
（二）在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制；
（三）在禁停区域、路段临时停放；
（四）使用公交专用车道、消防车通道，在高速公路上使用应急车道；
（五）免交停车费；
（六）法律、法规规定的其他权利。
-/

/- 任务期间停车费。急救车辆执行院前医疗急救任务时享有免交停车费的权利。 -/
inductive AmbulanceParkingFeeCase where
  | activeEmergencyMission | unrelatedPrivateTrip

def AmbulanceParkingFeeMatches : AmbulanceParkingFeeCase → Bool
  | .activeEmergencyMission => true
  | .unrelatedPrivateTrip => false

theorem AmbulanceParkingFeeListedCase : AmbulanceParkingFeeMatches .activeEmergencyMission = true := by decide

example : AmbulanceParkingFeeMatches .activeEmergencyMission = true := by decide
example : AmbulanceParkingFeeMatches .unrelatedPrivateTrip = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市院前医疗急救条例»
