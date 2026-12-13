import Std

/- 《咸宁市地热资源保护条例》
咸宁市人民代表大会常务委员会 · 索引公布日 2016-12-28
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
-/

namespace LocalLaw.«湖北省».«咸宁市».«咸宁市地热资源保护条例»

/- 原文
第四条　地热资源属于国家所有，不因其所依附的土地所有权或者使用权的不同而改变，任何单位和个人不得侵占和破坏。
-/

/- 资源归属。地热资源属于国家，资源所依附土地的所有权或使用权不改变其归属。 -/
inductive Holder4 where
  | state | other
  deriving DecidableEq
def geothermalOwner (_landOwner _landUser : Holder4) : Holder4 := .state
theorem land_rights_do_not_change_resource_ownership (owner user : Holder4) : geothermalOwner owner user = .state := rfl
example : geothermalOwner .other .state = .state := by decide
example : geothermalOwner .state .other ≠ .other := by decide

end LocalLaw.«湖北省».«咸宁市».«咸宁市地热资源保护条例»
