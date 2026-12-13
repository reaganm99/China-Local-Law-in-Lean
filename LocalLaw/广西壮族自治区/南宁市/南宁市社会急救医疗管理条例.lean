import Std

/- 《南宁市社会急救医疗管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-04-03
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市社会急救医疗管理条例»

/- 原文
第三条　社会急救医疗实行属地管理。本市行政区域内的各级各类医疗机构和与社会急救医疗行为相关的单位和个人，均应当遵守本条例。
-/

/- 属地适用范围。市域内医疗机构及其他与社会急救医疗行为相关的主体应遵守条例 -/
def emergencyCareScope (inCity medicalInstitution relatedActor : Bool) : Bool :=
  inCity && (medicalInstitution || relatedActor)

theorem emergencyCareScopeTest : emergencyCareScope true false true = true := by decide
example : emergencyCareScope true false true = true := by decide
example : emergencyCareScope false true true = false := by decide

/- 原文
第六条　对在社会急救医疗工作中做出突出贡献的单位和个人，按照国家和自治区有关规定给予表彰、奖励。
-/

/- 表彰奖励条件。突出贡献者依国家和自治区规定获得表彰奖励 -/
def emergencyCareRecognition (outstanding nationalRules regionalRules : Bool) : Bool :=
  outstanding && nationalRules && regionalRules

theorem emergencyCareRecognitionTest : emergencyCareRecognition true true true = true := by decide
example : emergencyCareRecognition true true true = true := by decide
example : emergencyCareRecognition false true true = false := by decide

/- 原文
第七条　市卫生健康主管部门主管本市行政区域内社会急救医疗工作。
县（区）卫生健康主管部门在市卫生健康主管部门指导下负责本辖区内社会急救医疗工作。
发展和改革、教育、工业和信息化、公安、民政、财政、人力资源和社会保障、自然资源、交通运输、应急管理、市场监督管理、医疗保障、市政和园林、机关事务管理、消防救援、红十字会等有关部门和单位按照各自职责，做好社会急救医疗相关工作。
-/

/- 县区职责范围。县区卫生健康部门在市级部门指导下负责本辖区工作 -/
def districtEmergencyResponsibility (districtDepartment withinDistrict cityGuidance : Bool) : Bool :=
  districtDepartment && withinDistrict && cityGuidance

theorem districtEmergencyResponsibilityTest : districtEmergencyResponsibility true true true = true := by decide
example : districtEmergencyResponsibility true true true = true := by decide
example : districtEmergencyResponsibility true false true = false := by decide

/- 原文
第九条　南宁市社会急救医疗网络包括：
（一）南宁急救医疗中心及其分中心；
（二）急救医疗站（点）；
（三）接诊医疗机构。
-/

/- 机构类别。中心及分中心、站点、接诊医疗机构列入社会急救医疗网络 -/
def emergencyNetworkMembership (centerOrBranch station receivingInstitution : Bool) : Bool :=
  centerOrBranch || station || receivingInstitution

theorem emergencyNetworkMembershipTest : emergencyNetworkMembership false true false = true := by decide
example : emergencyNetworkMembership false true false = true := by decide
example : emergencyNetworkMembership false false false = false := by decide

/- 原文
第十三条　机场、火车站、长途汽车客运站、城市轨道交通站点、体育场馆、会展场馆、风景旅游区、大型工矿企业、学校及其他容易发生灾害性、突发性事件的单位，应当配备掌握急救技能的工作人员，协助开展发生在本单位区域内的灾害性、突发性事件的紧急医疗救援工作。
-/

/- 人员配备义务。列举单位及其他容易发生灾害性、突发性事件的单位应配备具备相应技能的工作人员 -/
def emergencyStaffingCompliance (listedUnit eventProne staffed : Bool) : Bool :=
  !(listedUnit || eventProne) || staffed

theorem emergencyStaffingForHighRiskUnit (staffed : Bool) :
    emergencyStaffingCompliance false true staffed = staffed := by cases staffed <;> decide
