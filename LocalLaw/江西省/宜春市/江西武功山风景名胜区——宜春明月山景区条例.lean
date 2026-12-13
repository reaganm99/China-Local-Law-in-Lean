import Std

/- 《江西武功山风景名胜区——宜春明月山景区条例》
宜春市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
-/

namespace LocalLaw.«江西省».«宜春市».«江西武功山风景名胜区——宜春明月山景区条例»

/- 原文
第二十二条　禁止对宜春明月山景区内的湖泊、溪流、泉水、瀑布、池潭等水域，进行截流、改向或者作其他改变。但是，法律、行政法规另有规定的除外。
宜春明月山景区内的地下水资源（含地热水、矿泉水等）依法实行取水许可制度和水资源有偿使用制度。
-/

/- 对宜春明月山景区内水域实施截流、改向或者其他改变。原则上禁止改变景区内水域，法律、行政法规另有规定的除外。 -/
def scenicWatersAlterationProhibited
    (withinScenicArea changesWater statutoryOrAdministrativeException : Bool) : Bool :=
  withinScenicArea && changesWater && !statutoryOrAdministrativeException

theorem alteringScenicWatersProhibitedWithoutException
    {withinScenicArea changesWater : Bool}
    (inArea : withinScenicArea = true) (alteration : changesWater = true) :
    scenicWatersAlterationProhibited withinScenicArea changesWater false = true := by
  simp [scenicWatersAlterationProhibited, inArea, alteration]

example : scenicWatersAlterationProhibited true true false = true := rfl
example : scenicWatersAlterationProhibited true true true = false := rfl

/- 原文
第三十五条　宜春明月山景区应当出售和认可江西武功山统一制式的通票、联票和单项票，通票、联票的价格不得高于各单项票的价格之和。旅游者有权选择购买其中的单项票，景区不得向旅游者强行出售通票、联票。
-/

/- 宜春明月山景区统一制式通票和联票的定价。通票、联票的价格不得高于各单项票价格之和。 -/
def satisfiesPackageTicketPriceCap (packagePrice : Nat) (individualPrices : List Nat) : Prop :=
  packagePrice ≤ individualPrices.sum

theorem priceAboveIndividualSumViolatesCap (packagePrice : Nat) (individualPrices : List Nat)
    (aboveCap : individualPrices.sum < packagePrice) :
    ¬ satisfiesPackageTicketPriceCap packagePrice individualPrices :=
  Nat.not_le_of_lt aboveCap

example : satisfiesPackageTicketPriceCap 10 [4, 6] := by
  unfold satisfiesPackageTicketPriceCap
  decide
example : ¬ satisfiesPackageTicketPriceCap 11 [4, 6] := by
  unfold satisfiesPackageTicketPriceCap
  decide

end LocalLaw.«江西省».«宜春市».«江西武功山风景名胜区——宜春明月山景区条例»
