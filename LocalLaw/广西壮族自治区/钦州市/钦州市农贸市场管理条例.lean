import Std

/- 《钦州市农贸市场管理条例》
钦州市人民代表大会常务委员会 · 索引公布日 2022-08-13，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市农贸市场管理条例»

/- 原文
第五条　市场监督管理部门是农贸市场的主管部门，负责农贸市场的综合监督管理。
商务部门负责编制农贸市场网点专项规划，指导农贸市场升级改造工作。
农业农村部门负责对经营动物、动物产品的农贸市场的防疫条件等情况进行监督检查。制定并组织实施农产品质量安全监测计划，对市场上销售的农产品进行监督抽查。
公安、自然资源、住房城乡建设、卫生健康、城市管理、消防救援等其他有关部门按照各自职责做好农贸市场监督管理工作。
-/

/- 市场综合监督管理与专项规划的职责分工。市场监督管理部门负责综合监督管理，商务部门负责编制网点专项规划。 -/
inductive MarketDuty where
  | generalSupervision | networkPlanning

inductive MarketDepartment where
  | marketRegulation | commerce
  deriving DecidableEq

def dutyDepartment : MarketDuty → MarketDepartment
  | .generalSupervision => .marketRegulation
  | .networkPlanning => .commerce

theorem marketDutyAllocation :
    dutyDepartment .generalSupervision = .marketRegulation ∧
    dutyDepartment .networkPlanning = .commerce := by decide

example : dutyDepartment .networkPlanning = .commerce := by decide
example : dutyDepartment .generalSupervision ≠ .commerce := by decide

/- 原文
第十五条　开办者应当按照下列规定，履行经营管理义务：
（一）建立健全农贸市场经营服务、治安、消防、防疫、环境卫生、食品安全、诚信经营、消费者纠纷投诉受理等管理制度，接受有关行政管理部门的监督；
（二）查验并留存经营者的证照信息以及食品合格证明、产地证明或者购货凭证等，建立经营者档案，对入场销售自产食用农产品的经营者进行登记；
（三）在显著位置设置公示栏，公布开办者基本信息、服务项目、收费标准、市场管理制度、投诉举报电话等信息；
（四）规范设置商品分类经营区域和市场摊位，实行生熟分开、干湿分离；
（五）督促经营者在划定的区域内经营，发现有占道经营、扩摊经营、流动经营的，应当进行劝阻、制止，并报告所在地县（区）人民政府市场监督管理部门；
（六）督促经营者使用与其经营事项相适应的合格计量器具，在农贸市场内设置符合数量和称重范围要求的复检计量器具，并负责保管、维护和监督检查；
（七）在农贸市场出入口以及经营区域安装视频安防设施，有关视频监控数据保存期限不少于三十日；
（八）规范农贸市场车辆停放秩序，对违反规定停放车辆等行为予以劝阻、制止；
（九）发现制售假冒伪劣商品等违法违规行为，应当制止并报告所在地县（区）人民政府市场监督管理部门；
（十）法律、法规规定的其他义务。
-/

/- 第五项对违规经营行为的报告义务。开办者发现占道、扩摊或流动经营的，应当向所在地县（区）市场监督管理部门报告。 -/
def tradingReportRequired (roadOccupation stallExpansion mobileTrading : Bool) : Bool :=
  roadOccupation || stallExpansion || mobileTrading

theorem mobileTradingRequiresReport :
    tradingReportRequired false false true = true := by decide

example : tradingReportRequired false true false = true := by decide
example : tradingReportRequired false false false = false := by decide

/- 原文
第十八条　开办者应当按照下列规定，履行防疫管理义务：
（一）活禽经营场所应当具备相关动物防疫条件，实行存放区、宰杀区、售卖区分区域物理隔离管理；
（二）开展防疫消毒和病媒生物防控工作，指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施；
（三）发生重大新发突发传染病、动植物疫情时，应当依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
（四）法律、法规规定的其他义务。
-/

/- 第三项的部门配合义务。以第三项所列情形是否发生，识别开办者对部门工作的配合义务是否触发。 -/
def cooperationRequirementMet (listedEvent cooperated : Bool) : Bool :=
  !listedEvent || cooperated

theorem listedEventRequiresCooperation :
    cooperationRequirementMet true false = false := by decide

example : cooperationRequirementMet true true = true := by decide
example : cooperationRequirementMet true false = false := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市农贸市场管理条例»
