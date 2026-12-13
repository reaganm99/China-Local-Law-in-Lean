import Std

/- 《大同火山群保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2021-04-02，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
-/

namespace LocalLaw.«山西省».«大同市».«大同火山群保护条例»

/- 原文
第十一条　大同火山群内，禁止进行爆破、采石、采砂、开矿、取土、放牧、狩猎、采药、开垦、砍伐、烧荒以及其他对保护对象有损害的活动。法律、法规另有规定的除外。
-/

/- 区内放牧、开垦与其他损害活动。限定大同火山群内的放牧、开垦及其他损害保护对象的活动，并保留法律、法规另有规定的例外。 -/
def activityProhibited (inside grazing reclamation otherDamage statutoryException : Bool) : Bool :=
  inside && (grazing || reclamation || otherDamage) && !statutoryException

theorem listedActivityProhibited (inside grazing reclamation otherDamage statutoryException : Bool)
    (hInside : inside = true) (hListed : (grazing || reclamation) = true)
    (hException : statutoryException = false) :
    activityProhibited inside grazing reclamation otherDamage statutoryException = true := by
  cases grazing <;> cases reclamation <;>
    simp_all [activityProhibited]

example : activityProhibited true false true false false = true := by decide
example : activityProhibited true false true false true = false := by decide

/- 原文
第十二条　禁止任何单位和个人收购、加工、销售大同火山群内的浮石、火山渣等地质遗迹物品、产品，或者将上述物品、产品运出保护区。
-/

/- 区内地质遗迹物品和产品。对来自大同火山群内的地质遗迹物品或产品，分别表示收购、加工、销售及运出保护区四类禁止行为。 -/
def relicHandlingProhibited (fromVolcanoGroup geologicalRelicItemOrProduct
    purchasing processing selling removingFromReserve : Bool) : Bool :=
  fromVolcanoGroup && geologicalRelicItemOrProduct &&
    (purchasing || processing || selling || removingFromReserve)

theorem removalProhibited (purchasing processing selling : Bool) :
    relicHandlingProhibited true true purchasing processing selling true = true := by
  simp [relicHandlingProhibited]

example : relicHandlingProhibited true true false false true false = true := by decide
example : relicHandlingProhibited false true false false false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同火山群保护条例»
