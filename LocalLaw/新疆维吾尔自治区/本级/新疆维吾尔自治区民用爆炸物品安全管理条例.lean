import Std

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-10-04，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区民用爆炸物品安全管理条例»

/- 原文
第三条　县级以上人民政府应当加强对民用爆炸物品安全管理工作的领导，组织、督促有关部门落实民用爆炸物品安全监督管理工作。
-/

/- 县级以上人民政府职责。县级以上人民政府应加强领导，并组织、督促有关部门落实管理职责。 -/
def governmentDutiesMet (countyOrAbove leading organizing supervising : Bool) : Bool :=
  !countyOrAbove || (leading && organizing && supervising)

theorem organizationDoesNotDischargeSupervision :
    governmentDutiesMet true true true false = false := by decide

example : governmentDutiesMet true true true true = true := by decide
example : governmentDutiesMet true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区民用爆炸物品安全管理条例»
