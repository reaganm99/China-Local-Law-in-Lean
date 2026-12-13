import Std

/- 《安康市生态旅游促进条例》
安康市人民代表大会常务委员会 · 索引公布日 2024-09-30，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
-/

namespace LocalLaw.«陕西省».«安康市».«安康市生态旅游促进条例»

/- 原文
第三条　本条例所称生态旅游是以可持续发展为理念，以实现人与自然和谐为原则，以保护生态环境为前提，依托良好的自然生态环境和与之共生的人文生态，开展生态体验、生态认知、生态教育并获得身心愉悦的旅游方式。
-/

/- 生态旅游定义。记录可持续发展、人与自然和谐、生态保护前提、自然与人文生态及活动特征。 -/
def ecotourismDefinition (sustainable harmony protection naturalEcology culturalEcology experience learning education enjoyment : Bool) : Bool :=
  sustainable && harmony && protection && naturalEcology && culturalEcology &&
    experience && learning && education && enjoyment

theorem protectionIsPrerequisite (sustainable harmony naturalEcology culturalEcology experience learning education enjoyment : Bool) :
    ecotourismDefinition sustainable harmony false naturalEcology culturalEcology experience learning education enjoyment = false := by
  simp [ecotourismDefinition]

example : ecotourismDefinition true true true true true true true true true = true := by decide
example : ecotourismDefinition true true false true true true true true true = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市生态旅游促进条例»
