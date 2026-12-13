import Std

/- 《保山市和顺古镇保护条例》
保山市人民代表大会常务委员会 · 索引公布日 2021-04-09，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
-/

namespace LocalLaw.«云南省».«保山市».«保山市和顺古镇保护条例»

/- 原文
第二条　本条例适用于和顺古镇的规划、建设、保护和管理等活动。
-/

/- 适用范围。覆盖和顺古镇规划、建设、保护、管理活动。 -/
def townCoverage (town planning building protecting managing : Bool) : Bool :=
  town && (planning || building || protecting || managing)

theorem townCoverageHolds : townCoverage true false false true false = true := by decide

example : townCoverage true false false true false = true := by decide
example : townCoverage false true false false false = false := by decide

/- 原文
第十八条　和顺古镇核心保护区内的招牌、旗幌、门面装修、室外灯具款式和照明光色等应当体现和顺古镇传统特色，与和顺古镇风貌相协调。
-/

/- 古镇风貌。核心保护区有关招牌、旗幌、门面装修及室外照明等应体现传统特色且与风貌协调。 -/
def appearance (core feature traditional harmonious : Bool) : Bool :=
  !(core && feature) || (traditional && harmonious)

theorem appearanceHolds : appearance true true true true = true := by decide

example : appearance true true true true = true := by decide
example : appearance true true true false = false := by decide

/- 原文
第十九条　和顺古镇核心保护区实行机动车辆准入制度，市政工程、观光游览、运送货物或者施工等车辆应当按照规定的路线和时间行驶。执行公务的公安、消防、救护、抢险等特种车辆除外。
驶入核心保护区和建设控制区的机动车、非机动车应当在指定区域停放，禁止在主干道、巷道、月台等非停车区域停放。
-/

/- 车辆通行与停车。核心区有关车辆依准入及规定路线时段行驶，公务特种车辆例外；两区停车限指定区域。 -/
def vehicleConduct (core controlled regulated official admitted route time parking designated : Bool) : Bool :=
  (!(core && regulated && !official) || (admitted && route && time)) && (!((core || controlled) && parking) || designated)

theorem vehicleConductHolds : vehicleConduct true false true false true true true true true = true := by decide

example : vehicleConduct true false true false true true true true true = true := by decide
example : vehicleConduct false true false false true true true true false = false := by decide

end LocalLaw.«云南省».«保山市».«保山市和顺古镇保护条例»
