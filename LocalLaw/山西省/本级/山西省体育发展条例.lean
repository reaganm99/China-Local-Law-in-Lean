import Std

/- 《山西省体育发展条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-09-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
-/

namespace LocalLaw.«山西省».«本级».«山西省体育发展条例»

/- 原文
第三十八条　设区的市、县（市、区）人民政府和有关部门根据国民经济和社会发展规划、国土空间规划，规范和引导体育产业园区、体育运动类特色小镇、体育商业综合体等建设，促进体育产业集聚发展。
-/

/- 列举项目建设的规划依据。有关主体规范和引导列举项目建设，须以国民经济和社会发展规划、国土空间规划为依据 -/
def article38PlanningBasis (developmentPlan spatialPlan : Bool) : Prop :=
  developmentPlan = true ∧ spatialPlan = true

theorem article38_planning_basis (developmentPlan spatialPlan : Bool)
    (h : article38PlanningBasis developmentPlan spatialPlan) : spatialPlan = true :=
  h.2

example : article38PlanningBasis true true := ⟨rfl, rfl⟩
example : ¬ article38PlanningBasis true false := by
  intro h
  cases h.2

/- 原文
第五十二条　县级以上人民政府体育行政部门依法对本行政区域内的体育赛事、体育经营等活动进行监督管理。
县级以上人民政府教育、公安、文化和旅游、卫生健康、应急管理、市场监督管理等部门，按照各自职责做好体育赛事、体育经营、学校体育等活动的相关工作。
-/

/- 第一款体育赛事和体育经营的地域监督。对列举活动，监督主体为县级以上人民政府体育行政部门，且活动在其行政区域内；依法监督管理 -/
def article52Oversight (countyOrAbove sportsDepartment inJurisdiction listedActivity : Bool) : Prop :=
  countyOrAbove = true ∧ sportsDepartment = true ∧ inJurisdiction = true ∧ listedActivity = true

theorem article52_local_oversight (countyOrAbove sportsDepartment listedActivity : Bool) :
    ¬ article52Oversight countyOrAbove sportsDepartment false listedActivity := by
  intro h
  cases h.2.2.1

example : article52Oversight true true true true := ⟨rfl, rfl, rfl, rfl⟩
example : ¬ article52Oversight false true true true := by
  intro h
  cases h.1

end LocalLaw.«山西省».«本级».«山西省体育发展条例»
