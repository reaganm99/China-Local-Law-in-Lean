import Std

/- 《廊坊市院前医疗急救服务条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2020-10-12，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市院前医疗急救服务条例»

/- 原文
第三十九条　急救救护车执行急救任务时，其他车辆和行人应当让行，不得阻碍急救救护车通行。其他车辆和行人有条件让行而拒不让行的，急救中心可以将阻碍急救救护车通行的情形通过视频记录固定证据，由公安机关依法处理；因让行而导致违反交通规则的，不予行政处罚。
其他车辆和行人因主动参与救护患者而导致违反交通规则的，经公安机关交通管理部门核实，不予行政处罚。
-/

/- 其他车辆和行人因相关事由违反交通规则时的行政处罚。因让行而违反交通规则，或者因主动参与救护而违反交通规则且经交管部门核实，均免予行政处罚 -/
def trafficPenaltyExempt (violated becauseYielding becauseVolunteering verified : Bool) : Bool :=
  violated && (becauseYielding || (becauseVolunteering && verified))

theorem unverifiedParticipationRequiresYielding (becauseYielding : Bool) :
    trafficPenaltyExempt true becauseYielding true false = becauseYielding := by
  cases becauseYielding <;> rfl

example : trafficPenaltyExempt true false true true = true := by decide
example : trafficPenaltyExempt true false true false = false := by decide
example : trafficPenaltyExempt true true false false = true := by decide

/- 原文
第四十五条　依法成立的志愿者组织可以招募、组织志愿者开展院前医疗急救公益性宣传、普及院前医疗急救知识等院前医疗急救志愿服务活动。
单位和个人可以通过志愿者组织参与院前医疗急救志愿服务活动，志愿者组织应当为志愿者提供院前医疗急救志愿服务所需的安全、卫生、医疗等条件和保障，开展相关的知识和技能培训。
-/

/- 单位和个人参与志愿服务以及组织的义务。单位和个人通过志愿者组织参与时，组织应提供安全、卫生及医疗条件和保障，并开展相关知识和技能培训 -/
def volunteerSupportCompliant (throughOrganization safety hygiene medical knowledgeTraining skillsTraining : Bool) : Bool :=
  !throughOrganization || (safety && hygiene && medical && knowledgeTraining && skillsTraining)

theorem trainingDoesNotReplaceSafetyAssurance (hygiene medical : Bool) :
    volunteerSupportCompliant true false hygiene medical true true = false := by
  rfl

example : volunteerSupportCompliant true true true true true true = true := by decide
example : volunteerSupportCompliant true true true false true true = false := by decide

end LocalLaw.«河北省».«廊坊市».«廊坊市院前医疗急救服务条例»


/- 《廊坊市院前医疗急救服务条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2020-10-12，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市院前医疗急救服务条例».Extra6

/- 原文
第六条　卫生健康行政主管部门是院前医疗急救服务工作的主管部门，负责组织、协调、监督、管理本行政区域内院前医疗急救服务活动。
发展和改革、财政、自然资源和规划、人力资源和社会保障、医保、民政、公安、应急管理、文化广电和旅游、住房和城乡建设、交通运输、教育、红十字会、供电、通信管理等部门和单位按照各自职责，共同做好院前医疗急救服务相关工作。
-/

/- 主管部门及协作单位。卫生健康行政主管部门负责本区域急救服务的组织、协调、监督、管理。其他列举部门和单位按各自职责协作。 -/
inductive EmergencyRole where
  | healthAuthority | partner
inductive AdministrativeDuty where
  | organize | coordinate | supervise | manage | cooperate
def article6Duty : EmergencyRole → AdministrativeDuty → Bool → Bool
  | .healthAuthority, .cooperate, _ => false
  | .healthAuthority, _, _ => true
  | .partner, .cooperate, withinRemit => withinRemit
  | .partner, _, _ => false
