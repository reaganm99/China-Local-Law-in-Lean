import Std

/- 《金华双龙风景名胜区条例》
金华市人民代表大会常务委员会 · 索引公布日 2022-03-29，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
-/

namespace LocalLaw.«浙江省».«金华市».«金华双龙风景名胜区条例»

/- 原文
第十八条　进入金华双龙风景名胜区内的车辆应当按照指定的路线行驶，在规定的区域停放。
公安机关交通管理部门可以根据道路和交通流量的具体情况，适时对机动车、非机动车采取限制通行、禁止通行等措施，并提前向社会预警、公告。
-/

/- 第一款，进入景区的车辆。行驶路线和停放区域分别符合指定与规定。 -/
def compliesWithVehicleRouting (followsRoute parksInArea : Bool) : Bool :=
  followsRoute && parksInArea

theorem routeAloneDoesNotSuffice :
    compliesWithVehicleRouting true false = false := by decide

example : compliesWithVehicleRouting true true = true := by decide
example : compliesWithVehicleRouting false true = false := by decide

/- 原文
第十九条　在金华双龙风景名胜区内从事经营活动，应当在指定地点、区域和注册登记的经营范围内依法、文明、诚信经营，不得擅自摆摊设点，不得在指定的地点、区域外揽客、兜售商品或者提供服务。
金华双龙风景名胜区管理机构应当与经营者签订合同，依法确定各自的权利义务。
-/

/- 第一款，景区经营的地点、区域和经营范围。经营须符合指定地点、指定区域及注册登记经营范围。 -/
def compliesWithBusinessScope (designatedSite designatedArea registeredScope : Bool) : Bool :=
  designatedSite && designatedArea && registeredScope

theorem designatedSiteCannotReplaceRegisteredScope :
    compliesWithBusinessScope true true false = false := by decide

example : compliesWithBusinessScope true true true = true := by decide
example : compliesWithBusinessScope true false true = false := by decide

end LocalLaw.«浙江省».«金华市».«金华双龙风景名胜区条例»