example : emergencyStaffingCompliance true false true = true := by decide
example : emergencyStaffingCompliance false true false = false := by decide

/- 原文
第十四条　具备下列条件的医疗机构，市卫生健康主管部门可以将其纳入社会急救医疗网络：
（一）设有急诊科，并按照规定配备具有急救医疗专业知识和技能的执业医师、执业护士；
（二）配有抢救监护型救护车，车内设备和急救药品、器械符合配置标准；
（三）具有完善的急救医疗管理制度；
（四）国家和自治区卫生健康主管部门规定的承担院前医疗急救任务应当具备的其他条件。
在急救医疗资源短缺地区，市卫生健康主管部门根据实际需要，可以确定当地符合本条第一款第一项、第二项和第三项规定条件的医疗机构纳入社会急救医疗网络并承担院前医疗急救任务。
-/

/- 纳入网络的行政条件。满足列举三项基本条件并满足其他规定条件，或在资源短缺地区按实际需要适用例外时，可纳入网络 -/
def emergencyNetworkEligibility (staffing ambulanceCompliance governance otherRules shortage needed : Bool) : Bool :=
  staffing && ambulanceCompliance && governance && (otherRules || (shortage && needed))

theorem emergencyNetworkEligibilityTest : emergencyNetworkEligibility true true true false true true = true := by decide
example : emergencyNetworkEligibility true true true false true true = true := by decide
example : emergencyNetworkEligibility true true true false true false = false := by decide

/- 原文
第十五条　南宁急救医疗中心设立“120”调度中心，负责受理紧急医疗呼救。紧急医疗呼救使用“120”特别服务号码。
-/

/- 紧急呼救专号。以号码表示紧急医疗呼救特别服务号码 -/
def emergencyCallNumber (isEmergencyCall : Bool) : Nat :=
  if isEmergencyCall then 120 else 0

theorem emergencyCallNumberTest : emergencyCallNumber true = 120 := by decide
example : emergencyCallNumber true = 120 := by decide
example : emergencyCallNumber false = 0 := by decide

/- 原文
第十六条　急救医疗站（点）实行24小时急救医疗值班制度。
急救医疗站（点）接到“120”调度中心指令，除不可抗力外，应当在市卫生健康主管部门规定的时间内派出“120”急救车和急救人员。
急救医疗站（点）不得拒绝出诊或者拒治、拒运伤病员。
-/

/- 派车行政时限。接到调度指令且无不可抗力时须按主管部门规定时限派出 -/
def dispatchDeadlineApplies (dispatched forceMajeure : Bool) : Bool :=
  dispatched && !forceMajeure

theorem dispatchDeadlineAppliesTest : dispatchDeadlineApplies true false = true := by decide
example : dispatchDeadlineApplies true false = true := by decide
example : dispatchDeadlineApplies true true = false := by decide

/- 原文
第十九条　急救人员将患者送达接诊医疗机构后，接诊医疗机构相关人员应当及时与急救人员办理患者交接的书面手续，按照首诊负责制的要求采取措施进行救治，不得以任何理由拒绝或者推诿，不得无故占用救护车的设施、设备。
-/

/- 书面交接。送达接诊医疗机构后须及时办理书面交接 -/
def patientHandoverCompliance (arrived timelyWrittenHandover : Bool) : Bool :=
  !arrived || timelyWrittenHandover

theorem patientHandoverComplianceTest : patientHandoverCompliance true true = true := by decide
example : patientHandoverCompliance true true = true := by decide
example : patientHandoverCompliance true false = false := by decide

/- 原文
第二十一条　急救医疗站（点）、接诊医疗机构应当及时将实施的急救医疗情况报告“120”调度中心。
-/

/- 行政报告义务。急救站点和接诊医疗机构实施急救医疗后须及时向调度中心报告 -/
def emergencyCareReport (station receivingInstitution providedCare : Bool) : Bool :=
  (station || receivingInstitution) && providedCare

theorem emergencyCareReportTest : emergencyCareReport false true true = true := by decide
example : emergencyCareReport false true true = true := by decide
example : emergencyCareReport false true false = false := by decide

