import Std

/- 《四平市农田水网条例》
四平市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
-/

namespace LocalLaw.«吉林省».«四平市».«四平市农田水网条例»

/- 原文
第二条　本条例适用于本市行政区域内农田水网修建、管护。
本条例所称农田水网，是指农田及周边用于排水、灌溉的小微型水利设施，包括专门修建和有关工程项目中修建的沟渠、桥涵、机井等。但需要依法履行基本建设程序的水利工程措施除外。
-/

/- 适用范围与工程例外。本市农田及周边用于排灌的小微型水利设施修建和管护适用本条例，须依法履行基本建设程序的水利工程措施除外 -/
def farmlandNetworkCovered (inCity buildingOrMaintenance nearFarmland drainageOrIrrigation
    smallWaterFacility basicProcedure : Bool) : Bool :=
  inCity && buildingOrMaintenance && nearFarmland && drainageOrIrrigation &&
    smallWaterFacility && !basicProcedure

theorem basicConstructionExcluded (city activity location purpose facility : Bool) :
    farmlandNetworkCovered city activity location purpose facility true = false := by
  simp [farmlandNetworkCovered]

example : farmlandNetworkCovered true true true true true false = true := by decide
example : farmlandNetworkCovered true true true true true true = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市农田水网条例»
