import Std

/- 《南京市动物重大疫病免疫条例》
南京市人民代表大会常务委员会 · 索引公布日 2007-12-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
-/

namespace LocalLaw.«江苏省».«南京市».«南京市动物重大疫病免疫条例»

/- 原文
第三十九条　本条例自2008年3月1日起施行。
-/

/- 施行日期。用年月日编码表示原文施行起点 -/
def commencementDate : Nat := 20080301

def hasCommenced (date : Nat) : Bool :=
  decide (commencementDate ≤ date)

theorem commencementBoundary :
    hasCommenced 20080229 = false ∧ hasCommenced 20080301 = true := by
  decide

example : hasCommenced 20080302 = true := by decide
example : hasCommenced 20071222 = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市动物重大疫病免疫条例»
