import Std

/- 《海口市万绿园保护管理规定》
海口市人民代表大会常务委员会 · 索引公布日 2021-06-11，施行日 2021-06-11
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
-/

namespace LocalLaw.«海南省».«海口市».«海口市万绿园保护管理规定»

/- 原文
第二条　万绿园是本市开放性的公共休闲娱乐公园。其保护管理区域为：东至海口市体育馆及其备用地，西至玉兰路，南至滨海中路，北至海岸，占地面积为72.48809公顷。
市人民政府决定扩大万绿园管辖范围的，其保护管理区域包括实际增加的占地面积。
-/

/- 保护区域及扩大。保护区包括原范围和市政府决定扩大时实际新增的范围 -/
def withinParkProtectionArea (originalArea municipalExpansionDecision landActuallyAdded : Bool) : Bool :=
  originalArea || (municipalExpansionDecision && landActuallyAdded)

theorem withinParkProtectionAreaExamples : withinParkProtectionArea false true true = true ∧ withinParkProtectionArea false true false = false := by decide

example : withinParkProtectionArea false true true = true := by decide
example : withinParkProtectionArea false true false = false := by decide

end LocalLaw.«海南省».«海口市».«海口市万绿园保护管理规定»
