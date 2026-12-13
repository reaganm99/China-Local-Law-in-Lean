import Std

/- 《大连市循环经济促进条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128016d2f42e7
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市循环经济促进条例»

/- 原文
第三条　本条例所称循环经济，是指在生产、流通和消费等过程中进行的减量化、再利用、资源化活动的总称。
本条例所称减量化，是指在生产、流通和消费等过程中减少资源消耗和废物产生。
本条例所称再利用，是指将废物直接作为产品或者经修复、翻新、再制造后继续作为产品使用，或者将废物的全部或者部分作为其他产品的部件予以使用。
本条例所称资源化，是指将废物直接作为原料进行利用或者对废物进行再生利用。
-/

/- 第三条的再利用定义。废物直接作产品，处理后继续作产品，或作为其他产品部件均属再利用 -/
def CircularReuse (waste directlyUsedAsProduct reworkedThenUsedAsProduct usedAsComponent : Prop) :
    Prop :=
  waste ∧ (directlyUsedAsProduct ∨ reworkedThenUsedAsProduct ∨ usedAsComponent)

theorem wasteComponentIsReuse {waste direct reworked component : Prop}
    (hWaste : waste) (hComponent : component) : CircularReuse waste direct reworked component :=
  ⟨hWaste, Or.inr (Or.inr hComponent)⟩

example : CircularReuse True False True False := by
  unfold CircularReuse
  decide

example : ¬ CircularReuse True False False False := by
  unfold CircularReuse
  decide

end LocalLaw.«辽宁省».«大连市».«大连市循环经济促进条例»
