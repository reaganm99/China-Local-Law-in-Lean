import Std

/- 《三亚市餐饮业油烟污染防治办法》
三亚市人民代表大会常务委员会 · 索引公布日 2019-12-11，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市餐饮业油烟污染防治办法»

/- 原文
第十五条　在城市建成区内，任何单位和个人不得从事露天烧烤、骑墙（窗）烧烤，或者为露天烧烤、骑墙（窗）烧烤提供场地，市、区人民政府划定的区域除外。
-/

/- 城市建成区烧烤及场地。城市建成区内禁止从事露天或骑墙（窗）烧烤以及为其提供场地，市、区人民政府划定的区域适用例外。 -/
inductive BarbecueActivity where
  | openAirCooking | wallOrWindowCooking | openAirVenue | wallOrWindowVenue | other
  deriving DecidableEq

def barbecueProhibited (inBuiltUpArea cityDesignated districtDesignated : Bool)
    (activity : BarbecueActivity) : Bool :=
  inBuiltUpArea && !(cityDesignated || districtDesignated) && decide (activity ≠ .other)

theorem providingOpenAirVenueIsProhibited :
    barbecueProhibited true false false .openAirVenue = true := by decide

example : barbecueProhibited true false false .wallOrWindowCooking = true := by decide
example : barbecueProhibited true false true .openAirCooking = false := by decide

end LocalLaw.«海南省».«三亚市».«三亚市餐饮业油烟污染防治办法»
