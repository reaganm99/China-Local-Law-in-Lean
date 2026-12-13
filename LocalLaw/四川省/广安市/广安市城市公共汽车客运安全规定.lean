import Std

/- 《广安市城市公共汽车客运安全规定》
广安市人民代表大会常务委员会 · 索引公布日 2019-05-28，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422
-/

namespace LocalLaw.«四川省».«广安市».«广安市城市公共汽车客运安全规定»

/- 原文
第四条　城市公共汽车驾驶人应当保护乘车人的人身财产安全，遵守下列规定:
（一）遵守道路交通安全法律、法规，按照操作规范安全驾驶、文明驾驶；
（二）不得在饮酒后驾驶城市公共汽车；
（三）不得在服用国家管制的精神药品或者麻醉药品后驾驶城市公共汽车；
（四）不得在患有妨碍安全驾驶机动车的疾病或者过度疲劳时驾驶城市公共汽车；
（五）不得在驾驶过程中使用手持电话或者收听音乐、看电视；
（六）遇乘车人辱骂、拉拽、殴打或者其他妨碍安全驾驶的行为时，不得与乘车人发生冲突，当乘车人的行为直接危害安全驾驶时，应当立即安全停车并报警；
（七）发生突发事件时应当妥善处置并及时报警，保护乘车人安全，不得先于乘车人弃车逃离；
（八）按照规定的时段、线路和站点运营，不得追抢客源、滞站揽客；
（九）维护城市公共汽车车厢内的正常乘车秩序。
违反前款规定的，由公安机关或者城市公共交通主管部门依法处理；构成犯罪的，依法追究刑事责任。
-/

/- 第一款第八项。驾驶人按规定时段、线路和站点运营。 -/
def busOperatingPlanApplies (scheduledTime scheduledRoute scheduledStops : Bool) : Bool :=
  scheduledTime && scheduledRoute && scheduledStops

theorem busOperatingPlan (scheduledTime scheduledRoute scheduledStops : Bool) (h : scheduledRoute = false) :
    busOperatingPlanApplies scheduledTime scheduledRoute scheduledStops = false := by
  simp [busOperatingPlanApplies, *]

example : busOperatingPlanApplies true true true = true := by decide
example : busOperatingPlanApplies true false true = false := by decide

/- 原文
第五条　乘车人应当文明乘车，不得有下列行为:
（一）辱骂、拉拽、殴打或者以其他方式故意伤害驾驶人；
（二）抢夺方向盘、变速杆等操纵装置；
（三）携带易燃、易爆、有毒（害）等危险物品；
（四）非法携带枪支、弹药或者国家规定的管制器具；
（五）携带未经安全包装的易碎、尖锐物品；
（六）携带有严重异味的物品；
（七）殴打、追逐、辱骂其他乘车人，或者起哄闹事；
（八）不按规定强行上下车；
（九）向车外抛洒物品；
（十）其他妨碍城市公共汽车客运安全、扰乱乘车秩序的行为。
违反前款规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
-/

/- 第一款第九项。乘车人不得向车外抛洒物品。 -/
def passengerOutsideDisposalApplies (passenger throwsOutside : Bool) : Bool :=
  passenger && throwsOutside

theorem passengerOutsideDisposal (passenger throwsOutside : Bool) (h : throwsOutside = false) :
    passengerOutsideDisposalApplies passenger throwsOutside = false := by
  simp [passengerOutsideDisposalApplies, *]

example : passengerOutsideDisposalApplies true true = true := by decide
example : passengerOutsideDisposalApplies true false = false := by decide

end LocalLaw.«四川省».«广安市».«广安市城市公共汽车客运安全规定»
