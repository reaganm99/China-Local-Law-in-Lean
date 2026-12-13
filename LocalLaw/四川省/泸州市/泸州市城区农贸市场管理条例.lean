import Std

/- 《泸州市城区农贸市场管理条例》
泸州市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市城区农贸市场管理条例»

/- 原文
第六条　市场监督管理部门主管农贸市场的监督管理工作，牵头农贸市场管理综合协调，负责对农贸市场食品安全、交易秩序等进行监督管理。
商务部门负责编制农贸市场专项规划和建设规范，指导农贸市场规范化建设和改造提升工作。
公安机关负责农贸市场及其周边治安管理、道路交通安全监督管理工作。
农业农村部门负责农贸市场动物防疫条件的监督检查，农贸市场动物防疫工作的监督指导。
卫生健康部门负责农贸市场传染病预防控制、病媒生物防治、从业人员健康管理及健康教育的指导监督工作。
城市管理行政执法部门负责农贸市场及其周边市容和环境卫生监督管理工作。
住房城乡建设部门负责农贸市场房屋工程质量和安全的监督管理工作。
消防救援部门负责检查市场开办者、经营者落实消防安全责任情况，督促隐患整改，查处违法行为。
发展和改革、财政、自然资源和规划、生态环境、应急管理等有关部门按照各自职责，做好农贸市场建设和管理相关工作。
-/

/- 商务部门职责。商务部门编制专项规划和建设规范。 -/
def commerceDraftingCovered (specialPlan constructionStandards : Bool) : Bool :=
  specialPlan && constructionStandards

theorem commerce_without_standards_incomplete (p : Bool) : commerceDraftingCovered p false = false := by
  simp [commerceDraftingCovered, *]

example : commerceDraftingCovered true true = true := by decide
example : commerceDraftingCovered true false = false := by decide

/- 原文
第十四条　市场开办者应当依法建立健全农贸市场食品安全、经营秩序、消防安全、环境卫生、传染病防控、突发事件应急处置等管理制度，配备相应的工作人员，规范市场经营管理活动。
-/

/- 市场开办者日常经营管理。开办者建立经营秩序制度并配备相应工作人员。 -/
def marketOrderArrangements (orderRules correspondingStaff : Bool) : Bool :=
  orderRules && correspondingStaff

theorem market_order_requires_staff : marketOrderArrangements true false = false := by
  simp [marketOrderArrangements, *]

example : marketOrderArrangements true true = true := by decide
example : marketOrderArrangements true false = false := by decide

/- 原文
第十七条　市场开办者应当履行下列管理服务责任：
（一）在市场显著位置公示市场基本信息、管理制度以及公示食用农产品检验检测结果、监督检查结果、风险分级结果、不合格食用农产品处理情况等信息，设置诚信经营等公益广告和必要的应急逃生疏散标识；
（二）按照产品种类合理设置交易区，设置分区标识，实行生熟、干湿分区销售；
（三）在市场显著位置设置符合国家规定的复检计量器具，督促经营者明码标价、使用符合国家规定的计量器具；
（四）设置病媒生物防范、杀灭设施，确保市场病媒生物密度控制在国家规定的范围内；
（五）保持市场环境卫生整洁，按照规定设置垃圾分类投放收集容器以及其他环境卫生设施，清理农贸市场内生活垃圾、建筑垃圾、积水等，对公共厕所进行保洁；
（六）查验食用农产品的合格证明、购货凭证等，对无合格证明或者购货凭证的食用农产品进行抽样检验或者快速检测合格后方可入场销售，个人销售其自产自销的少量食用农产品除外；
（七）对农贸市场道路、消防、安全、给排水、供电、市容环境卫生等基础配套设施进行维护维修，保证正常使用；
（八）劝阻制止占用公共区域经营、违规停放车辆等行为，保持通道畅通；
（九）安装符合技术标准的视频监控等安防设备并确保正常运行。配置符合消防技术标准和规范的消防设施、器材，设置消防安全标志标识；
（十）制定安全生产应急预案，定期开展生产安全、消防安全、公共卫生安全等事故隐患排查治理，组织安全应急演练；
（十一）法律、法规规定的其他责任。
-/

/- 第二项交易区管理。按产品种类合理设置交易区、设置分区标识并实行生熟和干湿分区销售。 -/
def marketZoningComplete (byProduct signs rawCooked wetDry : Bool) : Bool :=
  byProduct && signs && rawCooked && wetDry

theorem market_zoning_requires_signs (r w : Bool) : marketZoningComplete true false r w = false := by
  simp [marketZoningComplete, *]

example : marketZoningComplete true true true true = true := by decide
example : marketZoningComplete true false true true = false := by decide

end LocalLaw.«四川省».«泸州市».«泸州市城区农贸市场管理条例»
