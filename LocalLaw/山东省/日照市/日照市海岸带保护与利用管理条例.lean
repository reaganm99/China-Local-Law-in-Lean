import Std

/- 《日照市海岸带保护与利用管理条例》
日照市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
-/

namespace LocalLaw.«山东省».«日照市».«日照市海岸带保护与利用管理条例»

/- 原文
第十六条　在海岸带范围内，除严格保护区域和限制开发区域以外的区域，划为优化利用区域。
-/

/- 海岸带内优化利用区域的划分。海岸带内且不属于严格保护区域或者限制开发区域的区域，划为优化利用区域。 -/
def classifiesAsOptimizedUse (inCoastalZone strictlyProtected restrictedDevelopment : Bool) : Bool :=
  inCoastalZone && !(strictlyProtected || restrictedDevelopment)

theorem protected_or_restricted_excludes_optimized_use (strictlyProtected restrictedDevelopment : Bool)
    (excluded : strictlyProtected || restrictedDevelopment = true) :
    classifiesAsOptimizedUse true strictlyProtected restrictedDevelopment = false := by
  cases strictlyProtected <;> cases restrictedDevelopment <;> simp_all [classifiesAsOptimizedUse]

example : classifiesAsOptimizedUse true false false = true := by decide
example : classifiesAsOptimizedUse true true false = false := by decide
example : classifiesAsOptimizedUse false false false = false := by decide

end LocalLaw.«山东省».«日照市».«日照市海岸带保护与利用管理条例»