/- 原文
第二十三条　“120”急救车应当按照规定喷涂统一的标志图案，安装警报器、标志灯具，车载装备应当符合标准。
非“120”急救车不得喷涂“120”“院前医疗急救”“南宁急救”等急救标识。
值班“120”急救车应当专车专用，任何单位和个人不得使用其从事非院前医疗急救活动。
-/

/- 专车专用与标识限制。非急救车辆不得喷涂急救标识，值班急救车辆不得被用于非院前急救活动 -/
def emergencyVehicleUseCompliance (designated onDuty marked nonEmergencyUse : Bool) : Bool :=
  (designated || !marked) && (!(designated && onDuty) || !nonEmergencyUse)

theorem emergencyVehicleUseComplianceTest : emergencyVehicleUseCompliance true true true false = true := by decide
example : emergencyVehicleUseCompliance true true true false = true := by decide
example : emergencyVehicleUseCompliance false false true false = false := by decide

/- 原文
第二十四条　社会急救医疗的出车、出诊、抢救、治疗等收费，按照医疗保障主管部门核定的项目和标准收取，收费标准应当向社会公示。
伤病员或者其家属应当按照规定支付急救医疗费用。
-/

/- 收费与公示。按核定项目及标准收费，收费标准向社会公示 -/
def emergencyFeeCompliance (approvedItems approvedRates publicRates : Bool) : Bool :=
  approvedItems && approvedRates && publicRates

theorem emergencyFeeComplianceTest : emergencyFeeCompliance true true true = true := by decide
example : emergencyFeeCompliance true true true = true := by decide
example : emergencyFeeCompliance true true false = false := by decide

/- 原文
第二十六条　市、县（区）人民政府应当将社会急救医疗专项经费列入财政预算，专项用于社会急救医疗工作。社会急救医疗专项经费用于下列事项：
（一）社会急救医疗网络建设和运行；
（二）应急药品储备和其他急救物资储备；
（三）重大活动的急救医疗保障；
（四）突发性事件的急救医疗；
（五）急救人员培训和演练；
（六）群众性自救、互救知识的宣传教育；
（七）补助急救医疗站（点）开展“120”急救医疗的支出；
（八）市、县（区）人民政府规定的其他用途。
社会急救医疗专项经费专款专用，不得挤占挪用。财政、审计部门应当对社会急救医疗专项经费的使用进行监督。
-/

/- 专项经费管理。将急救医疗专项经费列入预算且专款专用 -/
def emergencyBudgetCompliance (budgeted designatedUse : Bool) : Bool :=
  budgeted && designatedUse

theorem emergencyBudgetComplianceTest : emergencyBudgetCompliance true true = true := by decide
example : emergencyBudgetCompliance true true = true := by decide
example : emergencyBudgetCompliance true false = false := by decide

/- 原文
第二十八条　执行急救任务的救护车辆享有道路优先通行权，在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制，在禁停路段可临时停放。
-/

/- 急救任务道路通行例外。执行急救任务且确保安全时适用所列道路通行限制例外 -/
def emergencyRoadException (executingTask safe : Bool) : Bool :=
  executingTask && safe

theorem emergencyRoadExceptionTest : emergencyRoadException true true = true := by decide
example : emergencyRoadException true true = true := by decide
example : emergencyRoadException true false = false := by decide

/- 原文
第二十九条　参加职工基本医疗保险、城乡居民基本医疗保险的伤病员接受急救医疗期间，享受基本医疗保险待遇不受定点医疗机构的限制。
-/

/- 保险定点限制例外。参加列举基本医保的伤病员在急救医疗期间享受免受定点限制的待遇 -/
def emergencyInsuranceException (employeeInsurance residentInsurance duringEmergencyCare : Bool) : Bool :=
  (employeeInsurance || residentInsurance) && duringEmergencyCare

theorem emergencyInsuranceExceptionTest : emergencyInsuranceException false true true = true := by decide
example : emergencyInsuranceException false true true = true := by decide
example : emergencyInsuranceException true false false = false := by decide