theorem leadAuthoritySupervises : article6Duty .healthAuthority .supervise false = true := rfl
example : article6Duty .partner .cooperate true = true := rfl
example : article6Duty .partner .cooperate false = false := rfl

/- 原文
第九条　本市以建设小于十五分钟急救服务圈为目标，建立市、县、乡三级急救网络体系。以市、县（市）两级急救中心、乡（镇）急救站（点）为主体，构建信息畅通、反应快捷、服务良好、功能完善、运转协调并与各级医疗机构紧密结合，覆盖城乡的现代化院前医疗急救服务体系。
-/

/- 三级急救网络及目标。市、县、乡三级的主体分别为市急救中心、县（市）急救中心、乡（镇）急救站（点）。服务圈目标为严格小于十五分钟。 -/
inductive NetworkTier where
  | city | county | township
inductive NetworkFacility where
  | cityCenter | countyCenter | townshipStation
def article9MainFacility : NetworkTier → NetworkFacility
  | .city => .cityCenter
  | .county => .countyCenter
  | .township => .townshipStation
def article9TimeGoal (minutes : Nat) : Bool := decide (minutes < 15)
theorem fifteenMinutesOutsideGoal : article9TimeGoal 15 = false := rfl
example : article9TimeGoal 14 = true := rfl
example : article9TimeGoal 16 = false := rfl

/- 原文
第十一条　院前医疗急救服务的呼叫号码为"120"，急救中心设置"120"院前医疗急救指挥调度机构和指挥信息系统。
其他任何单位和个人不得设置"120"呼叫号码或者其他任何形式的院前医疗急救呼叫电话及其院前医疗急救指挥调度机构和指挥信息系统；不得冒用急救中心、急救网络医院以及"120"名称和标识从事医疗急救相关活动。
任何单位和个人不得对"120"呼叫电话进行骚扰、谎报呼救信息、恶意呼叫占用急救呼叫线路等。
-/

/- 呼叫服务管理和标识保护。法定呼叫号码为120，由急救中心设置调度机构和信息系统。模型覆盖擅设急救呼叫电话及相关机构或系统、冒用名称标识及扰乱急救呼叫的禁止规定。 -/
inductive CallServiceConduct where
  | createLine | createDispatchEntity | createInformationSystem
  | impersonate | harass | reportFalseEmergency | maliciouslyOccupyLine | ordinaryCall
def article11Number : Nat := 120
def article11Prohibited (isCenter : Bool) : CallServiceConduct → Bool
  | .createLine | .createDispatchEntity | .createInformationSystem => !isCenter
  | .impersonate | .harass | .reportFalseEmergency | .maliciouslyOccupyLine => true
  | .ordinaryCall => false
theorem outsideProviderMayNotCreateLine : article11Prohibited false .createLine = true := rfl
example : article11Prohibited true .createInformationSystem = false := rfl
example : article11Prohibited false .ordinaryCall = false := rfl
example : article11Prohibited true .reportFalseEmergency = true := rfl

/- 原文
第十八条　以建设智慧医疗急救体系为目标，鼓励院前医疗急救服务采用先进的科学技术和医学抢救技术，使指挥调度、通信、车辆设备及其管理达到智能化。
-/

/- 急救服务智能化目标。鼓励院前急救服务利用先进科学技术，促进指挥调度、通信、车辆设备及其管理智能化。 -/
inductive ModernizationArea where
  | dispatch | communications | vehiclesAndEquipment | equipmentManagement | unrelated
def article18Encouraged (advancedTechnology : Bool) : ModernizationArea → Bool
  | .dispatch | .communications | .vehiclesAndEquipment | .equipmentManagement => advancedTechnology
  | .unrelated => false
theorem advancedCommunicationEncouraged : article18Encouraged true .communications = true := rfl
example : article18Encouraged true .equipmentManagement = true := rfl
example : article18Encouraged true .unrelated = false := rfl

end LocalLaw.«河北省».«廊坊市».«廊坊市院前医疗急救服务条例».Extra6
