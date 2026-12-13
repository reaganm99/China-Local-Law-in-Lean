import Std

/- 《广州市国土空间规划条例》
广州市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
-/

namespace LocalLaw.«广东省».«广州市».«广州市国土空间规划条例»

/- 原文
第二十五条　国土空间设计包含城市设计、乡村设计，纳入相应层级的国土空间规划管理。
-/

/- 空间设计的规划管理。城乡设计列入对应层级国土空间规划管理。 -/
def spatialDesignAdministration (urbanOrRuralSpatialDesign includedAtCorrespondingPlanningLevel : Bool) : Bool :=
  !(urbanOrRuralSpatialDesign) || (includedAtCorrespondingPlanningLevel)
theorem spatialDesignAdministrationRequired (includedAtCorrespondingPlanningLevel : Bool) :
    spatialDesignAdministration true includedAtCorrespondingPlanningLevel = true ↔ includedAtCorrespondingPlanningLevel = true := by
  simp [spatialDesignAdministration]
example : spatialDesignAdministration true true = true := by decide
example : spatialDesignAdministration true false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市国土空间规划条例»
