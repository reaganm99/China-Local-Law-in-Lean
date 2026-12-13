import Std

/- 《桂林市城乡规划管理条例》
桂林市人民代表大会常务委员会 · 索引公布日 2020-04-21，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市城乡规划管理条例»

/- 原文
第十四条　城市供水、排水、供气、供热、通信、供电等基础设施，绿地、幼儿园、中小学校、停车场、农贸市场、公共交通站场、消防设施、环卫设施、物业管理用房、社区办公服务用房、社区养老等配套设施，应当与主体工程同步设计、同步建设、同步交付使用。
-/

/- 基础设施和配套设施与主体工程同步要求。设计、建设、交付使用均须与主体工程同步。 -/
def synchronizedFacilities (design construction delivery : Bool) : Bool :=
  design && construction && delivery

theorem synchronizationRequiresDelivery (design construction : Bool) :
    synchronizedFacilities design construction false = false := by
  cases design <;> cases construction <;> decide

example : synchronizedFacilities true true true = true := by decide
example : synchronizedFacilities true false true = false := by decide

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市城乡规划管理条例»
