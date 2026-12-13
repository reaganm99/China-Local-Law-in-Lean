import Std

/- 《福州市全日制民办教育若干规定》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612805e9da4798
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
-/

namespace LocalLaw.«福建省».«福州市».«福州市全日制民办教育若干规定»

/- 原文
第九条　民办学校的具体办学条件和设置标准由市人民政府参照同级同类公办学校的条件和标准规定。
-/

/- 民办学校具体办学条件和设置标准的制定。制定主体为市人民政府，参照同级同类公办学校的条件与标准 -/
def usesPrescribedReference (setByMunicipalGovernment publicReference
    sameLevel sameCategory : Bool) : Bool :=
  setByMunicipalGovernment && publicReference && sameLevel && sameCategory

theorem bothComparabilityRequirementsNeeded (setByMunicipalGovernment publicReference
    sameLevel sameCategory : Bool)
    (complies : usesPrescribedReference setByMunicipalGovernment publicReference
      sameLevel sameCategory = true) : sameLevel = true ∧ sameCategory = true := by
  simp [usesPrescribedReference, Bool.and_eq_true] at complies
  exact ⟨complies.1.2, complies.2⟩

example : usesPrescribedReference true true true true = true := rfl
example : usesPrescribedReference true true true false = false := rfl
example : usesPrescribedReference false true true true = false := rfl

end LocalLaw.«福建省».«福州市».«福州市全日制民办教育若干规定»
