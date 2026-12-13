import Std

/- 《辽宁省渔港管理条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285da7551ce1
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省渔港管理条例»

/- 原文
第三条　县（含县级市、区，下同）以上人民政府的渔业行政主管部门是管理本行政区域内渔港的主管机关，其渔港监督机构依照国家法律、法规和本条例的规定，对渔港实施监督管理和港务管理。
-/

/- 渔港主管机关。本行政区域内县级以上人民政府渔业行政主管部门为渔港主管机关 -/
def hasFishingPortJurisdiction
    (countyLevelOrHigher fisheryDepartment withinAdministrativeArea : Bool) : Bool :=
  countyLevelOrHigher && fisheryDepartment && withinAdministrativeArea

theorem countyFisheryDepartmentHasLocalJurisdiction :
    hasFishingPortJurisdiction true true true = true := by decide

example : hasFishingPortJurisdiction true true false = false := by decide
example : hasFishingPortJurisdiction true true true = true := by decide

/- 原文
第十二条　外国籍船舶及香港特别行政区和澳门、台湾等地区的船舶进出渔港，除进行联检外，还必须接受当地渔港监督机构的管理，并缴纳规定费用。
-/

/- 特定船舶进出渔港。条文所列船舶进出渔港时须联检、接受当地渔港监督机构管理并缴纳规定费用 -/
def portCallMeetsArticle12
    (isListedVessel entersOrLeaves jointInspection acceptsLocalManagement paysFees : Bool) : Bool :=
  !(isListedVessel && entersOrLeaves) ||
    (jointInspection && acceptsLocalManagement && paysFees)

theorem jointInspectionDoesNotSuffice :
    portCallMeetsArticle12 true true true false true = false ∧
    portCallMeetsArticle12 true true true true false = false := by decide

example : portCallMeetsArticle12 true true true true true = true := by decide
example : portCallMeetsArticle12 true true false true true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省渔港管理条例»
