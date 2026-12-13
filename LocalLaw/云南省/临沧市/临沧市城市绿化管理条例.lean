import Std

/- 《临沧市城市绿化管理条例》
临沧市人民代表大会常务委员会 · 索引公布日 2019-10-21，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
-/

namespace LocalLaw.«云南省».«临沧市».«临沧市城市绿化管理条例»

/- 原文
第三条　城市绿化坚持生态优先、因地制宜、科学规划、建管并重、突出特色、公众参与的原则。
-/

/- 城市绿化原则。城市绿化应同时遵循条文列明的六项原则。 -/
def followsGreeningPrinciples (ecology localConditions planning constructionAndMaintenance character publicParticipation : Bool) : Bool :=
  ecology && localConditions && planning && constructionAndMaintenance && character && publicParticipation

theorem greening_requires_public_participation (ecology localConditions planning constructionAndMaintenance character : Bool) :
    followsGreeningPrinciples ecology localConditions planning constructionAndMaintenance character false = false := by
  simp [followsGreeningPrinciples]

example : followsGreeningPrinciples true true true true true true = true := rfl
example : followsGreeningPrinciples true true true true false true = false := rfl

end LocalLaw.«云南省».«临沧市».«临沧市城市绿化管理条例»
