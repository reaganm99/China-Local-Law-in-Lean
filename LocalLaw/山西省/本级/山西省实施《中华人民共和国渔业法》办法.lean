import Std

/- 《山西省实施《中华人民共和国渔业法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2024-07-26
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国渔业法》办法»

/- 原文
第十条　对于下列情形，各级人民政府应当采取具体措施，予以鼓励和扶持：
（一）利用新开发的荒水、低洼地、盐碱地、荒滩地从事养殖业的；
（二）从事渔业科学技术研究和新技术、新品种推广的；
（三）专门从事水生动物、水生植物苗种生产的。
-/

/- 各级人民政府的鼓励和扶持。利用列举的新开发土地或水面养殖、从事列举的渔业科研推广活动，或者专门生产水生生物苗种，任一情形触发鼓励和扶持义务 -/
def supportRequired (qualifyingNewSiteAquaculture researchOrPromotion dedicatedSeedProduction : Bool) :
    Bool :=
  qualifyingNewSiteAquaculture || researchOrPromotion || dedicatedSeedProduction

theorem dedicatedSeedProductionSuffices (newSite research : Bool) :
    supportRequired newSite research true = true := by
  cases newSite <;> cases research <;> decide

example : supportRequired true false false = true := by decide
example : supportRequired false false false = false := by decide

/- 原文
第十二条　依法取得全民所有或者集体所有的水域、滩地使用权从事养殖业和承包他人依法享有使用权的水域、滩地从事养殖业的，都负有保护和合理利用水域、滩地的义务，不得荒芜；无正当理由未从事养殖生产，或者放养量低于所在县（市、区）的同类养殖水域平均放养量60％的，应当视为荒芜。
-/

/- 依法取得使用权或承包相关水域、滩地从事养殖的荒芜认定。无正当理由未从事养殖生产，或者放养量低于所在县同类养殖水域平均放养量的百分之六十，应视为荒芜 -/
def deemedAbandoned (noProductionWithoutGoodReason : Bool)
    (stocking countyAverage : Nat) : Bool :=
  noProductionWithoutGoodReason || decide (5 * stocking < 3 * countyAverage)

theorem thresholdIsStrict (stocking countyAverage : Nat)
    (h : 5 * stocking = 3 * countyAverage) :
    deemedAbandoned false stocking countyAverage = false := by
  simp [deemedAbandoned, h]

example : deemedAbandoned false 59 100 = true := by decide
example : deemedAbandoned false 60 100 = false := by decide
example : deemedAbandoned true 60 100 = true := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国渔业法》办法»
