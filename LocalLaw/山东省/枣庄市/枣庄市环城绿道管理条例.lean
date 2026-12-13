import Std

/- 《枣庄市环城绿道管理条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2021-08-02，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市环城绿道管理条例»

/- 原文
第十二条　 环城绿道及其配套设施建设主要包括以下内容：
1.  绿化保护带和绿化隔离带等绿色生态基底构成的绿廊系统；
2.  机动车道、自行车道和步行道构成的道路系统；
3.  停车设施、绿道与其他交通系统的接驳设施等构成的交通衔接系统；
4.  交通信号和绿道指示标识、解说标识、警示标识等构成的标识系统；
5.  驿站、管理设施、商业服务设施、安全保障设施、无障碍设施、环境卫生设施等构成的服务设施系统；
6.  雕塑石刻、文化墙、地面喷涂等构成的文化展示和科普教育系统；
7.  景观元素、观光游乐设施、健身设施等构成的游憩健身系统。
-/

/- 第二项道路系统。道路系统由机动车道、自行车道和步行道构成。 -/
def hasListedRoadComponents (motorLane bicycleLane footpath : Bool) : Bool :=
  motorLane && bicycleLane && footpath

theorem hasListedRoadComponentsInSpecifiedCase : hasListedRoadComponents true true true = true := by decide

example : hasListedRoadComponents true true true = true := by decide
example : hasListedRoadComponents true false true = false := by decide

/- 原文
第十六条　 环城绿道及其控制区内禁止下列行为：
1.  乱丢垃圾、擅自张贴涂写刻画等破坏环城绿道环境卫生以及整体景观的；
2.  占道经营、打场晒粮、堆放杂物等影响环城绿道正常使用的；
3.  违规搭建临时或者永久设施、建筑物、构筑物，违规建坟立碑的；
（四）损坏花草树木、盗伐林木、滥伐林木的；
（五）破坏环城绿道配套设施的；
（六）擅自野外用火的；
（七）法律、法规禁止的其他行为。
-/

/- 第二项影响绿道正常使用的行为。在绿道及其控制区内，占道经营、打场晒粮、堆放杂物等影响正常使用的行为属于禁止情形。 -/
def obstructiveGreenwayUseProhibited (inGreenwayOrControlArea impairsNormalUse streetTrading grainDrying storage : Bool) : Bool :=
  inGreenwayOrControlArea && impairsNormalUse && (streetTrading || grainDrying || storage)

theorem obstructiveGreenwayUseProhibitedInSpecifiedCase : obstructiveGreenwayUseProhibited true true false false true = true := by decide

example : obstructiveGreenwayUseProhibited true true false false true = true := by decide
example : obstructiveGreenwayUseProhibited true false false false true = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市环城绿道管理条例»
