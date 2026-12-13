import Std

/- 《潍坊市海岸带保护条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市海岸带保护条例»

/- 原文
第十八条　在海岸带范围内，除严格保护区域和限制开发区域外，划为优化利用区域。
-/

/- 海岸带内优化利用区域划分。海岸带内并且不属于严格保护或限制开发区域的，划为优化利用区域 -/
def isOptimizedUseArea (inCoastalZone strictlyProtected restrictedDevelopment : Bool) : Bool :=
  inCoastalZone && !strictlyProtected && !restrictedDevelopment

theorem unprotectedCoastalAreaQualifies :
    isOptimizedUseArea true false false = true := by decide

example : isOptimizedUseArea true false true = false := by decide
example : isOptimizedUseArea false false false = false := by decide
example : isOptimizedUseArea true true false = false := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市海岸带保护条例»
