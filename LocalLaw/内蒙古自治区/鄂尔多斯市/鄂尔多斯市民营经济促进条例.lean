import Std

/- 《鄂尔多斯市民营经济促进条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2021-10-15，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市民营经济促进条例»

/- 原文
第二十八条　市、旗区人民政府及其有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，留足发展空间，同时确保质量和安全，不得简单化予以禁止或者不予监管。
-/

/- 创新领域监管要求。分别记载分类制定和实行监管规则标准、发展空间、质量安全和两项禁止 -/
def innovationOversight (classifiedRulesApplied roomForDevelopment qualityAndSafety blanketBan noOversight : Bool) : Bool :=
  classifiedRulesApplied && roomForDevelopment && qualityAndSafety && !blanketBan && !noOversight

theorem noOversightFails (classifiedRulesApplied roomForDevelopment qualityAndSafety blanketBan : Bool) :
    innovationOversight classifiedRulesApplied roomForDevelopment qualityAndSafety blanketBan true = false := by
  simp [innovationOversight]

example : innovationOversight true true true false false = true := by decide
example : innovationOversight true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市民营经济促进条例»
