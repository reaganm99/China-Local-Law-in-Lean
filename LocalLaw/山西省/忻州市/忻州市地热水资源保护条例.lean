import Std

/- 《忻州市地热水资源保护条例》
忻州市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市地热水资源保护条例»

/- 原文
第四条　地热水资源属于国家所有，不因其所依附的土地所有权和使用权的不同而改变。
-/

/- 地热水资源所有权。以土地所有权人和使用权人为独立参数，地热水所有权统一归国家 -/
inductive RightHolder where
  | state
  | other (holderId : Nat)
  deriving DecidableEq

def geothermalOwner (_landOwner _landUser : RightHolder) : RightHolder := .state

theorem ownership_invariant_under_land_rights_changes
    (owner user newOwner newUser : RightHolder) :
    geothermalOwner owner user = geothermalOwner newOwner newUser ∧
      geothermalOwner newOwner newUser = .state := by
  exact ⟨rfl, rfl⟩

example : geothermalOwner (.other 1) (.other 2) = .state := by decide
example : geothermalOwner (.other 1) (.other 2) ≠ .other 1 := by decide

end LocalLaw.«山西省».«忻州市».«忻州市地热水资源保护条例»
