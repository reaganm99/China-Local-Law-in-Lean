import Std

/- 《吉林市烟草专卖管理若干规定》
吉林市人民代表大会常务委员会 · 索引公布日 2017-08-18，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市烟草专卖管理若干规定»

/- 原文
第二条　凡在本市行政区域内从事烟草专卖品生产、经营和专卖管理活动的单位和个人，均须遵守本规定。
-/

/- 地域及活动。市内三类烟草专卖活动主体均适用 -/
inductive TobaccoActivity where
  | production | business | monopolyAdministration | other
def tobaccoScope (inCity : Bool) : TobaccoActivity → Bool
  | .other => false
  | _ => inCity
theorem outsideTobaccoScope (activity : TobaccoActivity) :
    tobaccoScope false activity = false := by cases activity <;> rfl
example : tobaccoScope true .production = true := rfl
example : tobaccoScope true .other = false := rfl

/- 原文
第十条　取得烟草专卖零售许可证的单位和个人，必须在当地的烟草专卖批发企业进货，不得通过其他渠道进货，不得销售无供货标识、非法生产和其他渠道进货的烟草制品。
-/

/- 持证零售者。当地烟草专卖批发进货并销售标识齐全且合法生产的烟草制品 -/
def tobaccoSaleRequirements (localMonopolyWholesaler marked lawful : Bool) : Bool :=
  localMonopolyWholesaler && marked && lawful
theorem outsideChannelBarsSale (marked lawful : Bool) :
    tobaccoSaleRequirements false marked lawful = false := rfl
example : tobaccoSaleRequirements true true true = true := rfl
example : tobaccoSaleRequirements true false true = false := rfl

/- 原文
第十二条　经营烟草制品的零售店（点），不得在同一店（点）内经营或者存放易燃易爆危险品和有毒有害产品。
-/

/- 烟草零售门店。同一店点经营或存放条文所列类别受到禁止 -/
def tobaccoShopProhibition
    (sameShop listedCategory sells stores : Bool) : Bool :=
  sameShop && listedCategory && (sells || stores)
theorem sameShopStorageProhibited (sells : Bool) :
    tobaccoShopProhibition true true sells true = true := by cases sells <;> rfl
example : tobaccoShopProhibition true true true false = true := rfl
example : tobaccoShopProhibition false true true true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市烟草专卖管理若干规定»
