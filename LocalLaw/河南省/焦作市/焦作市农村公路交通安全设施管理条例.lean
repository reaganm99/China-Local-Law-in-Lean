import Std

/- 《焦作市农村公路交通安全设施管理条例》
焦作市人民代表大会常务委员会 · 索引公布日 2025-10-16，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市农村公路交通安全设施管理条例»

/- 原文
第五条　交通运输部门是农村公路交通安全设施建设管理工作的主管部门，其所属公路管理机构承担农村公路交通安全设施建设管理等具体工作。
公安、财政、自然资源和规划、生态环境、农业农村、应急管理等部门，按照各自职责做好农村公路交通安全设施建设管理相关工作。
-/

/- 农村公路交通安全设施建设管理的职责配置。交通运输部门主管，所属公路管理机构承担具体工作，其他有关部门按职责协作。 -/
inductive Authority where
  | transportDepartment | affiliatedRoadAgency | otherRelevantDepartment

inductive Responsibility where
  | lead | handleSpecificWork | supportWithinRemit
  deriving DecidableEq

def responsibility : Authority → Responsibility
  | .transportDepartment => .lead
  | .affiliatedRoadAgency => .handleSpecificWork
  | .otherRelevantDepartment => .supportWithinRemit

theorem roadAgencyHandlesSpecificWork :
    responsibility .affiliatedRoadAgency = .handleSpecificWork := rfl

example : responsibility .transportDepartment = .lead := rfl
example : responsibility .otherRelevantDepartment ≠ .lead := by decide

/- 原文
第十四条　农村公路交通安全设施建设和维护资金主要来源：
（一）地方各级人民政府安排的财政性资金；
（二）村民委员会通过“一事一议”等方式筹集的资金；
（三）公民、法人和其他组织捐助筹集的资金；
（四）通过其他方式筹集的资金。
-/

/- 建设和维护资金主要来源。列出地方政府财政性资金、村委会筹资、社会捐助及其他方式筹集的资金。 -/
inductive FundingSource where
  | localFiscalFunds | villageDeliberation | otherVillageCollection
  | donation | otherCollection

def sourceItem : FundingSource → Nat
  | .localFiscalFunds => 1
  | .villageDeliberation | .otherVillageCollection => 2
  | .donation => 3
  | .otherCollection => 4

theorem villageDeliberationIsSecondSource : sourceItem .villageDeliberation = 2 := rfl

example : sourceItem .otherCollection = 4 := rfl
example : sourceItem .donation ≠ 2 := by decide

end LocalLaw.«河南省».«焦作市».«焦作市农村公路交通安全设施管理条例»
