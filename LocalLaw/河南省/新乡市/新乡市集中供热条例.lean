import Std

/- 《新乡市集中供热条例》
新乡市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市集中供热条例»

/- 原文
第五条　市城市管理部门是集中供热主管部门，负责本市集中供热监督管理工作；县（市）、区人民政府确定的集中供热主管部门负责本行政区域内的集中供热监督管理工作。
发展改革、公安、民政、财政、自然资源和规划、生态环境、住房城乡建设、应急管理、市场监管等部门，按照各自职责做好集中供热管理工作。
-/

/- 集中供热监督管理和部门分工。市城市管理部门负责本市集中供热监督管理；县（市）、区政府确定的主管部门负责本行政区域监督管理，相关部门按各自职责承担管理。 -/
inductive HeatingJurisdiction where
  | municipality
  | countyOrDistrict
  deriving DecidableEq

inductive HeatingOffice where
  | municipalUrbanManagement
  | localHeatingOffice (designatedByLocalGovernment : Bool)
  | supportingDepartment

def supervisesHeating : HeatingOffice → HeatingJurisdiction → Bool
  | .municipalUrbanManagement, .municipality => true
  | .localHeatingOffice designated, .countyOrDistrict => designated
  | _, _ => false

def carriesHeatingManagementDuty (office : HeatingOffice) (withinAssignedDuties : Bool) : Bool :=
  match office with
  | .supportingDepartment => withinAssignedDuties
  | _ => false

theorem localSupervisorMustBeDesignated (designated : Bool)
    (h : supervisesHeating (.localHeatingOffice designated) .countyOrDistrict = true) :
    designated = true := h

example : supervisesHeating .municipalUrbanManagement .municipality = true := by decide
example : supervisesHeating (.localHeatingOffice false) .countyOrDistrict = false := by decide
example : carriesHeatingManagementDuty .supportingDepartment true = true := by decide

/- 原文
第四十二条　新乡高新技术产业开发区、新乡经济技术开发区和新乡市平原城乡一体化示范区管理委员会，根据新乡市人民政府授权，依照本条例做好辖区内集中供热管理工作。
-/

/- 三个开发区和示范区管理委员会。管理委员会根据市政府授权，依本条例在各自辖区管理集中供热。 -/
inductive HeatingDistrict where
  | highTech
  | economicDevelopment
  | pingyuanDemonstration
  deriving DecidableEq

def districtHeatingAuthority (committee territory : HeatingDistrict)
    (municipalAuthorization followsOrdinance : Bool) : Bool :=
  decide (committee = territory) && municipalAuthorization && followsOrdinance

theorem heatingAuthorityIsTerritorial (committee territory : HeatingDistrict)
    (h : committee ≠ territory) (authorization compliant : Bool) :
    districtHeatingAuthority committee territory authorization compliant = false := by
  simp [districtHeatingAuthority, h]

example : districtHeatingAuthority .highTech .highTech true true = true := by decide
example : districtHeatingAuthority .economicDevelopment .economicDevelopment false true = false :=
  by decide
example : districtHeatingAuthority .highTech .pingyuanDemonstration true true = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市集中供热条例»
