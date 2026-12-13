import Std

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市实施《中华人民共和国国家通用语言文字法》办法»

/- 原文
第一条　根据《中华人民共和国国家通用语言文字法》，结合本市实际，制定本办法。
-/

/- 制定依据。以国家通用语言文字法为依据，并结合本市实际。 -/
def draftingBasis (nationalLaw localConditions : Bool) : Bool :=
  nationalLaw && localConditions

theorem nationalBasisAloneInsufficient :
    draftingBasis true false = false := by decide

example : draftingBasis true true = true := by decide
example : draftingBasis false true = false := by decide

/- 原文
第九条　除确需使用方言、少数民族语言和外语的场合外，公共服务行业的从业人员在工作中应当使用普通话。
-/

/- 公共服务从业人员工作用语。公共服务行业从业人员工作中使用普通话，确需使用方言、少数民族语言或外语的场合例外。 -/
def mandarinRequired (publicService atWork dialect minority foreign : Bool) : Bool :=
  publicService && atWork && !(dialect || minority || foreign)

theorem necessaryMinorityLanguageExcepted :
    mandarinRequired true true false true false = false := by decide

example : mandarinRequired true true false false false = true := by decide
example : mandarinRequired true false false false false = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市实施《中华人民共和国国家通用语言文字法》办法»
