import Std

/- 《银川市市政设施管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2021-09-26，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市市政设施管理条例»

/- 原文
第八条　新建、改建、扩建城市道路、桥涵等市政设施时，沿线的各类管线、道路照明、标志标牌、道路交通安全、消防、安防、人防、园林绿化、环境卫生等设施应当科学统一规划、同步设计、同步建设、同步验收。
街道箱杆设施原则上采用多杆合一、多箱合一、同类管线同槽同井或者共廊的方式建设。
-/

/- 新建、改建、扩建设施中沿线照明及绿化的协同建设要求。在已确认属于该条工程和沿线设施的情形下，统一科学规划并同步设计、建设及验收。 -/
def coordinatedAncillaryWorks (unifiedPlanning design construction acceptance : Bool) : Bool :=
  unifiedPlanning && design && construction && acceptance

theorem coordinationRequiresConcurrentAcceptance (planning design construction : Bool) :
    coordinatedAncillaryWorks planning design construction false = false := by
  cases planning <;> cases design <;> cases construction <;> rfl

example : coordinatedAncillaryWorks true true true true = true := rfl
example : coordinatedAncillaryWorks true false true true = false := rfl

/- 原文
第十五条　超重、超高、超长车辆和装载易燃易爆等危险物品的车辆确需通过城市道路或桥涵的，应当事先征得市、县（市）市政设施主管部门同意，采取必要的保护措施，并按照公安交通管理部门指定的时间、路线，在管理人员监管下通过。
-/

/- 超重、超高、超长车辆确需通行时的事先同意要求。车辆确需通过城市道路或者桥涵时，须事先征得市或县（市）市政设施主管部门同意。 -/
def priorConsentRequiredForPassage (oversize needsPassage urbanRoadOrBridgeCulvert : Bool) : Bool :=
  oversize && needsPassage && urbanRoadOrBridgeCulvert

theorem necessaryOversizePassageRequiresPriorConsent :
    priorConsentRequiredForPassage true true true = true := rfl

example : priorConsentRequiredForPassage true true true = true := rfl
example : priorConsentRequiredForPassage true false true = false := rfl

/- 原文
第二十五条　不得在城市防洪排涝设施与城市排水系统合用的排水沟、泄洪沟、堤岸范围内从事下列活动：
1.  在防洪堤、排水沟、泄洪沟、泵站进出水口两侧三十米范围内修建建（构）筑物；
2.  乱挖、乱倒垃圾，堆放物料，擅自植树、架设桥涵、立杆、架线、埋设管线或进行其他生产作业；
（三）未经批准，破堤、堵塞泄洪沟截流蓄水；
（四）其他危及城市防洪排涝设施安全的活动。
-/

/- 合用排水设施范围内的乱倒垃圾和堆放物料。在已核定为该条范围的地点，乱倒垃圾及堆放物料各自属于禁止活动。 -/
def dumpingOrStorageProhibited (inCombinedDrainageArea littering storingMaterials : Bool) : Bool :=
  inCombinedDrainageArea && (littering || storingMaterials)

theorem materialStorageInCombinedDrainageAreaProhibited (littering : Bool) :
    dumpingOrStorageProhibited true littering true = true := by
  cases littering <;> rfl

example : dumpingOrStorageProhibited true true false = true := rfl
example : dumpingOrStorageProhibited false true true = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市市政设施管理条例»
