import Std

/- 《山西省节约能源条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-09-22，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
-/

namespace LocalLaw.«山西省».«本级».«山西省节约能源条例»

/- 原文
第五条　县级以上人民政府管理节能工作的部门（以下简称节能主管部门）负责本行政区域内节能监督管理工作。
县级以上人民政府有关部门在各自职责范围内负责节能监督管理工作，并接受同级节能主管部门的指导。
-/

/- 同级节能主管部门指导和有关部门职责。县级以上人民政府有关部门在各自职责内开展节能监督管理，并接受同级节能主管部门指导 -/
def supervisionWithGuidance (countyOrAbove relevantDepartment withinDuties : Bool) : Bool :=
  countyOrAbove && relevantDepartment && withinDuties

theorem outsideAssignedDuties (countyOrAbove relevantDepartment : Bool) :
    supervisionWithGuidance countyOrAbove relevantDepartment false = false := by
  cases countyOrAbove <;> cases relevantDepartment <;> rfl

example : supervisionWithGuidance true true true = true := by decide
example : supervisionWithGuidance false true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省节约能源条例»
