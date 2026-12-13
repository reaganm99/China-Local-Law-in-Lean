import Std

/- 《抚顺市城市公共汽车客运管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2024-04-08，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市城市公共汽车客运管理条例»

/- 原文
第八条　新城区、居民区、商务区、旅游景区（点）、大型公共活动场所、火车站、长途汽车客运站、轨道交通主要换乘站等建设项目，应当按照标准建设配套城市公共汽车客运服务设施，组织开展由公安、交通运输等部门参加的交通影响评价工作。
配套建设的城市公共汽车客运服务设施应当与建设项目主体工程同步设计、同步建设、同步验收、同步交付使用。
新建、改建或者扩建城市道路，应当根据城市公共交通规划设置城市公共汽车客运服务设施，具备条件的，应当设置城市公共汽车港湾式停靠站。
-/

/- 第二款，配套公交客运设施与主体工程同步。配套设施须与建设项目主体工程分别同步设计、建设、验收及交付使用 -/
def busFacilitySynchronous (design construction acceptance delivery : Bool) : Bool :=
  design && construction && acceptance && delivery

theorem busFacilityAcceptanceMustBeSynchronous (design construction delivery : Bool) :
    busFacilitySynchronous design construction false delivery = false := by
  simp [busFacilitySynchronous]

example : busFacilitySynchronous true true true true = true := by decide
example : busFacilitySynchronous true true false true = false := by decide

/- 原文
第二十七条　禁止从事下列危害城市公共汽车运营安全、扰乱乘车秩序的行为：
（一）非法拦截或者强行上下城市公共汽车车辆；
（二）在城市公共汽车场站及其出入口通道擅自停放非城市公共汽车车辆、堆放杂物或者摆摊设点等；
（三）妨碍驾驶员的正常驾驶；
（四）违反规定进入公交专用车道；
（五）擅自操作有警示标志的城市公共汽车按钮、开关装置，非紧急状态下动用紧急或者安全装置；
（六）妨碍乘客正常上下车；
（七）其他危害城市公共汽车运营安全、扰乱乘车秩序的行为。
运营企业从业人员接到报告或者发现上述行为应当及时制止；制止无效的，及时报告公安部门处理。
-/

/- 第二款，运营企业从业人员报告公安部门的条件。从业人员接到前款所列行为的报告或自行发现时，应及时制止，制止无效后应及时报告公安部门 -/
def busPoliceReportRequired (receivedReport observed interventionFailed : Bool) : Bool :=
  (receivedReport || observed) && interventionFailed

theorem busPoliceReportRequiresUnsuccessfulIntervention (received observed failed : Bool) :
    busPoliceReportRequired received observed failed = true ↔
      (received = true ∨ observed = true) ∧ failed = true := by
  simp [busPoliceReportRequired, Bool.and_eq_true, Bool.or_eq_true]

example : busPoliceReportRequired false true true = true := by decide
example : busPoliceReportRequired true false false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市城市公共汽车客运管理条例»
