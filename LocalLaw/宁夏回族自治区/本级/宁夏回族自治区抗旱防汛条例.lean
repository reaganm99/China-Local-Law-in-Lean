import Std

/- 《宁夏回族自治区抗旱防汛条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2011-09-18，施行日 2011-11-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区抗旱防汛条例»

/- 原文
第七条　县级以上人民政府应当将抗旱防汛工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并在城市维护建设税中安排一定比例的资金，用于城市防洪排涝和水源工程建设。
-/

/- 县级以上人民政府的规划、预算和资金安排。将纳入发展规划、列入本级财政预算以及按规定用途安排城市维护建设税资金视为三项并行要求。 -/
def Article7FundingComplete
    (inDevelopmentPlan inLocalBudget earmarkedMaintenanceTax : Bool) : Prop :=
  inDevelopmentPlan = true ∧ inLocalBudget = true ∧ earmarkedMaintenanceTax = true

theorem article7_budget_required {p b t : Bool}
    (h : Article7FundingComplete p b t) : b = true :=
  h.2.1

example : Article7FundingComplete true true true := by
  unfold Article7FundingComplete
  decide

example : ¬ Article7FundingComplete true false true := by
  unfold Article7FundingComplete
  decide

/- 原文
第十八条　县级以上人民政府抗旱防汛指挥机构应当组织编制本行政区域的抗旱防汛应急预案，经上一级抗旱防汛指挥机构审查同意，报本级人民政府批准后实施。
-/

/- 县级以上抗旱防汛指挥机构的预案审批程序。拟实施的应急预案由指挥机构组织编制，先经上一级指挥机构审查同意，再报本级政府批准。 -/
def Article18PlanProcedureComplete
    (organizedDraft superiorAssent localApproval approvalAfterAssent : Bool) : Prop :=
  organizedDraft = true ∧ superiorAssent = true ∧ localApproval = true ∧
    approvalAfterAssent = true

theorem article18_superior_review_required {d a o : Bool} :
    ¬ Article18PlanProcedureComplete d false a o :=
  fun h => Bool.noConfusion h.2.1

example : Article18PlanProcedureComplete true true true true := by
  unfold Article18PlanProcedureComplete
  decide

example : ¬ Article18PlanProcedureComplete true true true false := by
  unfold Article18PlanProcedureComplete
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区抗旱防汛条例»
