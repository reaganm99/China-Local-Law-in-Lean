import Std

/- 《鞍山市矿山地质环境治理恢复条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2020-04-16，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市矿山地质环境治理恢复条例»

/- 原文
第四条　矿山地质环境治理恢复应当坚持“谁开发谁保护、谁破坏谁治理、谁投资谁受益”的原则，建立“政府主导、政策扶持、社会参与、开发式治理、市场化运作”的工作机制。
-/

/- 治理恢复的责任及受益原则。开发者负保护责任，破坏者负治理责任，投资者为受益者。 -/
def restorationRoles (developer damager investor : Bool) : Bool × Bool × Bool :=
  (developer, damager, investor)

theorem developer_and_damager_have_both_duties (investor : Bool) :
    (restorationRoles true true investor).1 = true ∧
    (restorationRoles true true investor).2.1 = true := by
  exact ⟨rfl, rfl⟩

example : restorationRoles true true true = (true, true, true) := by decide
example : restorationRoles false false true ≠ (true, false, true) := by decide

/- 原文
第十条　市、县（市）人民政府自然资源主管部门负责本行政区域内的矿山地质环境调查评价工作，并应当会同农业农村、生态环境、水利、财政、公安等部门，结合矿山地质环境调查评价结果，编制本行政区域内矿山地质环境治理恢复规划，由省自然资源厅、省林业和草原局联合组织专家评审通过后，报本级人民政府批准实施。
-/

/- 矿山治理恢复规划的编制和批准程序。自然资源主管部门会同相关部门结合调查评价结果编制规划，由省自然资源厅和省林草局联合组织专家评审通过，再报本级人民政府批准实施。 -/
def restorationPlanMayProceed (basedOnSurvey jointlyPrepared jointlyOrganizedReview
    expertReviewPassed localGovernmentApproved : Bool) : Bool :=
  basedOnSurvey && jointlyPrepared && jointlyOrganizedReview &&
    expertReviewPassed && localGovernmentApproved

theorem expert_review_required_for_plan_implementation (survey preparation joint : Bool) :
    restorationPlanMayProceed survey preparation joint false true = false := by
  simp [restorationPlanMayProceed]

example : restorationPlanMayProceed true true true true true = true := by decide
example : restorationPlanMayProceed true true false true true = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市矿山地质环境治理恢复条例»
