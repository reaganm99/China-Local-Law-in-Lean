import Std

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-09-29
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法»

/- 原文
第四条　县级以上人民政府统一领导、协调本行政区域内的农产品质量安全工作，将农产品质量安全工作纳入本级国民经济和社会发展规划，农产品质量安全监督管理经费纳入本级财政预算，并建立健全农产品质量安全监督管理体系和服务体系。
-/

/- 县级以上人民政府的规划、预算及体系建设。将工作纳入本级发展规划、将监督管理经费纳入本级财政预算，并建立健全监督管理体系和服务体系。 -/
def planningBudgetSystemsMet (inPlan inBudget oversightSystem serviceSystem : Bool) : Bool :=
  inPlan && inBudget && oversightSystem && serviceSystem

theorem budget_required_even_with_planning_and_systems (inBudget : Bool) :
    planningBudgetSystemsMet true inBudget true true = true ↔ inBudget = true := by
  cases inBudget <;> decide

example : planningBudgetSystemsMet true true true true = true := rfl

example : planningBudgetSystemsMet true false true true = false := rfl

/- 原文
第四十一条　县级以上人民政府农业农村主管部门应当建立农产品质量安全违法行为举报制度。对举报的事项，属于本部门职责的，应当及时受理，并进行核实、处理、答复；对不属于本部门职责的，应当及时移送有权处理的部门调查处理，并告知举报人。
-/

/- 主管部门对农产品质量安全违法行为举报的处理。属本部门职责须及时受理并核实、处理、答复，否则须及时移送有权部门并告知举报人。 -/
def complaintHandled (withinJurisdiction promptAcceptance verified processed replied
    promptReferralToCompetentDepartment notified : Bool) : Prop :=
  if withinJurisdiction then
    promptAcceptance = true ∧ verified = true ∧ processed = true ∧ replied = true
  else
    promptReferralToCompetentDepartment = true ∧ notified = true

theorem outside_jurisdiction_requires_referral_and_notice
    (accepted verified processed replied referred notified : Bool)
    (h : complaintHandled false accepted verified processed replied referred notified) :
    referred = true ∧ notified = true := h

example : complaintHandled true true true true true false false :=
  ⟨rfl, rfl, rfl, rfl⟩

example : ¬ complaintHandled false false false false false true false := by
  intro h
  cases (outside_jurisdiction_requires_referral_and_notice
    false false false false true false h).2

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法»
