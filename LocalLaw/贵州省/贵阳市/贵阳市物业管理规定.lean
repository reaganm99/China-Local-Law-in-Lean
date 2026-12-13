import Std

/- 《贵阳市物业管理规定》
贵阳市人民代表大会常务委员会 · 索引公布日 2013-03-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市物业管理规定»

/- 原文
第一条　根据《物业管理条例》，结合本市实际，制定本规定。
-/

/- 制定依据。以物业管理条例为依据并结合本市实际。 -/
def draftingBasis (propertyRegulation localConditions : Bool) : Bool :=
  propertyRegulation && localConditions

theorem localConditionsAloneInsufficient :
    draftingBasis false true = false := by decide

example : draftingBasis true true = true := by decide
example : draftingBasis true false = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市物业管理规定»
