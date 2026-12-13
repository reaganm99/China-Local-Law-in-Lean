import Std

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
马鞍山市人民代表大会 · 索引公布日 2017-04-21，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市人民代表大会及其常务委员会立法程序规定»

/- 原文
第三十条　法规部分条文的修改和废止程序，适用本规定。
法规部分条文被修改的，应当公布修改的决定和新的法规文本；法规被废止的，除已被其他法规规定废止该法规的情形以外，应当公布废止的决定。
-/

/- 法规部分条文修改和法规废止时的公布义务。部分条文修改后，应公布修改决定和新法规文本。法规被废止时应公布废止决定，但由其他法规规定废止的情形除外。 -/
def Art30PublicationCompliant (partAmended amendmentPublished textPublished repealed repealedByAnother repealPublished : Bool) : Bool :=
  (!partAmended || (amendmentPublished && textPublished)) &&
    (!repealed || repealedByAnother || repealPublished)

theorem repealByAnotherRegulationPublicationException
    (partAmended amendmentPublished textPublished repealPublished : Bool) :
    Art30PublicationCompliant partAmended amendmentPublished textPublished true true repealPublished =
      (!partAmended || (amendmentPublished && textPublished)) := by
  simp [Art30PublicationCompliant]

example : Art30PublicationCompliant true true true false false false = true := by decide
example : Art30PublicationCompliant true true false false false false = false := by decide
example : Art30PublicationCompliant false false false true false false = false := by decide
example : Art30PublicationCompliant false false false true true false = true := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市人民代表大会及其常务委员会立法程序规定»
