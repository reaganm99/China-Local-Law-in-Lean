import Std

/- 《山西省万家寨引黄工程保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-09-30
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
-/

namespace LocalLaw.«山西省».«本级».«山西省万家寨引黄工程保护条例»

/- 原文
第十条　万家寨水库、各级泵站、头马营出水口等具有文化价值的水利工程，应当按照其原有的功能、建筑特点和风貌进行管理和保护。
-/

/- 具有文化价值的水利工程。管理和保护同时按照原有功能、建筑特点和风貌 -/
def heritageProtectionBasis (originalFunction architecturalFeatures originalAppearance : Bool) : Bool :=
  originalFunction && architecturalFeatures && originalAppearance

theorem heritageProtectionRequirements (f a s : Bool) :
    heritageProtectionBasis f a s = true ↔ f = true ∧ a = true ∧ s = true := by
  simp [heritageProtectionBasis, and_assoc]

example : heritageProtectionBasis true true true = true := by decide
example : heritageProtectionBasis true true false = false := by decide

/- 原文
第十二条　在引黄工程保护范围内，沿线群众可以从事农业生产等活动，但不得影响工程设施的安全及水质。
-/

/- 引黄工程保护范围内沿线群众的农业生产。农业生产须同时满足不影响工程设施安全和不影响水质 -/
def agricultureSafeguards (affectsFacilitySafety affectsWaterQuality : Bool) : Bool :=
  !affectsFacilitySafety && !affectsWaterQuality

theorem agricultureRequiresBothSafeguards (safety water : Bool) :
    agricultureSafeguards safety water = true ↔ safety = false ∧ water = false := by
  cases safety <;> cases water <;> decide

example : agricultureSafeguards false false = true := by decide
example : agricultureSafeguards true false = false := by decide
example : agricultureSafeguards false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省万家寨引黄工程保护条例»
