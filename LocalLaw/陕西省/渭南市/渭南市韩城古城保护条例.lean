import Std

/- 《渭南市韩城古城保护条例》
渭南市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
-/

namespace LocalLaw.«陕西省».«渭南市».«渭南市韩城古城保护条例»

/- 原文
第六条　古城保护相关部门职责：
（一）韩城市住房和城乡建设主管部门负责组织编制、报批和实施古城基础设施建设、改造规划，组织编制古城保护相关规划，组织认定和保护历史建筑等工作；
（二）韩城市自然资源和规划主管部门负责古城建设项目的规划审批及土地利用监管等工作，确保保护规划与国土空间规划、韩城历史文化名城保护规划相衔接，将古城保护相关规划纳入国土空间规划监管系统；
（三）韩城市文物主管部门负责组织编制和实施古城保护范围内文物保护规划，提出文物保护单位保护范围和建设控制地带划定方案并按照程序报批，依法做好保护范围和建设控制地带内工程建设的报批等工作；
（四）韩城市城市管理执法部门负责查处古城保护范围内未取得建设工程规划许可证或者未按照建设工程规划许可进行建设等违法行为；
（五）韩城市发改、公安、民政、财政、应急管理、行政审批、交通运输、文旅、档案、市场监督管理等主管部门和金城街道办按照职责做好古城保护相关工作。
-/

/- 韩城古城建设违法行为查处。古城保护范围内无规划许可或不按规划许可建设，属于韩城市城市管理执法部门查处职责。 -/
def cityEnforcement (protectedArea construction holdsPermit followsPermit : Bool) : Bool :=
  protectedArea && construction && !(holdsPermit && followsPermit)

theorem departingFromPermitTriggersEnforcement :
    cityEnforcement true true true false = true := by decide

example : cityEnforcement true true false false = true := by decide
example : cityEnforcement true true true true = false := by decide

/- 原文
第三十条　禁止对韩城古城范围内的历史建筑进行下列破坏行为：
（一）在历史建筑上刻划、涂污；
（二）在历史建筑内堆放易燃、易爆和腐蚀性的物品；
（三）拆卸、转让、损毁历史建筑的构件；
（四）擅自对历史建筑进行外部修缮，改变历史建筑原有的高度、体量、外观形象及色彩，对历史建筑添加设施以及改变历史建筑的结构或者使用性质；
（五）擅自迁移、拆除、重建历史建筑；
（六）其他损害历史建筑的行为。
-/

/- 韩城古城范围内历史建筑保护。禁止在历史建筑上刻划、涂污，以及擅自迁移、拆除、重建等。 -/
def prohibitedBuildingDamage
    (inOldCity historicBuilding scoring staining unauthorizedRelocationDemolitionOrRebuild : Bool) :
    Bool :=
  inOldCity && historicBuilding && (scoring || staining || unauthorizedRelocationDemolitionOrRebuild)

theorem scoringHistoricBuildingProhibited :
    prohibitedBuildingDamage true true true false false = true := by decide

example : prohibitedBuildingDamage true true false false true = true := by decide
example : prohibitedBuildingDamage true false true false false = false := by decide

/- 原文
第三十二条　历史文化街区核心保护范围内倡导以步行为主的慢行交通，韩城市公安机关交通管理部门根据道路和交通流量的具体情况，可以依法对机动车、非机动车采取疏导、限制通行、禁止通行等措施。
-/

/- 历史文化街区核心保护范围交通管理。韩城市公安机关交通管理部门可根据道路和交通流量情况依法对机动车、非机动车采取通行管理措施。 -/
def trafficMeasuresAuthorized
    (core trafficAuthority roadAndFlowConditions lawful motorVehicle nonMotorVehicle : Bool) : Bool :=
  core && trafficAuthority && roadAndFlowConditions && lawful && (motorVehicle || nonMotorVehicle)

theorem bothVehicleTypesCovered :
    trafficMeasuresAuthorized true true true true true false = true ∧
    trafficMeasuresAuthorized true true true true false true = true := by decide

example : trafficMeasuresAuthorized true true true true false true = true := by decide
example : trafficMeasuresAuthorized false true true true true false = false := by decide

/- 原文
第四十一条　韩城古城的整体保护以保留利用提升为主，鼓励小规模、渐进式有机更新和微改造等方式促进古城历史文化的传承利用，改善整体风貌，增加公共开放空间，补足配套基础设施和公共服务设施，完善城市功能，提升城市活力。
-/

/- 韩城古城整体保护。整体保护以保留利用提升为主，鼓励小规模渐进式有机更新和微改造等方式。 -/
def listedEncouragedMethod (overallProtection gradualSmallScaleRenewal microRenovation : Bool) :
    Bool :=
  overallProtection && (gradualSmallScaleRenewal || microRenovation)

theorem microRenovationListed (gradualSmallScaleRenewal : Bool) :
    listedEncouragedMethod true gradualSmallScaleRenewal true = true := by
  cases gradualSmallScaleRenewal <;> decide

example : listedEncouragedMethod true true false = true := by decide
example : listedEncouragedMethod true false false = false := by decide

end LocalLaw.«陕西省».«渭南市».«渭南市韩城古城保护条例»
