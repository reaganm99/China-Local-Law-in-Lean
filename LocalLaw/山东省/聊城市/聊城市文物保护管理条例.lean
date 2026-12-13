import Std

/- 《聊城市文物保护管理条例》
聊城市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市文物保护管理条例»

/- 原文
第三十条　深入挖掘研究文物价值内涵，以物知史，以物见人，传播优秀传统文化，引领社会文明风尚，为培育和弘扬社会主义核心价值观服务。
-/

/- 文物价值研究及传播。从价值研究、以物知史、以物见人、传播优秀传统文化、引领社会文明风尚和服务核心价值观培育弘扬六个维度检查。 -/
def culturalRelicInterpretation (valueResearch explainsHistory showsPeople sharesTraditionalCulture guidesCivility supportsCoreValues : Bool) : Bool :=
  valueResearch && explainsHistory && showsPeople && sharesTraditionalCulture && guidesCivility && supportsCoreValues

theorem culturalRelicInterpretation_requires_valueResearch (explainsHistory showsPeople sharesTraditionalCulture guidesCivility supportsCoreValues : Bool) :
    culturalRelicInterpretation false explainsHistory showsPeople sharesTraditionalCulture guidesCivility supportsCoreValues = false := by
  rfl

example : culturalRelicInterpretation true true true true true true = true := by decide
example : culturalRelicInterpretation false true true true true true = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市文物保护管理条例»
