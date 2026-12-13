import Std

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2023-07-28，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市碣石山葡萄酒产区保护条例»

/- 原文
第二条　本条例适用于碣石山葡萄酒产区保护、葡萄酒产业发展及相关管理活动。
本条例所称碣石山葡萄酒产区（以下简称产区）是指昌黎县、卢龙县、抚宁区行政区域，与国家地理标志产品昌黎葡萄酒原产地域保护范围一致。
-/

/- 第一款及第二款地域列举。地域在列举的三个行政区域之一且活动属于产区保护、产业发展或相关管理时纳入范围。 -/
inductive WineArea where
  | changli | lulong | funing | other
  deriving DecidableEq

inductive WineActivity where
  | areaProtection | industryDevelopment | relatedManagement | other
  deriving DecidableEq

def wineRegulationScope (area : WineArea) (activity : WineActivity) : Prop :=
  (area = .changli ∨ area = .lulong ∨ area = .funing) ∧
    (activity = .areaProtection ∨ activity = .industryDevelopment ∨
      activity = .relatedManagement)

theorem scope_requires_area_and_activity {area activity}
    (h : wineRegulationScope area activity) :
    area ≠ .other ∧ activity ≠ .other := by
  constructor
  · rcases h.1 with rfl | rfl | rfl <;> decide
  · rcases h.2 with rfl | rfl | rfl <;> decide

example : wineRegulationScope .funing .relatedManagement :=
  ⟨Or.inr (Or.inr rfl), Or.inr (Or.inr rfl)⟩

example : ¬ wineRegulationScope .other .industryDevelopment :=
  fun h => (scope_requires_area_and_activity h).1 rfl

/- 原文
第五条　市工业和信息化行政主管部门是产区保护的主管部门，负责协调产区保护、产业发展和产业服务工作。县（区）葡萄酒产业主管部门由县（区）人民政府确定，负责本行政区域内的产区保护、产业发展和产业服务的具体工作。
市、县（区）农业农村行政主管部门负责产区土壤质量、化肥使用、病虫害防治、酿酒葡萄种苗质量等的指导、监测和监督管理工作。
市、县（区）市场监督管理行政主管部门负责产区内的葡萄酒产品质量安全、知识产权保护等监督管理工作。
市、县（区）发展和改革、外事和商务、人力资源和社会保障、自然资源和规划、旅游和文化广电、科学技术、生态环境、应急管理、教育等行政主管部门应当按照各自法定职责，做好产区保护和产业发展相关监督管理工作。
-/

/- 第一款的市、县（区）分工。市工信主管部门负责协调；由县（区）政府确定的葡萄酒产业主管部门负责本辖区具体工作。 -/
inductive WineWorkAssignment where
  | municipalCoordination | countyImplementation
  deriving DecidableEq

def wineWorkAssigned (assignment : WineWorkAssignment)
    (designatedByCounty withinCounty : Prop) : Prop :=
  match assignment with
  | .municipalCoordination => True
  | .countyImplementation => designatedByCounty ∧ withinCounty

theorem county_work_requires_local_designation {designated within : Prop}
    (h : wineWorkAssigned .countyImplementation designated within) :
    designated ∧ within := by
  exact ⟨h.1, h.2⟩

example : wineWorkAssigned .countyImplementation True True :=
  ⟨trivial, trivial⟩

example : ¬ wineWorkAssigned .countyImplementation True False :=
  fun h => (county_work_requires_local_designation h).2

example : ¬ wineWorkAssigned .countyImplementation False True :=
  fun h => (county_work_requires_local_designation h).1

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市碣石山葡萄酒产区保护条例»
