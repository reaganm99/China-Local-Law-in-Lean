import Std

/- 《阳江市公园绿地管理条例》
阳江市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-03-31
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市公园绿地管理条例»

/- 原文
第十七条　公园绿地管理机构应当按照以下规定设置各类标识标志：
（一）公园绿地入口处明显位置应当设置公园绿地范围图、游园示意图、公园绿地简介、开放时间、游园须知以及公园绿地管理机构名称和服务监督电话；
（二）主要路口应当设置导向标识；
（三）展室入口处应当设置简介；
（四）对有历史意义和文化内涵的建（构）筑物和园林景观设置景物介绍牌；
（五）禁止游泳区、防火区、禁烟区、高压变电区、禁止动物入内区等应当设置明显的禁止标识；
（六）公园绿地应当在显著位置设置疏散路线、消防设施示意图和消防安全警示标识。
-/

/- 第一项入口标识。入口明显位置应同时提供范围图、游园示意图、简介、开放时间、游园须知、管理机构名称及服务监督电话。 -/
def entranceSignComplete (visible map visitorMap intro hours rules manager phone : Bool) : Bool :=
  visible && map && visitorMap && intro && hours && rules && manager && phone

theorem openingHoursRequired (visible map visitorMap intro rules manager phone : Bool) :
    entranceSignComplete visible map visitorMap intro false rules manager phone = false := by
  simp [entranceSignComplete]

example : entranceSignComplete true true true true true true true true = true := by decide
example : entranceSignComplete true true true true true true true false = false := by decide

/- 原文
第二十三条　除下列车辆外，未经公园绿地管理机构准许的车辆不得进入公园绿地停车场以外的区域：
（一）老、幼、病、残者专用的非机动车；
（二）公园绿地内专用观光车辆；
（三）公园绿地内施工、养护管理等作业车辆；
（四）执行公务的公安、消防、救护、抢险等车辆。
设有自行车道的公园绿地，未安装动力驱动装置的自行车可以进入。
准许进入公园绿地的车辆应当按照公园绿地管理机构规定的路线和速度行驶，在指定的地点停放，但执行紧急任务的公务车辆除外。
-/

/- 第一、二款进入停车场以外区域。经管理机构准许、属于法定例外，或在设有自行车道的公园绿地骑用无动力自行车，均可依所列条件进入。 -/
def outsideParkingAllowed (permission listedException bicycleLane unpoweredBicycle : Bool) : Bool :=
  permission || listedException || (bicycleLane && unpoweredBicycle)

theorem bicycleLaneRequiredForBicycleException :
    outsideParkingAllowed false false false true = false := rfl

example : outsideParkingAllowed false false true true = true := by decide
example : outsideParkingAllowed false false true false = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市公园绿地管理条例»
