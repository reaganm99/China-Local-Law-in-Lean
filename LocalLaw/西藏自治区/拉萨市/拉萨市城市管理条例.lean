import Std

/- 《拉萨市城市管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2026-03-30，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市城市管理条例»

/- 原文
第二十七条　燃放烟花爆竹，应当在市、县（区）人民政府允许燃放的地点、时段内适度燃放。
燃放烟花爆竹，应当按照燃放说明燃放，不得以危害公共安全和人身、财产安全的方式燃放烟花爆竹。
-/

/- 市、县（区）人民政府允许的地点和时段。判断活动是否同时落在政府允许的地点和时段。 -/
def withinGovernmentApprovedPlaceAndTime (placeApproved timeApproved : Bool) : Bool :=
  placeApproved && timeApproved

theorem approvedLocationStillNeedsApprovedTime :
    withinGovernmentApprovedPlaceAndTime true false = false := rfl

example : withinGovernmentApprovedPlaceAndTime true true = true := by decide
example : withinGovernmentApprovedPlaceAndTime false true = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市城市管理条例»
