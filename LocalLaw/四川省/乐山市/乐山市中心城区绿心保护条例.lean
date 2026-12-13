import Std

/- 《乐山市中心城区绿心保护条例》
乐山市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
-/

namespace LocalLaw.«四川省».«乐山市».«乐山市中心城区绿心保护条例»

/- 原文
第六条　绿心保护所需经费列入市、市中区人民政府同级财政预算。
-/

/- 财政预算。绿心经费列入市人民政府、市中区人民政府各自同级财政预算。 -/
def greenHeartBudgetRule (municipalBudgetIncludes : Bool) (districtBudgetIncludes : Bool) : Bool :=
  municipalBudgetIncludes && districtBudgetIncludes

theorem greenHeartBudget (municipalBudgetIncludes : Bool) (districtBudgetIncludes : Bool) :
    greenHeartBudgetRule municipalBudgetIncludes districtBudgetIncludes = true ↔ municipalBudgetIncludes = true ∧ districtBudgetIncludes = true := by
  cases municipalBudgetIncludes <;> cases districtBudgetIncludes <;> decide

example : greenHeartBudgetRule true true = true := by decide
example : greenHeartBudgetRule true false = false := by decide

/- 原文
第十六条　农业、林业行政主管部门应当会同绿心管理机构维护绿心范围内生物多样性和特有性，加强外来物种和转基因物种监控和管理，防止外来物种的入侵。
-/

/- 绿心保护的会同职责。仅核对绿心范围内维护生物多样性和特有性这一事项的协作主体。农业、林业行政主管部门均须会同绿心管理机构。具体履职措施另核。 -/
def greenHeartJointDuty (agriculture forestry withParkAuthority : Bool) : Bool :=
  agriculture && forestry && withParkAuthority

theorem greenHeartJointDutyAll (a f m : Bool) :
    greenHeartJointDuty a f m = true ↔ a = true ∧ f = true ∧ m = true := by
  cases a <;> cases f <;> cases m <;> decide

example : greenHeartJointDuty true true true = true := rfl
example : greenHeartJointDuty true true false = false := rfl
example : greenHeartJointDuty false true true = false := rfl

end LocalLaw.«四川省».«乐山市».«乐山市中心城区绿心保护条例»
