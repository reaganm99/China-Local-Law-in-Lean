import Std

/- 《内蒙古自治区就业促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区就业促进条例»

/- 原文
第十一条　旗县级以上人民政府根据就业状况和就业目标，加大资金投入，在同级财政预算中应当足额安排就业补助资金。
-/

/- 就业补助资金安排。对旗县级以上人民政府核验同级预算是否足额 -/
def employmentBudgetCompliant (countyOrHigher sameLevel : Bool) (required allocated : Nat) : Prop :=
  countyOrHigher = true → sameLevel = true ∧ required ≤ allocated

theorem shortfall_fails_employment_budget (required allocated : Nat)
    (shortfall : allocated < required) : ¬ employmentBudgetCompliant true true required allocated := by
  intro compliant
  exact (Nat.not_le_of_gt shortfall) (compliant rfl).2

example : employmentBudgetCompliant true true 100 100 := by unfold employmentBudgetCompliant; decide
example : ¬ employmentBudgetCompliant true false 100 120 := by unfold employmentBudgetCompliant; decide

/- 原文
第四十条　人力资源和社会保障行政部门应当对本条例的实施情况进行监督检查，建立举报制度，受理对违反本条例行为的举报，并及时处理。
-/

/- 实施监督及举报处理。核验主管部门的一般职责及收到违规举报后的处理职责 -/
def reportProcedure (oversight reportingSystem violationReport accepted timely : Bool) : Prop :=
  oversight = true ∧ reportingSystem = true ∧
    (violationReport = true → accepted = true ∧ timely = true)

theorem accepted_report_still_requires_timely_handling (oversight reportingSystem : Bool) :
    ¬ reportProcedure oversight reportingSystem true true false := by
  intro compliant
  cases (compliant.2.2 rfl).2

example : reportProcedure true true true true true := by unfold reportProcedure; decide
example : ¬ reportProcedure true false false false false := by unfold reportProcedure; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区就业促进条例»
