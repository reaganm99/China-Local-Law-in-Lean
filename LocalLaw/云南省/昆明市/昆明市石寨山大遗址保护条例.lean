import Std

/- 《昆明市石寨山大遗址保护条例》
昆明市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市石寨山大遗址保护条例»

/- 原文
第三条　本条例所称石寨山大遗址，位于昆明市晋宁区行政区域内，由全国重点文物保护单位石寨山古墓群和河泊所遗址及其保护区划内相关历史文化遗存共同组成。
-/

/- 大遗址的范围。古墓群、河泊所遗址和保护区划内相关遗存共同组成大遗址，位于晋宁区。 -/
inductive SiteComponent where
  | ancientTombs | hebosuo | relatedRemains
def isSiteComponent (inJinning : Bool) (component : SiteComponent) (withinBoundary : Bool) : Bool :=
  inJinning && (match component with
  | .ancientTombs | .hebosuo => true
  | .relatedRemains => withinBoundary)
theorem relatedRemainsOutsideBoundaryExcluded : isSiteComponent true .relatedRemains false = false := rfl
example : isSiteComponent true .hebosuo false = true := rfl
example : isSiteComponent false .ancientTombs true = false := rfl

/- 原文
第十三条　在石寨山大遗址保护范围内不得进行与文物保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行与文物保护无关的建设工程或者爆破、钻探、挖掘等作业的，应当依法报经批准，并保证文物安全。
-/

/- 保护范围内无关建设工程的行政条件。与文物保护无关的工程原则上禁止，特殊情形须依法批准并保证文物安全。 -/
def meetsConstructionRule (inside unrelated special approved heritageSafe : Bool) : Bool :=
  !(inside && unrelated) || (special && approved && heritageSafe)
theorem exceptionRequiresApproval (special heritageSafe : Bool) :
    meetsConstructionRule true true special false heritageSafe = false := by cases special <;> rfl
example : meetsConstructionRule true true true true true = true := rfl
example : meetsConstructionRule true true true true false = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市石寨山大遗址保护条例»
