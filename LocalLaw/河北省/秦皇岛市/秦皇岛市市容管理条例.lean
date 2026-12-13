import Std

/- 《秦皇岛市市容管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市市容管理条例»

/- 原文
第十六条　在建（构）筑物上设置牌匾标识的，其设置方式、字体、色彩、风格可以多样化，但应当与建筑风格以及周边市容环境相协调，兼顾昼夜景观并符合城市专项规划要求。
-/

/- 建（构）筑物牌匾标识设置。设置应同时与建筑风格及周边市容协调，兼顾昼夜景观，并符合专项规划 -/
def signageMeetsRequirements (buildingHarmony surroundingsHarmony dayNightLandscape specialPlan : Bool) : Bool :=
  buildingHarmony && surroundingsHarmony && dayNightLandscape && specialPlan

theorem signageFailsWithoutSurroundingHarmony (buildingHarmony dayNightLandscape : Bool) :
    signageMeetsRequirements buildingHarmony false dayNightLandscape true = false := by
  cases buildingHarmony <;> rfl

example : signageMeetsRequirements true true true true = true := rfl
example : signageMeetsRequirements true true false true = false := rfl

/- 原文
第二十九条　机动车交易应当在依法设立的机动车交易市场或者门店内进行。
除经批准的大型机动车展销活动外，任何单位和个人不得擅自利用公共停车场（位）、人行道和其他公共场地从事机动车的展销和拍卖等经营活动。
-/

/- 公共场地机动车经营禁令的例外。擅自利用公共场地从事机动车展销、拍卖等经营活动时，经批准的大型机动车展销活动属于明示例外 -/
def publicVenueMotorTradeProhibited
    (publicVenue motorTrade unauthorizedVenueUse largeMotorExhibition approvedExhibition : Bool) : Bool :=
  publicVenue && motorTrade && unauthorizedVenueUse && !(largeMotorExhibition && approvedExhibition)

theorem publicVenueExceptionRequiresLargeExhibition :
    publicVenueMotorTradeProhibited true true true false true = true := rfl

example : publicVenueMotorTradeProhibited true true true true true = false := rfl
example : publicVenueMotorTradeProhibited true true true true false = true := rfl

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市市容管理条例»
