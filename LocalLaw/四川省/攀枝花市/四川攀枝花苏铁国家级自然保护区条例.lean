import Std

/- 《四川攀枝花苏铁国家级自然保护区条例》
攀枝花市人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
-/

namespace LocalLaw.«四川省».«攀枝花市».«四川攀枝花苏铁国家级自然保护区条例»

/- 原文
第十二条　市人民政府自然资源主管部门以自然保护区为独立登记单元开展自然资源统一确权登记，依法界定各类自然资源资产产权主体。
-/

/- 自然资源统一确权登记。市人民政府自然资源主管部门以保护区为独立登记单元开展自然资源统一确权登记。 -/
def ReserveRegistrationCompliance (cityResourcesDepartment : Bool) (independentReserveUnit : Bool) : Bool :=
  cityResourcesDepartment && independentReserveUnit

theorem reserveRegistrationComplianceBoundary : ReserveRegistrationCompliance true false = false := by decide

example : ReserveRegistrationCompliance true false = false := by decide
example : ReserveRegistrationCompliance true true = true := by decide

/- 原文
第十四条　自然保护区分为核心保护区和一般控制区，实行分区管控。
-/

/- 保护区分区。自然保护区划分核心保护区和一般控制区，按分区管控。 -/
inductive ReserveZone where
  | core
  | general
  deriving DecidableEq

inductive ReserveControl where
  | coreProtection
  | generalControl
  deriving DecidableEq

def reserveControl : ReserveZone → ReserveControl
  | .core => .coreProtection
  | .general => .generalControl

theorem coreAndGeneralControlDiffer :
    reserveControl .core ≠ reserveControl .general := by decide

example : reserveControl .core = .coreProtection := by decide
example : reserveControl .general ≠ .coreProtection := by decide

/- 原文
第十五条　核心保护区内禁止人为活动，但符合法律法规，坚持自然生态原则，确保主要保护对象和生态环境不受损害的下列活动除外：
（一）管护巡护、保护执法、调查监测、防灾减灾、应急救援等活动；
（二）因有害生物防治、外来物种入侵等特殊情况，开展病害动植物清理等活动；
（三）经批准的科学研究观测、调查活动；
（四）自然保护区设立之前已有的民生基础设施和其他线性基础设施的运行维护；
（五）法律、法规允许的其他活动。
-/

/- 核心保护区第三项科研例外。科研观测、调查适用例外须经批准、符合法律法规、坚持自然生态原则并确保主要保护对象和生态环境不受损害。 -/
def CoreResearchException (approved : Bool) (lawful : Bool) (ecologicalPrinciples : Bool) (protectsObjects : Bool) (protectsEnvironment : Bool) : Bool :=
  approved && lawful && ecologicalPrinciples && protectsObjects && protectsEnvironment

theorem coreResearchExceptionBoundary : CoreResearchException true true true true false = false := by decide

example : CoreResearchException true true true true false = false := by decide
example : CoreResearchException true true true true true = true := by decide

/- 原文
第十六条　一般控制区内禁止开发性、生产性建设活动，但对生态功能不造成破坏的下列有限人为活动除外：
（一）核心保护区允许开展的活动；
（二）保护站点、巡护路网、防火通道和隔离带、森林消防水池等保护基础设施建设；
（三）为改善森林结构，开展的与自然保护区保护目标一致的森林抚育活动；
（四）自然教育、生态旅游、生态体验、文化展示等活动及其配套的基础设施建设；
（五）法律、法规允许的其他活动。
-/

/- 一般控制区第四项有限人为活动。本项所列活动及配套建设须以不破坏生态功能为例外条件。 -/
def GeneralEducationTourismException (listedActivityOrSupport : Bool) (damagesEcologicalFunction : Bool) : Bool :=
  listedActivityOrSupport && !damagesEcologicalFunction

theorem generalEducationTourismExceptionBoundary : GeneralEducationTourismException true true = false := by decide

example : GeneralEducationTourismException true true = false := by decide
example : GeneralEducationTourismException true false = true := by decide

/- 原文
第十七条　自然保护区内禁止从事下列活动：
（一）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动，法律、行政法规另有规定的除外；
（二）新建、扩建坟墓；
（三）未取得采集证或者未按照采集证的规定在自然保护区内采集攀枝花苏铁、云南梧桐等国家重点保护野生植物；
（四）擅自移动或者破坏自然保护区界标；
（五）擅自移动或者破坏自然保护区安全隔离设施、标识牌、监控系统、监测设备、供水供电等保护设施和保护标志；
（六）其他法律、法规禁止的行为。
-/

/- 第二项坟墓建设禁令。自然保护区内禁止新建或者扩建坟墓。 -/
def GraveConstructionProhibition (inReserve : Bool) (newGrave : Bool) (expanding : Bool) : Bool :=
  inReserve && (newGrave || expanding)

theorem graveConstructionProhibitionBoundary : GraveConstructionProhibition true false true = true := by decide

example : GraveConstructionProhibition true false true = true := by decide
example : GraveConstructionProhibition false false true = false := by decide

end LocalLaw.«四川省».«攀枝花市».«四川攀枝花苏铁国家级自然保护区条例»
