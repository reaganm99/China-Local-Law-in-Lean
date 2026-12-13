import Std

/- 《梧州市农贸市场管理条例》
梧州市人民代表大会常务委员会 · 索引公布日 2021-04-09，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«梧州市农贸市场管理条例»

/- 原文
第六条　市场监督管理部门是农贸市场的主管部门，负责农贸市场的综合监督管理。
农业农村主管部门负责农贸市场动物防疫条件的监督执法。
卫生健康部门负责农贸市场病媒生物预防控制的监督检查。
城市管理部门负责农贸市场周边市容和环境卫生的监督管理。
公安、自然资源、住房城乡建设、商务、应急管理、林业等部门按照各自职责，做好农贸市场监督管理工作。
-/

/- 城市管理及综合监管职责。市场监管主管农贸市场综合监管，城管主管市场周边市容和环境卫生。 -/
inductive MarketSupervisionTask where
  | comprehensive | surroundingAppearance | surroundingSanitation
inductive MarketSupervisionAgency where
  | marketRegulation | cityManagement
  deriving DecidableEq
def marketSupervisionAgency : MarketSupervisionTask → MarketSupervisionAgency
  | .comprehensive => .marketRegulation
  | .surroundingAppearance | .surroundingSanitation => .cityManagement
theorem marketAdministrativeResponsibility :
    marketSupervisionAgency .comprehensive = .marketRegulation ∧
    marketSupervisionAgency .surroundingAppearance = .cityManagement := by decide
example : marketSupervisionAgency .surroundingSanitation = .cityManagement := by decide
example : marketSupervisionAgency .comprehensive ≠ .cityManagement := by decide

/- 原文
第八条　市、县（市）人民政府在编制国土空间规划时应当科学布局，为农贸市场建设预留空间。
市、县（市）市场监督管理部门应当会同公安、自然资源、生态环境、住房城乡建设、农业农村、商务、应急管理、城市管理等部门，组织编制农贸市场专项规划，经本级人民政府批准后纳入国土空间规划。
-/

/- 农贸市场专项规划。市场监督管理部门会同有关部门编制专项规划，经本级政府批准后纳入国土空间规划。 -/
def marketPlanCanBeIncorporated
    (marketRegulatorOrganized jointlyPrepared approvedAtSameLevel : Bool) : Bool :=
  marketRegulatorOrganized && jointlyPrepared && approvedAtSameLevel
theorem marketPlanRequiresSameLevelApproval : marketPlanCanBeIncorporated true true false = false := by decide
example : marketPlanCanBeIncorporated true true true = true := by decide
example : marketPlanCanBeIncorporated true false true = false := by decide

/- 原文
第二十条　农贸市场开办者应当履行下列管理责任：
（一）建立健全并组织落实市场经营服务、治安、消防、环境卫生、食品安全、诚信经营、消费纠纷投诉受理等管理制度；
（二）与场内经营者订立合同，明确市场管理、物业服务、环境卫生、食品安全、诚信经营、纠纷处理等事项；
（三）建立经营者档案，查验经营者的营业执照、许可证件和其他有关证明文件，对自产区农民进行身份信息登记；
（四）按照农贸市场建设标准设置商品分类经营区域和市场摊位；
（五）在市场显著位置设置公示栏，公布农贸市场开办者和场内经营者基本信息、服务项目、收费标准、市场管理制度、食品安全、投诉举报电话等信息；
（六）按照标准配置通风、采光、安全、给排水、供电、卫生、停车等基本设施、器材，设置相关标识，并做好维护维修工作，保持其完好有效；
（七）按照标准配置消防设施和器材，设置消防安全标识，保持其完好有效，保障疏散通道、安全出口、消防车通道畅通；
（八）在农贸市场出入口以及经营区域安装符合技术标准的视频安防设施，并确保正常运行，有关视频监控数据至少保存三十日；
（九）落实农产品质量检验检测机制，依法配备检验设备和人员，有条件的可以通过购买服务，引导第三方检验检测机构入驻；
（十）设立消费维权联络站，配备合格的公平秤，为解决消费者权益争议提供便利，协助、配合消费者权益保护机构调查调解消费者投诉；
（十一）保持市场内通道畅通、清洁卫生、物品摆放整齐，无乱挂乱吊、无乱堆乱放、无积水外溢、无垃圾散落、无超摊（店）范围经营、无车辆乱停，保证市场环境整洁、卫生、安全、有序；
（十二）协助有关部门依法监督管理市场，督促经营者履行法定义务，制止经营者制售假冒伪劣商品和其他违法违规行为，并报告有关部门；
（十三）法律、法规规定的其他责任。
-/

/- 消费维权联络站及公平秤。市场开办者须设维权联络站、配合格公平秤、为争议处理提供便利并配合投诉调查调解。 -/
def marketConsumerAssistance
    (liaisonStation qualifiedScale facilitatedDisputes assistedComplaintHandling : Bool) : Bool :=
  liaisonStation && qualifiedScale && facilitatedDisputes && assistedComplaintHandling
theorem marketConsumerAssistanceDuties : marketConsumerAssistance true true true false = false := by decide
example : marketConsumerAssistance true true true true = true := by decide
example : marketConsumerAssistance true false true true = false := by decide

/- 原文
第二十四条　农贸市场开办者应当按照动物防疫条件的相关要求，对活禽经营实行存放区、宰杀区、售卖区分隔设置。具体设置规范由市人民政府另行制定并予公布。
场内经营者应当在农贸市场开办者指定的存放区、宰杀区、售卖区存放、宰杀、加工、销售活禽。
-/

/- 具体设置规范发布。活禽经营分区的具体设置规范由市人民政府另行制定并公布。 -/
def marketSeparationRulesIssued (adoptedByCity separatelyAdopted publiclyIssued : Bool) : Bool :=
  adoptedByCity && separatelyAdopted && publiclyIssued
theorem marketRulesRequirePublication : marketSeparationRulesIssued true true false = false := by decide
example : marketSeparationRulesIssued true true true = true := by decide
example : marketSeparationRulesIssued false true true = false := by decide

/- 原文
第二十五条　农贸市场开办者应当配备专业保洁消杀人员，定时打扫清洁消毒市场，定期开展市场内病媒生物预防控制工作，将病媒生物密度控制在国家规定的标准范围内。
-/

/- 保洁人员和常规清扫。市场开办者须配备专业保洁人员并定时打扫。 -/
def marketRoutineCleaning (professionalStaff scheduledSweeping : Bool) : Bool :=
  professionalStaff && scheduledSweeping
theorem marketCleaningRequiresBothMeasures : marketRoutineCleaning true false = false := by decide
example : marketRoutineCleaning true true = true := by decide
example : marketRoutineCleaning false true = false := by decide

/- 原文
第三十四条　对本市行政区域内除城市建成区、县（市）人民政府所在地镇建成区以外的农贸市场管理，各县（市、区）可以参照本条例执行。
-/

/- 县级参照执行。市内城市建成区和县级政府驻地镇建成区之外，县级可参照执行。 -/
def marketRulesByReference (withinCity urbanBuiltUp countySeatBuiltUp : Bool) : Bool :=
  withinCity && !urbanBuiltUp && !countySeatBuiltUp
theorem marketAnalogyOutsideBuiltUpAreas : marketRulesByReference true false false = true := by decide
example : marketRulesByReference true false true = false := by decide
example : marketRulesByReference false false false = false := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«梧州市农贸市场管理条例»
