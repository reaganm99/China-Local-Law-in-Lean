import Std

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612887859d3ee5
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法»

/- 原文
第五条　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算，贫困地区城乡规划编制经费由自治区财政给予适当补贴。
-/

/- 城乡规划经费的财政保障。各级人民政府须将编制和管理经费纳入本级财政预算，贫困地区的编制经费另有自治区财政补贴。 -/
def planningFundingCompliant
    (preparationBudgeted administrationBudgeted isPoorArea regionalSubsidy : Bool) : Bool :=
  preparationBudgeted && administrationBudgeted && (!isPoorArea || regionalSubsidy)

theorem subsidyDoesNotReplaceLocalBudget (administrationBudgeted : Bool) :
    planningFundingCompliant false administrationBudgeted true true = false := by
  rfl

example : planningFundingCompliant true true true true = true := rfl
example : planningFundingCompliant true true false false = true := rfl
example : planningFundingCompliant true true true false = false := rfl

/- 原文
第四十条　城市、县人民政府城乡规划行政主管部门可以委托符合下列条件的乡、镇人民政府核发乡村建设规划许可证：
（一）乡规划、村庄规划已经依法批准；
（二）设有乡镇建设管理机构或者专职乡镇建设管理人员。
-/

/- 委托乡镇人民政府核发乡村建设规划许可证的条件。乡规划、村庄规划已经依法批准，并设有乡镇建设管理机构或专职乡镇建设管理人员，方具备本条列明的委托条件。 -/
def eligibleForTownshipDelegation
    (plansLawfullyApproved hasManagementOffice hasFullTimeStaff : Bool) : Bool :=
  plansLawfullyApproved && (hasManagementOffice || hasFullTimeStaff)

theorem staffSatisfiesOrganizationCondition (hasManagementOffice : Bool) :
    eligibleForTownshipDelegation true hasManagementOffice true = true := by
  cases hasManagementOffice <;> rfl

example : eligibleForTownshipDelegation true true false = true := rfl
example : eligibleForTownshipDelegation true false false = false := rfl
example : eligibleForTownshipDelegation false true true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法»
