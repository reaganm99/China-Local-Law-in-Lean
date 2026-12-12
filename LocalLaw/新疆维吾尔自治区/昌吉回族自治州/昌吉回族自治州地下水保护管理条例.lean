import Std

/- 《昌吉回族自治州地下水保护管理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2023-08-28，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州地下水保护管理条例»

/- 原文
第四条　州、县（市）人民政府应当将地下水保护和管理纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。
-/

/- 州、县（市）人民政府。地下水保护和管理应纳入本级国民经济和社会发展规划，所需经费应列入本级财政预算 -/
def groundwaterPlanningCompliance (inLocalPlan inLocalBudget : Bool) : Prop :=
  inLocalPlan = true ∧ inLocalBudget = true

theorem groundwaterBudgetRequired (inLocalPlan inLocalBudget : Bool)
    (h : groundwaterPlanningCompliance inLocalPlan inLocalBudget) :
    inLocalBudget = true :=
  h.2

example : groundwaterPlanningCompliance true true := by
  unfold groundwaterPlanningCompliance
  decide

example : ¬ groundwaterPlanningCompliance true false := by
  unfold groundwaterPlanningCompliance
  decide

/- 原文
第十一条　县（市）人民政府水行政主管部门应当根据自治区地下水取水总量控制指标、地下水水位控制指标以及地下水需求量和用水结构，制定本行政区域内年度用水总量控制方案和地下水水位控制目标，经本级人民政府批准并报上一级人民政府水行政主管部门备案后组织实施。
-/

/- 县（市）年度用水总量控制方案和地下水水位控制目标的实施前程序。实施前须经本级人民政府批准并向上一级人民政府水行政主管部门备案 -/
def waterControlProcedureComplete (localApproval filedWithSuperiorWaterAuthority : Bool) : Prop :=
  localApproval = true ∧ filedWithSuperiorWaterAuthority = true

theorem approvedAndFiledBeforeImplementation (approval filing : Bool)
    (h : waterControlProcedureComplete approval filing) :
    approval = true ∧ filing = true :=
  h

example : waterControlProcedureComplete true true := by
  unfold waterControlProcedureComplete
  decide

example : ¬ waterControlProcedureComplete true false := by
  unfold waterControlProcedureComplete
  decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州地下水保护管理条例»
