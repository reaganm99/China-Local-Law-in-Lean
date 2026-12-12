import Std

/- 《江苏省海洋环境保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
-/

namespace LocalLaw.«江苏省».«本级».«江苏省海洋环境保护条例»

/- 原文
第二十三条　沿海县级以上地方人民政府及其有关部门，在其组织编制的国土空间规划和区域、流域、海域的建设、开发利用规划的生态环境影响的篇章或者说明中，应当包括海洋生态环境影响评价的内容。
前款规定的规划草案，其生态环境影响的篇章或者说明中未包括海洋生态环境影响评价内容的，审批机关不予审批。
-/

/- 规划草案审批。相关机关组织编制的指定规划须在环境影响篇章或说明中纳入海洋生态环境影响评价。 -/
def rejectPlan (coveredPlan hasAssessment : Bool) : Bool :=
  coveredPlan && !hasAssessment

theorem plan_rejection_requires_missing_assessment (coveredPlan hasAssessment : Bool)
    (h : rejectPlan coveredPlan hasAssessment = true) : hasAssessment = false := by
  cases coveredPlan <;> cases hasAssessment <;> simp_all [rejectPlan]

example : rejectPlan true false = true := by decide
example : rejectPlan true true = false := by decide
example : rejectPlan false false = false := by decide

/- 原文
第二十八条　海岸工程、海洋工程建设项目可能对海洋生态环境造成重大影响的，建设单位在报请批准生态环境影响报告书前，应当征求有关单位、专家和公众的意见。国家规定不予公开的情形除外。
-/

/- 报告书报批前公众参与。可能有重大海洋生态环境影响的海岸或海洋工程须在报告书报批前征求意见，国家规定不予公开的除外。 -/
def consultBeforeSubmission (coveredProject majorImpactPossible nondisclosure : Bool) : Bool :=
  coveredProject && majorImpactPossible && !nondisclosure

theorem nondisclosure_exempts_consultation (coveredProject majorImpactPossible : Bool) :
    consultBeforeSubmission coveredProject majorImpactPossible true = false := by
  simp [consultBeforeSubmission]

example : consultBeforeSubmission true true false = true := by decide
example : consultBeforeSubmission true true true = false := by decide
example : consultBeforeSubmission true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省海洋环境保护条例»
