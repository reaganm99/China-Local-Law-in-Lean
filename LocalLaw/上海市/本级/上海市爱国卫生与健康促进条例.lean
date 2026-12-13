import Std

/- 《上海市爱国卫生与健康促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-09-26，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
-/

namespace LocalLaw.«上海市».«本级».«上海市爱国卫生与健康促进条例»

/- 原文
第五十条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传播给人的鼠、蚊、蝇、蟑等有害生物。
-/

/- 全文。病媒生物指能把病原体从人或其他动物传给人的有害生物。 -/
def harmfulVectorDefinition50 (harmfulOrganism humanOrigin otherAnimalOrigin transmitsPathogen humanRecipient : Bool) : Bool := harmfulOrganism && (humanOrigin || otherAnimalOrigin) && transmitsPathogen && humanRecipient
theorem harmfulVectorDefinition50Positive : harmfulVectorDefinition50 true false true true true = true := rfl
example : harmfulVectorDefinition50 true false true true true = true := rfl
example : harmfulVectorDefinition50 true false true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市爱国卫生与健康促进条例»
