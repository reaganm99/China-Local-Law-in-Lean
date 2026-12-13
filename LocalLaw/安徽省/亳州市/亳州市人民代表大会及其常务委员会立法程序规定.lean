import Std

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
亳州市人民代表大会 · 施行日 2016-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州市人民代表大会及其常务委员会立法程序规定»

/- 原文
第二十九条　法规部分条文的修改和废止程序，适用本规定。
法规部分条文被修改的，应当公布修改的决定和新的法规文本；法规被废止的，除由其他法规规定废止该法规的以外，应当公布废止的决定。
-/

/- 第二款中修改与废止的公布义务。部分条文被修改时公布修改决定和新文本；废止时公布废止决定，但由其他法规规定废止的除外。 -/
def amendmentPublicationsRequired (partiallyAmended : Bool) : Bool × Bool :=
  (partiallyAmended, partiallyAmended)

def repealDecisionPublicationRequired (repealed repealedByOtherRegulation : Bool) : Bool :=
  repealed && !repealedByOtherRegulation

theorem partialAmendmentRequiresBothPublications (partiallyAmended : Bool)
    (hAmended : partiallyAmended = true) :
    amendmentPublicationsRequired partiallyAmended = (true, true) := by
  simp [amendmentPublicationsRequired, hAmended]

theorem repealByOtherRegulationExemptsPublication (repealed : Bool) :
    repealDecisionPublicationRequired repealed true = false := by
  simp [repealDecisionPublicationRequired]

example : repealDecisionPublicationRequired true false = true := by decide
example : repealDecisionPublicationRequired true true = false := by decide

end LocalLaw.«安徽省».«亳州市».«亳州市人民代表大会及其常务委员会立法程序规定»
