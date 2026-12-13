import Std

/- 《内蒙古自治区文物保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区文物保护条例»

/- 原文
第六条　旗县级以上人民政府文物行政部门对本行政区域内的文物保护实施监督管理。
旗县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、文化和旅游、退役军人事务、应急管理、市场监督管理、林业草原、宗教事务以及消防救援、气象等部门和机构，在各自职责范围内做好文物保护相关工作。
-/

/- 文物保护监督管理。建模旗县级以上人民政府文物行政部门在本行政区域内的监督管理 -/
def supervisesProtection (countyOrAbove culturalRelicsDepartment withinTerritory : Bool) : Bool :=
  countyOrAbove && culturalRelicsDepartment && withinTerritory

theorem outsideTerritoryExcludesSupervision (countyOrAbove culturalRelicsDepartment : Bool) :
    supervisesProtection countyOrAbove culturalRelicsDepartment false = false := by
  simp [supervisesProtection]

example : supervisesProtection true true true = true := by decide
example : supervisesProtection true false true = false := by decide

/- 原文
第十四条　不可移动文物分为文物保护单位和未核定公布为文物保护单位的不可移动文物（以下称未定级不可移动文物）。
文物保护单位分为全国重点文物保护单位、自治区级文物保护单位、盟市级文物保护单位和旗县级文物保护单位。
-/

/- 不可移动文物分级。以四种保护单位级别和未定级作为档案分类，有限类型值表示已核定公布的级别 -/
inductive ProtectionUnitLevel where
  | nationalKey | autonomousRegion | prefecture | bannerCounty
  deriving DecidableEq

def isProtectionUnit : Option ProtectionUnitLevel → Bool
  | some _ => true
  | none => false

theorem countyUnitIsNotUnrated :
    isProtectionUnit (some .bannerCounty) ≠ isProtectionUnit none := by decide

example : isProtectionUnit (some .autonomousRegion) = true := by decide
example : isProtectionUnit none = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区文物保护条例»
