import Std

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2007-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国文物保护法》办法»

/- 原文
第八条　国有博物馆、纪念馆、文物保护单位的门票等事业性收入，应当全额上缴财政，专门用于文物保护**，**任何单位或者个人不得侵占**、**挪用。
-/

/- 门票等事业性收入。国有博物馆、纪念馆、文物保护单位的门票等事业性收入须全额上缴财政并专用于文物保护，且不得侵占或挪用。 -/
def heritageRevenueUse (revenue remitted : Nat) (dedicated occupied diverted : Bool) : Bool :=
  decide (revenue = remitted) && dedicated && !occupied && !diverted

theorem partialRemittanceFails (revenue remitted : Nat) (dedicated occupied diverted : Bool)
    (shortfall : remitted < revenue) :
    heritageRevenueUse revenue remitted dedicated occupied diverted = false := by
  have unequal : revenue ≠ remitted := Nat.ne_of_gt shortfall
  simp [heritageRevenueUse, unequal]

example : heritageRevenueUse 40 40 true false false = true := by decide
example : heritageRevenueUse 40 39 true false false = false := by decide

/- 原文
第三十一条　博物馆应当向公众开放，并公告服务项目和开放时间。国有博物馆全年开放时间不得少于10个月；法定节假日和学校寒暑假期间，应当适当延长开放时间。
国有博物馆对未成年人集体参观和老年人、残疾人、现役军人等特殊社会群体参观实行免费制度。
-/

/- 第一款国有博物馆全年开放时间。国有博物馆全年开放时间不得少于十个月。 -/
def stateMuseumAnnualOpening (months : Nat) : Bool :=
  decide (10 ≤ months)

theorem lessThanTenMonthsFails (months : Nat) (shortfall : months < 10) :
    stateMuseumAnnualOpening months = false := by
  simp [stateMuseumAnnualOpening, Nat.not_le_of_gt shortfall]

example : stateMuseumAnnualOpening 10 = true := by decide
example : stateMuseumAnnualOpening 9 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国文物保护法》办法»
