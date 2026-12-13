import Std

/- 《内蒙古自治区电信设施建设和保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2017-07-22，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区电信设施建设和保护条例»

/- 原文
第十二条　从事电信设施建设的单位，应当依法在相应资质等级范围内从事勘察、设计、施工、监理等电信设施建设活动。
-/

/- 建设单位的活动范围。从事勘察、设计、施工、监理等电信设施建设活动的单位须在相应资质等级范围内依法从事活动 -/
inductive ConstructionActivity where
  | survey
  | design
  | construction
  | supervision

def qualificationScopeSatisfied (isConstructionEntity : Bool)
    (withinQualification : ConstructionActivity → Bool) (activity : ConstructionActivity) : Bool :=
  !isConstructionEntity || withinQualification activity

theorem qualificationScopeRequired (withinQualification : ConstructionActivity → Bool)
    (activity : ConstructionActivity) (outside : withinQualification activity = false) :
    qualificationScopeSatisfied true withinQualification activity = false := by
  simp [qualificationScopeSatisfied, outside]

example : qualificationScopeSatisfied true (fun _ => true) .survey = true := by decide
example : qualificationScopeSatisfied true (fun _ => false) .supervision = false := by decide

/- 原文
第十六条　公共机构办公场所、政府投资建设项目的公共区域，其管理人应当无偿为电信设施建设提供必要的场地和接入的便利条件。
-/

/- 场地和接入义务。公共机构办公场所或者政府投资建设项目公共区域的管理人须无偿提供必要场地和接入便利 -/
def siteManagerDuties (publicOffice publicAreaOfGovernmentProject free site accessConvenience : Bool) : Bool :=
  !(publicOffice || publicAreaOfGovernmentProject) || (free && site && accessConvenience)

theorem accessConvenienceRequired (publicOffice publicAreaOfGovernmentProject : Bool)
    (covered : (publicOffice || publicAreaOfGovernmentProject) = true) :
    siteManagerDuties publicOffice publicAreaOfGovernmentProject true true false = false := by
  simp [siteManagerDuties, covered]

example : siteManagerDuties true false true true true = true := by decide
example : siteManagerDuties false true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区电信设施建设和保护条例»
