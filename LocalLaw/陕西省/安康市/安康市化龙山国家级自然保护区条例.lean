import Std

/- 《安康市化龙山国家级自然保护区条例》
安康市人民代表大会 · 索引公布日 2026-08-01，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
-/

namespace LocalLaw.«陕西省».«安康市».«安康市化龙山国家级自然保护区条例»

/- 原文
第二条　化龙山国家级自然保护区（以下简称化龙山保护区），属森林生态系统类型自然保护区。位于安康市镇坪县和平利县境内，地理坐标为东经109°16′41″～109°30′29″，北纬31°54′39″～32°08′13″，面积28103公顷。化龙山保护区按功能划分为核心保护区和一般控制区，具体范围、界线和功能分区以国家批准的文件为准。
-/

/- 功能区划和依据。核心保护区与一般控制区的范围、界线和分区以国家批准文件为准 -/
inductive ReserveZone where
  | core
  | general
  deriving DecidableEq

def officiallyMapped (approvedZone : Option ReserveZone) (zone : ReserveZone) : Bool :=
  decide (approvedZone = some zone)

theorem reserveOfficialZones :
    officiallyMapped (some .core) .core = true ∧
    officiallyMapped (some .general) .general = true := by decide

example : officiallyMapped (some .general) .general = true := by decide
example : officiallyMapped none .core = false := by decide

/- 原文
第八条　化龙山保护区管理机构依法负责具体保护和管理工作，其主要职责是：
（一）宣传和贯彻执行有关法律法规和方针、政策；
（二）制定化龙山保护区的各项管理制度，编制化龙山保护区总体规划及其专项规划，按程序报批后，组织实施；
（三）依法保护和管理森林、野生动植物等自然环境和自然资源，建立化龙山保护区自然资源档案，负责化龙山保护区森林防火、封山育林、外来物种入侵防控工作；
（四）依法查处或协助查处破坏化龙山保护区内自然环境、自然资源、保护设施的违法行为；
（五）组织或协助开展与化龙山保护区相关的自然资源调查、环境监测、科学研究、科学知识普及和宣传教育活动；
（六）组织开展化龙山保护区规范化建设及社区共管工作；
（七）在不影响保护化龙山保护区的自然环境和自然资源的前提下，依法在一般控制区组织开展参观、旅游等活动；
（八）法律法规规定的其他职责。
-/

/- 第二项的管理与规划职责。管理机构制定管理制度，编制总体和专项规划，按程序报批后组织实施 -/
def reservePlanningCheck (managementRules generalPlan specializedPlans properApproval implemented : Bool) : Bool :=
  managementRules && generalPlan && specializedPlans && properApproval && implemented

theorem reservePlanning : reservePlanningCheck true true true true true = true ∧
    reservePlanningCheck true true true false true = false := by decide

example : reservePlanningCheck true true true true true = true := by decide
example : reservePlanningCheck true true true false true = false := by decide

/- 原文
第十一条　市级公安机关可以根据需要在化龙山保护区设置公安派出机构，依法保护化龙山保护区自然资源和财产安全，维护化龙山保护区内的治安秩序，依法查处化龙山保护区内的违法犯罪行为。
-/

/- 公安派出机构的设置主体。市级公安机关按需要决定是否设置派出机构 -/
def reserveDelegationCheck (stationEstablished municipalPolice needed : Bool) : Bool :=
  !(stationEstablished) || (municipalPolice && needed)

theorem reserveDelegation : reserveDelegationCheck true false true = false := by decide

example : reserveDelegationCheck true true true = true := by decide
example : reserveDelegationCheck true false true = false := by decide

/- 原文
第十四条　除下列活动外，化龙山保护区核心保护区内禁止人为活动：
（一）为保护化龙山保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动；
（二）原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造；
（三）必须且无法避让、以生态环境无害化方式穿越地下、水下或者空中的线性基础设施建设；
（四）为维护国家安全、实施国家重大战略确需开展的活动，以及无法避让的国家重大项目建设；
（五）法律、行政法规规定或者国务院批准的其他活动。
-/

/- 第一项的文化遗产保护及第五项的法定授权。文化遗产保护属于所列人类活动例外，其余活动仅在本范围内检验法律、行政法规或国务院是否授权 -/
def coreExempt (heritage statutory regulatory stateCouncil : Bool) : Bool :=
  heritage || statutory || regulatory || stateCouncil

theorem reserveCoreExemptions :
    coreExempt true false false false = true ∧
    coreExempt false false false false = false := by decide

example : coreExempt false false true false = true := by decide
example : coreExempt false false false false = false := by decide

/- 原文
第十五条　化龙山保护区一般控制区内仅允许开展下列人为活动：
（一）核心保护区允许开展的活动；
（二）符合国土空间规划且无法避让的重要基础设施的建设、运行和维护；
（三）古生物化石调查发掘，基础地质调查，战略性矿产资源远景调查和规定范围内的战略性矿产资源勘查；
（四）珍稀濒危野生动植物的野化、繁殖，非破坏性的标本采集活动；
（五）与化龙山保护区保护目标一致的人工商品林抚育、树种更新等森林经营活动；
（六）科普宣传、生态旅游、教育文化体育等公共服务活动；
（七）法律、行政法规规定或者国务院批准的其他活动。
-/

/- 第一、二、六、七项的行政准入。核心区允许的活动、符合规划且无法避让的重要基础设施、公共服务活动和依法批准的其他活动均纳入所建模的准入范围 -/
def generalExempt (coreAllowed infrastructure conforms unavoidable publicService otherwiseAuthorized : Bool) : Bool :=
  coreAllowed || (infrastructure && conforms && unavoidable) || publicService || otherwiseAuthorized

theorem reserveGeneralExemptions :
    generalExempt false true true false false false = false := by decide

example : generalExempt false true true true false false = true := by decide
example : generalExempt false true true false false false = false := by decide

/- 原文
第二十七条　镇坪县、平利县人民政府应当加强化龙山保护区森林防火工作，将化龙山保护区管理机构列为本级森林防火指挥机构成员单位，把化龙山保护区纳入本级森林防火规划，列为重点防火区。
森林防火期内，经省人民政府批准，化龙山保护区管理机构可以在进出化龙山保护区主要路口设立临时性森林防火检查站，负责对过往行人和车辆进行防火检查。
-/

/- 第一款的政府规划职责。镇坪县和平利县政府应将管理机构列为指挥机构成员，将保护区纳入本级规划并列为重点防火区 -/
def reserveFirePlanningCheck (countyStrengthensWork agencyMember includedInPlan priorityArea : Bool) : Bool :=
  countyStrengthensWork && agencyMember && includedInPlan && priorityArea

theorem reserveFirePlanning : reserveFirePlanningCheck true true true true = true ∧
    reserveFirePlanningCheck true true false true = false := by decide

example : reserveFirePlanningCheck true true true true = true := by decide
example : reserveFirePlanningCheck true true false true = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市化龙山国家级自然保护区条例»
