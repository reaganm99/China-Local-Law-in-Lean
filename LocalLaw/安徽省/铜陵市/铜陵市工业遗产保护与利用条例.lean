import Std

/- 《铜陵市工业遗产保护与利用条例》
铜陵市人民代表大会常务委员会 · 索引公布日 2017-09-29，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市工业遗产保护与利用条例»

/- 原文
第二十六条　不可移动的工业遗产转让、抵押的，经营管理人和使用人发生变化的，工业遗产所有权人应当报市人民政府文物行政主管部门备案。
-/

/- 不可移动工业遗产备案。发生转让、抵押或者条文所称经营管理人和使用人变化情形，所有权人应报市人民政府文物行政主管部门备案。 -/
def ownerMustFileWithMunicipalCulturalRelicsDepartment
    (immovableHeritage transferred mortgaged managementAndUseChanged : Bool) : Bool :=
  immovableHeritage && (transferred || mortgaged || managementAndUseChanged)

theorem mortgageTriggersOwnerFiling
    (immovableHeritage transferred mortgaged managementAndUseChanged : Bool)
    (immovable : immovableHeritage = true) (mortgage : mortgaged = true) :
    ownerMustFileWithMunicipalCulturalRelicsDepartment
      immovableHeritage transferred mortgaged managementAndUseChanged = true := by
  simp [ownerMustFileWithMunicipalCulturalRelicsDepartment, immovable, mortgage]

example : ownerMustFileWithMunicipalCulturalRelicsDepartment true false true false = true := by decide
example : ownerMustFileWithMunicipalCulturalRelicsDepartment false true true true = false := by decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市工业遗产保护与利用条例»
