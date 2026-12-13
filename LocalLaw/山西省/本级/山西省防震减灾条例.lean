import Std

/- 《山西省防震减灾条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
-/

namespace LocalLaw.«山西省».«本级».«山西省防震减灾条例»

/- 原文
第五条　县级以上人民政府应将防震减灾工作纳入国民经济和社会发展计划，将防震减灾经费列入年度财政预算，并根据防震减灾的需要增加经费投入。
-/

/- 县级以上政府的计划、预算及经费投入。政府应将工作和经费分别纳入发展计划和年度预算，并根据需要增加投入。 -/
def art5PlanningAndFundingMet (inPlan inBudget increaseNeeded fundingIncreased : Bool) : Bool :=
  inPlan && inBudget && (!increaseNeeded || fundingIncreased)

theorem art5_required_increase_cannot_be_omitted (inPlan inBudget : Bool) :
    art5PlanningAndFundingMet inPlan inBudget true false = false := by
  cases inPlan <;> cases inBudget <;> decide

example : art5PlanningAndFundingMet true true false false = true := by decide
example : art5PlanningAndFundingMet true true true false = false := by decide

/- 原文
第二十二条　抗震设防要求应纳入建设工程管理程序。
建设工程项目的可行性研究报告和初步设计报告应有经审定的抗震设防要求方面的内容。应进行场地地震安全性评价的建设工程，其建设项目的可行性研究报告和初步设计报告应附有地震安全性评价报告。
不符合前款规定的建设工程项目，审批部门不予批准。
建设工程的可行性研究论证、初步设计审查、竣工验收，应有县级以上地震工作主管部门的人员参加。
-/

/- 建设工程审批的报告条件。可行性研究和初步设计报告均须包含经审定的抗震设防要求。应进行场地地震安全性评价时，两份报告均须附评价报告。 -/
def art22ReportsMeetRequirements
    (feasibilityReviewed designReviewed evaluationRequired feasibilityAttached designAttached : Bool) :
    Bool :=
  feasibilityReviewed && designReviewed &&
    (!evaluationRequired || (feasibilityAttached && designAttached))

theorem art22_required_evaluation_needs_both_attachments
    (feasibilityReviewed designReviewed feasibilityAttached designAttached : Bool)
    (h : art22ReportsMeetRequirements feasibilityReviewed designReviewed true
      feasibilityAttached designAttached = true) :
    feasibilityAttached = true ∧ designAttached = true := by
  simp [art22ReportsMeetRequirements] at h
  exact h.2

example : art22ReportsMeetRequirements true true false false false = true := by decide
example : art22ReportsMeetRequirements true true true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省防震减灾条例»
