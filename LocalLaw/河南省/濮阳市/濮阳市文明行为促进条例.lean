import Std

/- 《濮阳市文明行为促进条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市文明行为促进条例»

/- 原文
第十三条　公民应当营造良好校园周边环境，维护校园周边交通秩序，不向未成年人出售烟酒、不合格食品以及恐怖、迷信、低俗、色情的玩具、文具、饰品、出版物，不违反规定摆摊设点。
-/

/- 校园周边经营行为。区分未成年人销售限制与违规摆摊限制。 -/
def schoolAreaTradeProhibited (nearSchool sellsToMinor restrictedGoods unlawfulStall : Bool) : Bool :=
  nearSchool && ((sellsToMinor && restrictedGoods) || unlawfulStall)

theorem unauthorizedStallTriggersBan (sellsToMinor restrictedGoods : Bool) :
    schoolAreaTradeProhibited true sellsToMinor restrictedGoods true = true := by
  cases sellsToMinor <;> cases restrictedGoods <;> rfl

example : schoolAreaTradeProhibited true true true false = true := rfl
example : schoolAreaTradeProhibited true false true false = false := rfl

/- 原文
第十四条　珍惜粮食、厉行节约、反对浪费，倡导科学文明的餐饮消费模式：
（一）公务活动禁止用餐浪费，单位食堂应当建立节约用餐制度，婚丧嫁娶等红白喜事从简用餐；
（二）消费者应当理性消费，适量点餐，剩餐打包；
（三）餐饮经营者应当在显著位置设置节俭消费标识，引导消费者节约点餐，不设置最低消费额；
（四）使用公筷公勺，提倡分餐制。
-/

/- 餐饮经营者节俭消费义务。合并显著标识、点餐引导和无最低消费三项要求。 -/
def restaurantFrugalDiningCompliant (prominentSign guidesOrdering setsMinimumCharge : Bool) : Bool :=
  prominentSign && guidesOrdering && !setsMinimumCharge

theorem minimumChargeDefeatsCompliance (prominentSign guidesOrdering : Bool) :
    restaurantFrugalDiningCompliant prominentSign guidesOrdering true = false := by
  cases prominentSign <;> cases guidesOrdering <;> rfl

example : restaurantFrugalDiningCompliant true true false = true := rfl
example : restaurantFrugalDiningCompliant true false false = false := rfl

end LocalLaw.«河南省».«濮阳市».«濮阳市文明行为促进条例»