/- 原文
第三十条　城市生活无着落的流浪乞讨人员、身份不明人员突发急、危、重病时，急救医疗站（点）和接诊医疗机构应当给予救治，同时通知公安、民政部门及时甄别其身份。属于救助对象的，其急救费用由民政部门通过救助管理经费渠道解决。急救费用纳入当地财政预算，据实开支。
-/

/- 急救费用救助。属于列举救助对象的急救费用由民政救助经费解决 -/
def emergencyAidFunding (coveredPerson acuteCriticalOrSevere aidEligible : Bool) : Bool :=
  coveredPerson && acuteCriticalOrSevere && aidEligible

theorem emergencyAidFundingTest : emergencyAidFunding true true true = true := by decide
example : emergencyAidFunding true true true = true := by decide
example : emergencyAidFunding true true false = false := by decide

/- 原文
第三十一条　人民警察、消防队员、机动车驾驶员、民政救助人员、人民教师、旅游业从业人员应当接受急救医学知识、现场医疗急救技术的培训。
-/

/- 列举人员培训义务。列举职业人员须接受急救知识与现场急救技术培训 -/
def emergencyTrainingCompliance (coveredOccupation knowledgeTraining practicalTraining : Bool) : Bool :=
  !coveredOccupation || (knowledgeTraining && practicalTraining)

theorem emergencyTrainingComplianceTest : emergencyTrainingCompliance true true true = true := by decide
example : emergencyTrainingCompliance true true true = true := by decide
example : emergencyTrainingCompliance true true false = false := by decide

/- 原文
第三十六条　卫生健康主管部门及其工作人员、急救医疗中心及其工作人员违反本条例，利用职务上的便利谋取非法利益、玩忽职守、滥用职权、徇私舞弊的，依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 处分与刑事责任。列举主体的职务违法行为依法给予处分，构成犯罪时另追究刑事责任 -/
def emergencyOfficialCriminalLiability (coveredActor misconduct crime : Bool) : Bool :=
  coveredActor && misconduct && crime

theorem emergencyOfficialCriminalLiabilityTest : emergencyOfficialCriminalLiability true true true = true := by decide
example : emergencyOfficialCriminalLiability true true true = true := by decide
example : emergencyOfficialCriminalLiability true true false = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市社会急救医疗管理条例»


/- 《南宁市社会急救医疗管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-04-03
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市社会急救医疗管理条例».Extra4

/- 原文
第四条　社会急救医疗遵循统一指挥调度，就急、就近实施救护的原则。
-/

/- 全文。社会急救实行统一调度、就急就近原则。 -/
def emergencyDispatchPrinciples4 (socialEmergencyCare unifiedCommand urgencyPriority proximityPriority : Bool) : Bool := socialEmergencyCare && unifiedCommand && urgencyPriority && proximityPriority
theorem emergencyDispatchPrinciples4Positive : emergencyDispatchPrinciples4 true true true true = true := rfl
example : emergencyDispatchPrinciples4 true true true true = true := rfl
example : emergencyDispatchPrinciples4 true true false true = false := rfl

/- 原文
第十七条　“120”调度中心的调度人员应当具备相应的执业资格，在受理急救医疗呼救时应当对伤病员或者现场其他人员给予必要的自救或者互救指导。
-/

/- 资格与职责。120调度员须具相应执业资格，受理呼救时负必要指导义务。 -/
def dispatchAdministrativeDuty17 (center120Dispatcher professionallyQualified acceptsEmergencyCall givesNecessaryGuidance : Bool) : Bool := center120Dispatcher && professionallyQualified && acceptsEmergencyCall && givesNecessaryGuidance
theorem dispatchAdministrativeDuty17Positive : dispatchAdministrativeDuty17 true true true true = true := rfl
example : dispatchAdministrativeDuty17 true true true true = true := rfl
example : dispatchAdministrativeDuty17 true false true true = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市社会急救医疗管理条例».Extra4
