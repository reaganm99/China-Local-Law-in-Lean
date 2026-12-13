import Std

/- 《白城市门前责任区管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2023-08-07，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
-/

namespace LocalLaw.«吉林省».«白城市».«白城市门前责任区管理条例»

/- 原文
第五条　市、县（市、区）人民政府，各开发区（园区）管委会负责本辖区门前责任区管理相关工作的组织领导。各县（市、区）、开发区（园区）城市管理主管部门做好辖区门前责任区管理工作，定期对责任人落实门前责任区管理情况监督检查。
-/

/- 第五条定期监督检查。县（市、区）和开发区（园区）城市管理主管部门须定期监督检查本辖区责任人落实门前责任区管理的情况。 -/
inductive FrontageBody where
  | municipalGovernment
  | countyGovernment
  | parkCommittee
  | countyCityManagement
  | parkCityManagement

def regularlyChecksFrontageImplementation (body : FrontageBody) (inJurisdiction responsiblePerson : Bool) :
    Bool :=
  match body with
  | .countyCityManagement | .parkCityManagement => inJurisdiction && responsiblePerson
  | _ => false

theorem localCityManagementChecksImplementation (body : FrontageBody) (responsiblePerson : Bool) :
    regularlyChecksFrontageImplementation body true responsiblePerson = true ↔
      (body = .countyCityManagement ∨ body = .parkCityManagement) ∧ responsiblePerson = true := by
  cases body <;> simp [regularlyChecksFrontageImplementation]

example : regularlyChecksFrontageImplementation .parkCityManagement true true = true := by decide
example : regularlyChecksFrontageImplementation .countyCityManagement false true = false := by decide
example : regularlyChecksFrontageImplementation .parkCommittee true true = false := by decide

end LocalLaw.«吉林省».«白城市».«白城市门前责任区管理条例»
