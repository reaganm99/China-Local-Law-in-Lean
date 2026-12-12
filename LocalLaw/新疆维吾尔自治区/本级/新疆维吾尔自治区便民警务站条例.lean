import Std

/- 《新疆维吾尔自治区便民警务站条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-06-01，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区便民警务站条例»

/- 原文
第六条　县级以上人民政府应当加强便民警务站用房、训练场所等基础设施的标准化、规范化建设，并将其纳入城镇规划，统筹实施。
便民警务站工作所需经费纳入本级财政预算，并根据当地社会治安形势需要、经济社会发展水平和财力状况实行动态调整。
-/

/- 第二款财政预算。工作所需经费纳入本级财政预算，并按条文所列因素动态调整。 -/
def stationFundingComplies (inLocalBudget adjustsByStatutoryFactors : Bool) : Bool :=
  inLocalBudget && adjustsByStatutoryFactors

theorem stationFundingRequiresAdjustment (budget : Bool)
    (h : stationFundingComplies budget false = true) : False := by
  cases budget <;> contradiction

example : stationFundingComplies true true = true := by decide
example : stationFundingComplies true false = false := by decide
example : stationFundingComplies false true = false := by decide

/- 原文
第七条　县级公安机关主管便民警务站工作，具体负责便民警务站的运行管理、工作考评和督导检查工作。
机构编制、发展和改革、自然资源、住房和城乡建设、财政、人力资源和社会保障等部门应当按照各自职责，做好便民警务站的相关工作。
-/

/- 第二款相关部门职责。机构编制等部门按各自职责做好相关工作。 -/
inductive SupportingDepartment where
  | staffing | developmentReform | naturalResources | housingConstruction
  | finance | humanResourcesSocialSecurity
  deriving DecidableEq

def owesRelatedAdministrativeWork (_department : SupportingDepartment)
    (relatedWork withinOwnRemit : Bool) : Bool :=
  relatedWork && withinOwnRemit

theorem financeDepartmentDutyWithinRemit (relatedWork : Bool)
    (h : owesRelatedAdministrativeWork .finance relatedWork false = true) : False := by
  cases relatedWork <;> contradiction

example : owesRelatedAdministrativeWork .staffing true true = true := by decide
example : owesRelatedAdministrativeWork .finance true false = false := by decide
example : owesRelatedAdministrativeWork .naturalResources false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区便民警务站条例»
