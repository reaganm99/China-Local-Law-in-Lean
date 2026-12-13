import Std

/- 《长沙市城市道路车辆通行若干规定》
长沙市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-08-09
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城市道路车辆通行若干规定»

/- 原文
第八条　 符合国家安全技术标准的电动自行车，应当按照《湖南省实施\<中华人民共和国道路交通安全法\>办法》的规定，登记上牌后，由公安机关交通管理部门发放行驶证方能上道路行驶，最高时速不得超过十五公里。
-/

/- 符合国家安全技术标准的电动自行车上道路行驶。按本条检查依法登记上牌、公安机关交通管理部门登记上牌后发放行驶证以及十五公里每小时上限。 -/
def compliantBikeRoadConditions (registeredAndPlatedUnderProvincialRules certificateIssuedAfterRegistration : Bool)
    (speedKmh : Nat) : Bool :=
  registeredAndPlatedUnderProvincialRules && certificateIssuedAfterRegistration && decide (speedKmh ≤ 15)

theorem speedLimitBoundary :
    compliantBikeRoadConditions true true 15 = true ∧
    compliantBikeRoadConditions true true 16 = false := by decide

example : compliantBikeRoadConditions true true 10 = true := by decide
example : compliantBikeRoadConditions false true 15 = false := by decide
example : compliantBikeRoadConditions true false 15 = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市城市道路车辆通行若干规定»
