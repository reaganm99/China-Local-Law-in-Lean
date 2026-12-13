import Std

/- 《防城港市海岸带保护条例》
防城港市人民代表大会常务委员会 · 索引公布日 2019-12-05，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市海岸带保护条例»

/- 原文
第十二条　海岸带范围内未列入严格保护区域和限制开发区域的其他区域划定为优化利用区域。
-/

/- 海岸带的优化利用区域划定。位于海岸带且未列入严格保护区域或限制开发区域的，划为优化利用区域。 -/
def shouldDesignateOptimizedUse (inCoastalZone strictlyProtected developmentRestricted : Bool) : Bool :=
  inCoastalZone && !strictlyProtected && !developmentRestricted

theorem excludedAreaIsNotOptimized (coastal strictlyProtected restricted : Bool)
    (excluded : strictlyProtected = true ∨ restricted = true) :
    shouldDesignateOptimizedUse coastal strictlyProtected restricted = false := by
  rcases excluded with h | h <;>
    cases coastal <;> simp [shouldDesignateOptimizedUse, h]

example : shouldDesignateOptimizedUse true false false = true := by decide
example : shouldDesignateOptimizedUse true false true = false := by decide
example : shouldDesignateOptimizedUse false false false = false := by decide

/- 原文
第二十三条　任何单位和个人不得损毁海岸带范围内的沿海防护林，不得非法改变林地用途。
-/

/- 海岸带沿海防护林及林地用途。单位和个人在海岸带范围内损毁沿海防护林或非法改变林地用途，触犯本条禁止规定。 -/
def breachesCoastalForestProhibitions
    (inCoastalZone damagesCoastalShelterForest illegallyChangesForestLandUse : Bool) : Bool :=
  inCoastalZone && (damagesCoastalShelterForest || illegallyChangesForestLandUse)

theorem eitherProhibitedActSuffices (damage illegalChange : Bool)
    (act : damage = true ∨ illegalChange = true) :
    breachesCoastalForestProhibitions true damage illegalChange = true := by
  rcases act with h | h <;> simp [breachesCoastalForestProhibitions, h]

example : breachesCoastalForestProhibitions true true false = true := by decide
example : breachesCoastalForestProhibitions true false true = true := by decide
example : breachesCoastalForestProhibitions true false false = false := by decide
example : breachesCoastalForestProhibitions false true false = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市海岸带保护条例»
