import Std

/- 《哈尔滨市学生身心健康促进条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市学生身心健康促进条例»

/- 原文
第七条　学校和家庭共同担负促进学生身心健康的责任，互相配合引导学生思想道德素质、科学文化素质和身心健康素质协调发展，保障和促进学生健康成长。
-/

/- 学校与家庭共同责任。学校与家庭共同承担促进责任并相互配合，指导涵盖三类素质。 -/
inductive Dimension where
  | moral | scientificAndCultural | physicalAndMental
  deriving DecidableEq

def coordinatingParties (dimension : Dimension) : List String :=
  if dimension ∈ [Dimension.moral, .scientificAndCultural, .physicalAndMental] then
    ["学校", "家庭"]
  else []

theorem schoolAndFamilyGuideAllListedDimensions (dimension : Dimension) :
    coordinatingParties dimension = ["学校", "家庭"] := by
  cases dimension <;> decide

example : "家庭" ∈ coordinatingParties .moral := by decide
example : coordinatingParties .scientificAndCultural ≠ ["学校"] := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市学生身心健康促进条例»
