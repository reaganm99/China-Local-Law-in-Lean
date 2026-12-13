import Std

/- 《丽江市乡村清洁条例》
丽江市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
-/

namespace LocalLaw.«云南省».«丽江市».«丽江市乡村清洁条例»

/- 原文
第三条　乡村清洁遵循政府主导、基层自治，社会参与、多元投入，因地制宜、统筹推进的原则。
-/

/- 乡村清洁原则。各项条件共同构成核验标准。 -/
def villageCleaningPrinciples (governmentLead localAutonomy socialParticipation diverseFunding localAdaptation coordination : Bool) : Bool :=
  governmentLead && localAutonomy && socialParticipation && diverseFunding && localAdaptation && coordination

theorem villageCleaningPrinciples_requires_all (governmentLead localAutonomy socialParticipation diverseFunding localAdaptation : Bool) :
    villageCleaningPrinciples governmentLead localAutonomy socialParticipation diverseFunding localAdaptation false = false := by
  simp [villageCleaningPrinciples]

example : villageCleaningPrinciples true true true true true true = true := by decide
example : villageCleaningPrinciples true true true true true false = false := by decide

end LocalLaw.«云南省».«丽江市».«丽江市乡村清洁条例»
