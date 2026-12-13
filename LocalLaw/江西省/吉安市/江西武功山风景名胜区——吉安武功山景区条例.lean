import Std

/- 《江西武功山风景名胜区——吉安武功山景区条例》
吉安市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
-/

namespace LocalLaw.«江西省».«吉安市».«江西武功山风景名胜区——吉安武功山景区条例»

/- 原文
第二十二条　[禁止对]{.mark}吉安武功山景区内的湖泊、溪流、泉水、瀑布、池潭等水域，[进行截流、改向或者作其他改变。但是，法律、行政法规另有规定的除外。]{.mark}
吉安武功山景区内的地下水资源（含地热水、矿泉水等）依法实行取水许可制度和水资源有偿使用制度。
-/

/- 第一款的地表水域改变及例外。景区内的湖泊等水域原则上禁止截流、改向或以其他方式改变，法律或行政法规另有规定的除外 -/
def waterAlterationProhibited (inScenicArea altersSurfaceWater
    lawException administrativeRegulationException : Bool) : Bool :=
  inScenicArea && altersSurfaceWater && !(lawException || administrativeRegulationException)

theorem statutoryExceptionRemovesProhibition (inScenicArea altersSurfaceWater
    administrativeRegulationException : Bool) :
    waterAlterationProhibited inScenicArea altersSurfaceWater true
      administrativeRegulationException = false := by
  simp [waterAlterationProhibited]

example : waterAlterationProhibited true true false false = true := by decide
example : waterAlterationProhibited true true false true = false := by decide

/- 原文
第三十八条　吉安武功山景区应当出售和认可江西武功山统一制式的通票、联票和单项票，通票、联票的价格不得高于各单项票的价格之和。旅游者有权选择购买其中的单项票，各景区不得向旅游者强行出售通票、联票。
-/

/- 统一通票和联票的价格上限。通票、联票的价格不得超过各单项票的价格之和 -/
def bundlePriceWithinCap (bundlePrice : Nat) (singleTicketPrices : List Nat) : Bool :=
  decide (bundlePrice ≤ singleTicketPrices.sum)

theorem bundleAboveSumFails (bundlePrice : Nat) (singleTicketPrices : List Nat)
    (h : singleTicketPrices.sum < bundlePrice) :
    bundlePriceWithinCap bundlePrice singleTicketPrices = false := by
  simp [bundlePriceWithinCap, Nat.not_le_of_gt h]

example : bundlePriceWithinCap 50 [20, 30] = true := by decide
example : bundlePriceWithinCap 51 [20, 30] = false := by decide

end LocalLaw.«江西省».«吉安市».«江西武功山风景名胜区——吉安武功山景区条例»
