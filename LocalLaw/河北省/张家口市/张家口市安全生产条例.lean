import Std

/- 《张家口市安全生产条例》
张家口市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市安全生产条例»

/- 原文
第二条　在本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产及其监督管理，适用本条例。
有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，适用其规定。
-/

/- 地方条例一般适用范围。在本市从事生产经营活动且相关法律法规无特别规定时，适用本条例的一般规则 -/
def localGeneralApplication (inCity businessActivity specialProvision : Bool) : Bool :=
  inCity && businessActivity && !specialProvision

theorem specialProvisionDisplacesGeneralApplication (inCity businessActivity : Bool) :
    localGeneralApplication inCity businessActivity true = false := by
  cases inCity <;> cases businessActivity <;> decide

example : localGeneralApplication true true false = true := by decide
example : localGeneralApplication false true false = false := by decide

/- 原文
第三十条　市、县级人民政府物业管理相关部门、乡镇人民政府、街道办事处和村民委员会、居民委员会，应当在职责范围内加强对物业服务人安全管理的日常指导和监督，规范其安全管理行为，督促落实安全管理主体责任。
-/

/- 物业服务行政指导与监督。列举的部门、基层政府和组织在各自职责范围内履行日常指导和监督职责 -/
inductive PropertyGuidanceActor where
  | municipalDepartment | countyDepartment | townshipGovernment | subdistrictOffice
  | villageCommittee | residentsCommittee | other
  deriving DecidableEq

def propertyGuidanceAndOversightDue (actor : PropertyGuidanceActor)
    (withinRemit : Bool) : Bool :=
  (actor != .other) && withinRemit

theorem noGuidanceOutsideRemit (actor : PropertyGuidanceActor) :
    propertyGuidanceAndOversightDue actor false = false := by
  cases actor <;> decide

example : propertyGuidanceAndOversightDue .countyDepartment true = true := by decide
example : propertyGuidanceAndOversightDue .other true = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市安全生产条例»
