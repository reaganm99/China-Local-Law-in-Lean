import Std

/- 《济宁市客运出租汽车管理若干规定》
济宁市人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-07-25
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市客运出租汽车管理若干规定»

/- 原文
第二条　本规定所称客运出租汽车包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
-/

/- 客运出租汽车的分类。客运出租汽车包括巡游出租汽车和网络预约出租汽车。 -/
inductive PassengerVehicle where
  | streetHailTaxi
  | appBookedTaxi
  | privateNoncommercialCar

def passengerTaxi : PassengerVehicle → Bool
  | .streetHailTaxi => true
  | .appBookedTaxi => true
  | .privateNoncommercialCar => false

theorem passengerTaxiIncludes : passengerTaxi .appBookedTaxi = true := by decide

example : passengerTaxi .appBookedTaxi = true := by decide
example : passengerTaxi .privateNoncommercialCar = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市客运出租汽车管理若干规定»
