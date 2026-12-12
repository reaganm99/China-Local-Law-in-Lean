import Std

/- 《宁夏回族自治区奶产业发展条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区奶产业发展条例»

/- 原文
第五条　县级以上人民政府应当加强对奶产业发展工作的领导，完善奶产业发展扶持、保障政策措施，将奶产业发展经费纳入本级财政预算。
-/

/- 县级以上人民政府奶产业发展职责。县级以上人民政府应加强领导、完善扶持与保障政策措施，并将发展经费纳入本级财政预算。 -/
def countyOrAboveDevelopmentCompliant
    (strengthensLeadership improvesSupportAndSafeguards includesInOwnBudget : Bool) : Bool :=
  strengthensLeadership && improvesSupportAndSafeguards && includesInOwnBudget

theorem budgetInclusionRemainsRequired :
    countyOrAboveDevelopmentCompliant true true false = false := rfl

example : countyOrAboveDevelopmentCompliant true true true = true := rfl
example : countyOrAboveDevelopmentCompliant true false true = false := rfl

/- 原文
第七条　自治区人民政府农业农村主管部门会同有关部门制定自治区奶产业发展规划，报自治区人民政府批准后实施。
设区的市、县（市、区）人民政府应当根据自治区奶产业发展规划，结合本行政区域资源条件和市场需求，优化调整生产布局，合理确定奶牛养殖规模。
-/

/- 第一款自治区奶产业发展规划的制定与实施。自治区农业农村主管部门会同有关部门制定规划，经自治区人民政府批准后实施。 -/
def regionalPlanImplementationCompliant
    (draftedWithRelevantDepartments approvedBeforeImplementation : Bool) : Bool :=
  draftedWithRelevantDepartments && approvedBeforeImplementation

theorem jointDraftNeedsPriorApproval :
    regionalPlanImplementationCompliant true false = false := rfl

example : regionalPlanImplementationCompliant true true = true := rfl
example : regionalPlanImplementationCompliant false true = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区奶产业发展条例»
