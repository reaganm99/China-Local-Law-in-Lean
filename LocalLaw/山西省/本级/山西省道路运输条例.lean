import Std

/- 《山西省道路运输条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-07-29，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
-/

namespace LocalLaw.«山西省».«本级».«山西省道路运输条例»

/- 原文
第六条　县级以上人民政府交通运输主管部门（以下简称交通运输主管部门）负责本行政区域的道路运输管理工作。
县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、文化和旅游、应急管理、市场监督管理、行政审批服务管理等部门，按照各自职责，做好道路运输管理的相关工作。
-/

/- 道路运输管理职责分工。县级以上交通运输主管部门负责本行政区域管理，条文所列其他部门依各自职责参与 -/
inductive TransportManagementDepartment where
  | transportAuthority | otherListedDepartment | unlistedDepartment

inductive ManagementRole where
  | generalAdministration | relatedDuties | outsideRule
  deriving DecidableEq

def roadTransportManagementRole
    (department : TransportManagementDepartment)
    (countyLevelOrAbove withinJurisdiction : Bool) : ManagementRole :=
  if countyLevelOrAbove && withinJurisdiction then
    match department with
    | .transportAuthority => .generalAdministration
    | .otherListedDepartment => .relatedDuties
    | .unlistedDepartment => .outsideRule
  else .outsideRule

theorem countyLevelDepartmentsHaveDistinctRoles :
    roadTransportManagementRole .transportAuthority true true = .generalAdministration ∧
    roadTransportManagementRole .otherListedDepartment true true = .relatedDuties := by decide

example : roadTransportManagementRole .otherListedDepartment true true = .relatedDuties := by decide
example : roadTransportManagementRole .transportAuthority true false = .outsideRule := by decide
example : roadTransportManagementRole .transportAuthority false true = .outsideRule := by decide

/- 原文
第四十五条　设区的市、县（市、区）人民政府负责道路运输经营许可、备案的部门，应当将许可、备案的情况实时推送同级交通运输主管部门。
-/

/- 道路运输经营许可和备案的通报。设区的市、县级人民政府相应职能部门应将有关许可、备案实时推送同级交通运输主管部门 -/
inductive ReportingLevel where
  | cityWithDistricts | countyLevel | other

inductive TransportRecord where
  | businessPermit | businessFiling | other

def eligibleReportingLevel : ReportingLevel → Bool
  | .cityWithDistricts | .countyLevel => true
  | .other => false

def coveredTransportRecord : TransportRecord → Bool
  | .businessPermit | .businessFiling => true
  | .other => false

def mustPushToPeerTransportAuthorityInRealTime (level : ReportingLevel)
    (responsibleDepartment : Bool) (record : TransportRecord) : Bool :=
  eligibleReportingLevel level && responsibleDepartment && coveredTransportRecord record

theorem cityDepartmentMustPushBothKindsOfRecord :
    mustPushToPeerTransportAuthorityInRealTime .cityWithDistricts true .businessPermit = true ∧
    mustPushToPeerTransportAuthorityInRealTime .cityWithDistricts true .businessFiling = true := by
  decide

example : mustPushToPeerTransportAuthorityInRealTime .countyLevel true .businessFiling = true := by decide
example : mustPushToPeerTransportAuthorityInRealTime .countyLevel false .businessFiling = false := by decide
example : mustPushToPeerTransportAuthorityInRealTime .other true .businessPermit = false := by decide

end LocalLaw.«山西省».«本级».«山西省道路运输条例»
