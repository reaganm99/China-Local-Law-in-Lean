import Std

/- 《新疆维吾尔自治区野生植物保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2018-09-21
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区野生植物保护条例»

/- 原文
第六条　县级以上人民政府应当加强对保护野生植物工作的领导，开展保护野生植物的宣传教育，并将保护野生植物工作经费列入本级财政预算。
鼓励和支持大专院校、科研单位依法开展野生植物引种驯化、栽培和开发利用的研究工作。
-/

/- 第一款规定的县级以上人民政府职责。加强工作领导、开展宣传教育并将保护工作经费列入本级财政预算。 -/
def protectionDutiesMet (leadership education inLocalBudget : Prop) : Prop :=
  leadership ∧ education ∧ inLocalBudget

theorem budgetRequiredForDuties {leadership education inLocalBudget : Prop}
    (h : protectionDutiesMet leadership education inLocalBudget) : inLocalBudget :=
  h.2.2

example : protectionDutiesMet True True True := ⟨trivial, trivial, trivial⟩

example : ¬ protectionDutiesMet True True False :=
  fun h => budgetRequiredForDuties h

/- 原文
第九条　自治区野生植物行政主管部门应当根据野生植物资源调查结果，编制自治区野生植物资源保护发展规划，报自治区人民政府批准实施；州、市（地）、县（市）野生植物行政主管部门应当依据自治区野生植物资源保护发展规划，结合当地野生植物资源状况，编制本行政区域野生植物资源保护发展规划，报本级人民政府批准实施。
-/

/- 州、市（地）、县（市）保护发展规划的编制和报批。依据自治区规划，结合当地资源状况，并报本级人民政府批准实施。 -/
def localPlanProcedureMet (followsRegionalPlan reflectsLocalResources approvedBySameLevel : Prop) :
    Prop :=
  followsRegionalPlan ∧ reflectsLocalResources ∧ approvedBySameLevel

theorem localPlanNeedsLocalBasisAndApproval
    {followsRegionalPlan reflectsLocalResources approvedBySameLevel : Prop}
    (h : localPlanProcedureMet followsRegionalPlan reflectsLocalResources approvedBySameLevel) :
    reflectsLocalResources ∧ approvedBySameLevel :=
  h.2

example : localPlanProcedureMet True True True := ⟨trivial, trivial, trivial⟩

example : ¬ localPlanProcedureMet True True False :=
  fun h => (localPlanNeedsLocalBasisAndApproval h).2

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区野生植物保护条例»
