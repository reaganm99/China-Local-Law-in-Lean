import Std

/- 《天津市人口与计划生育条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
-/

namespace LocalLaw.«天津市».«天津市人口与计划生育条例»

/- 原文
第十八条　依法办理结婚登记的公民，享受婚假十日。
符合法律、法规规定生育子女的夫妻，女方在享受国家规定的生育假（产假）的基础上增加生育假（产假）六十日，男方享受十五日的陪产假。
符合法律、法规规定生育子女的夫妻，在子女三周岁以下期间，用人单位每年给予夫妻双方各十日的育儿假。
农村居民符合法律、法规规定生育子女的，由所在乡、镇人民政府、街道办事处、居民委员会、村民委员会根据实际情况给予奖励。
-/

/- 第三款年度育儿假。符合法规规定生育且子女未满三周岁时，夫妻双方每人每年十日。 -/
def annualChildcareLeavePerParent (qualifyingBirth : Bool) (childAgeYears : Nat) : Nat :=
  if qualifyingBirth && childAgeYears < 3 then 10 else 0

theorem noAnnualChildcareLeaveAtThree : annualChildcareLeavePerParent true 3 = 0 := by
  decide

example : annualChildcareLeavePerParent true 2 = 10 := by decide
example : annualChildcareLeavePerParent false 2 = 0 := by decide

/- 原文
第二十六条　六十周岁以上的老年人患病住院的，其子女所在单位应当支持护理照料，给予独生子女每年累计二十日、非独生子女每年累计十日的护理假。
-/

/- 按年龄、住院及独生子女身份判断年度护理假。年满六十周岁的老年人患病住院时，独生子女每年累计二十日，非独生子女累计十日。 -/
def annualCareLeave (parentAgeYears : Nat) (hospitalizedForIllness onlyChild : Bool) : Nat :=
  if parentAgeYears >= 60 && hospitalizedForIllness then
    if onlyChild then 20 else 10
  else 0

theorem onlyChildReceivesTenMoreCareDays :
    annualCareLeave 60 true true = annualCareLeave 60 true false + 10 := by
  decide

example : annualCareLeave 70 true false = 10 := by decide
example : annualCareLeave 59 true true = 0 := by decide
example : annualCareLeave 70 false true = 0 := by decide

end LocalLaw.«天津市».«天津市人口与计划生育条例»


/- 《天津市人口与计划生育条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
-/

namespace LocalLaw.«天津市».«本级».«天津市人口与计划生育条例».Extra40

/- 原文
第四十条　本条例所称的城镇居民、农村居民，依照居民户口登记簿确定。
-/

/- 城乡居民认定依据。城镇或农村居民依居民户口登记簿判定 -/
def householdRegisterResidentClassification (populationPlanningProvision classifiesUrbanResident classifiesRuralResident basedOnHouseholdRegister : Bool) : Bool :=
  populationPlanningProvision && (classifiesUrbanResident || classifiesRuralResident) && basedOnHouseholdRegister

theorem householdRegisterResidentClassificationBoundary :
    householdRegisterResidentClassification true true true true = true ∧ householdRegisterResidentClassification true true true false = false := by decide

example : householdRegisterResidentClassification true true true true = true := by decide
example : householdRegisterResidentClassification true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市人口与计划生育条例».Extra40
