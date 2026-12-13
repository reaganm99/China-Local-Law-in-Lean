import Std

/- 《福州市蔬菜基地保护条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286093da1fb4
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
-/

namespace LocalLaw.«福建省».«福州市».«福州市蔬菜基地保护条例»

/- 原文
第三十一条　  县(市)人民政府可参照本条例划定本级蔬菜基地，予以保护。
-/

/- 县市政府划定蔬菜基地。县市政府可参照条例划定本级蔬菜基地予以保护 -/
def countyVegetableBaseDesignation (countyOrCountyLevelCityGovernment vegetableBaseOfSameLevel followsRegulationByReference : Bool) : Bool :=
  countyOrCountyLevelCityGovernment && vegetableBaseOfSameLevel && followsRegulationByReference

theorem countyVegetableBaseDesignationBoundary :
    countyVegetableBaseDesignation true true true = true ∧ countyVegetableBaseDesignation true true false = false := by decide

example : countyVegetableBaseDesignation true true true = true := by decide
example : countyVegetableBaseDesignation true true false = false := by decide

end LocalLaw.«福建省».«福州市».«福州市蔬菜基地保护条例»
