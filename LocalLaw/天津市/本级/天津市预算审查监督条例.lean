import Std

/- 《天津市预算审查监督条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-11-21，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
-/

namespace LocalLaw.«天津市».«天津市预算审查监督条例»

/- 原文
第三十七条　市、区人民代表大会及其常务委员会，乡镇人民代表大会，在作出批准预算、预算调整、决算的决议之日起二十日内，应当向社会公开相关的决议。
经市、区人民代表大会及其常务委员会批准的预算、预算调整、决算、预算执行情况的报告及报表，应当在批准之日起二十日内由本级人民政府财政部门向社会公开；经乡镇人民代表大会批准的预算、预算调整、决算、预算执行情况的报告及报表，应当在批准之日起二十日内由本级人民政府向社会公开。
-/

/- 经批准的预算等报告及报表的社会公开。区分市区财政部门与乡镇人民政府的公开责任主体，并检查获批准后是否在二十日内公开。 -/
def approvedBudgetMaterialsDisclosedOnTime
    (cityOrDistrict byFinanceDepartment byTownshipGovernment : Bool) (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 20 ∧
    ((cityOrDistrict = true ∧ byFinanceDepartment = true) ∨
      (cityOrDistrict = false ∧ byTownshipGovernment = true))

theorem finance_department_disclosure_requires_city_or_district (cityOrDistrict : Bool)
    (elapsedDays : Nat)
    (disclosed : approvedBudgetMaterialsDisclosedOnTime cityOrDistrict true false elapsedDays) :
    cityOrDistrict = true := by
  rcases disclosed.2 with city | township
  · exact city.1
  · have impossible : false = true := township.2
    contradiction

example : approvedBudgetMaterialsDisclosedOnTime false false true 20 := by
  unfold approvedBudgetMaterialsDisclosedOnTime
  decide

example : ¬ approvedBudgetMaterialsDisclosedOnTime true true false 21 := by
  unfold approvedBudgetMaterialsDisclosedOnTime
  decide

end LocalLaw.«天津市».«天津市预算审查监督条例»


/- 《天津市预算审查监督条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-11-21，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
-/

namespace LocalLaw.«天津市».«本级».«天津市预算审查监督条例».Extra40

/- 原文
第四十条　本章规定的公开事项，涉及国家秘密的除外。
附 则
-/

/- 预算审查章节公开事项的保密例外。本章规定公开事项涉及国家秘密的除外 -/
def budgetDisclosureSecrecyException (chapterDisclosureMatter stateSecret : Bool) : Bool :=
  chapterDisclosureMatter && !stateSecret

theorem budgetDisclosureSecrecyExceptionBoundary :
    budgetDisclosureSecrecyException true false = true ∧ budgetDisclosureSecrecyException true true = false := by decide

example : budgetDisclosureSecrecyException true false = true := by decide
example : budgetDisclosureSecrecyException true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市预算审查监督条例».Extra40
