import Std

/- 《辽宁省兽医管理条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285ca30f1be1
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省兽医管理条例»

/- 原文
第五条　兽医应当熟知并遵守有关动物防疫、兽药管理法律、法规、规章，依法执业。
兽医依法履行职责受法律保护。公安、财政、税务、物价等有关部门应当按照各自的职责予以配合。
-/

/- 第五条第二款。兽医依法履职受保护，有关部门在各自职责范围内予以配合。 -/
def cooperationRequired (lawfulDuty withinDepartmentRemit : Bool) : Bool :=
  lawfulDuty && withinDepartmentRemit

theorem cooperationRequiresBoth (lawfulDuty withinDepartmentRemit : Bool) :
    cooperationRequired lawfulDuty withinDepartmentRemit = true ↔
      lawfulDuty = true ∧ withinDepartmentRemit = true := by
  cases lawfulDuty <;> cases withinDepartmentRemit <;> decide

example : cooperationRequired true true = true := by decide
example : cooperationRequired true false = false := by decide
example : cooperationRequired false true = false := by decide

/- 原文
第十七条　乡级动物防疫组织是国家设在基层的事业单位，受县畜牧兽医行政主管部门和乡人民政府的双重领导。
乡级动物防疫组织编制内人员经费和业务经费，应当纳入县或乡财政预算，保证足额到位。
任何单位不得以任何借口向乡级动物防疫组织摊派支出或提留。禁止非法拍卖、转租、侵占、平调财产。不得调入非专业技术人员。
-/

/- 第十七条第二款。乡级组织编制内人员经费和业务经费应纳入县或乡财政预算，并足额到位。 -/
def fundingCovered (inCountyBudget inTownshipBudget : Bool)
    (requiredAmount amountAvailable : Nat) : Prop :=
  (inCountyBudget = true ∨ inTownshipBudget = true) ∧
    requiredAmount ≤ amountAvailable

def fundingComplies (personnelCounty personnelTownship operationsCounty operationsTownship : Bool)
    (personnelRequired personnelAvailable operationsRequired operationsAvailable : Nat) : Prop :=
  fundingCovered personnelCounty personnelTownship personnelRequired personnelAvailable ∧
    fundingCovered operationsCounty operationsTownship operationsRequired operationsAvailable

theorem budgetComplianceRequiresBoth
    (pc pt oc ot : Bool) (pr pa opr opa : Nat)
    (h : fundingComplies pc pt oc ot pr pa opr opa) :
    pr ≤ pa ∧ opr ≤ opa :=
  ⟨h.1.2, h.2.2⟩

example : fundingComplies true false false true 100 100 50 50 := by
  unfold fundingComplies fundingCovered
  decide

example : ¬ fundingComplies true false true false 100 100 50 49 := by
  unfold fundingComplies fundingCovered
  decide

example : ¬ fundingComplies true false false false 100 100 50 50 := by
  unfold fundingComplies fundingCovered
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省兽医管理条例»
