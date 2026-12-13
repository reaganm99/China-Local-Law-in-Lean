import Std

/- 《葫芦岛市文明行为促进条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2026-08-19，施行日 2026-08-19
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市文明行为促进条例»

/- 原文
第二十一条　在公共秩序方面，重点治理下列行为：
（一）在公共场所大声喧哗，不按顺序排队；
（二）在街道、广场、公园等公共场所开展娱乐、体育活动时，妨碍他人正常生活、学习和工作；
（三）擅自在居住、办公、营业等场所外设置障碍物，占用公共停车泊位。
-/

/- 第二项。在公共场所开展娱乐或体育活动，妨碍他人正常生活、学习或工作的，属于重点治理行为 -/
def prioritizedRecreation (publicPlace recreation sports disruptLife disruptStudy disruptWork : Bool) : Bool :=
  publicPlace && (recreation || sports) && (disruptLife || disruptStudy || disruptWork)

theorem publicEntertainmentDisruptingStudy (life work : Bool) :
    prioritizedRecreation true true false life true work = true := by
  cases life <;> cases work <;> decide

example : prioritizedRecreation true false true false false true = true := by decide
example : prioritizedRecreation true true false false false false = false := by decide
example : prioritizedRecreation false true false true true true = false := by decide

/- 原文
第二十七条　在文明使用互联网租赁自行车方面，重点治理下列行为：
（一）使用互联网租赁自行车不按照规定停放；
（二）互联网租赁自行车运营企业不及时回收故障、破损、废弃的车辆，不及时清理乱停放和重点区域内大面积堆压的车辆。
-/

/- 第二项的车辆回收部分。互联网租赁自行车运营企业未及时回收故障、破损或废弃车辆的，属于重点治理行为 -/
def prioritizedRecovery (operator faulty damaged discarded timelyRecovery : Bool) : Bool :=
  operator && (faulty || damaged || discarded) && !timelyRecovery

theorem discardedRentalBicycle (faulty damaged : Bool) :
    prioritizedRecovery true faulty damaged true false = true := by
  cases faulty <;> cases damaged <;> decide

example : prioritizedRecovery true false true false false = true := by decide
example : prioritizedRecovery true false true false true = false := by decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市文明行为促进条例»
