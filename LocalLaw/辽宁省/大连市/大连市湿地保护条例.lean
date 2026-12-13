import Std

/- 《大连市湿地保护条例》
大连市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市湿地保护条例»

/- 原文
第二十条　市及区（市）县人民政府自然资源、海洋主管部门应当会同其他有关部门，开展湿地范围内互花米草等外来物种、有害生物的调查监测、防治检疫等工作，制定并组织实施防控预警与应急处置方案，消除对湿地生态系统的危害。
-/

/- 湿地主管部门会同有关部门履行的方案管理义务。分别记录会同有关部门、制定方案和组织实施方案 -/
structure WetlandPlanAdministration where
  coordinatedWithRelevantDepartments : Bool
  formulatedPlan : Bool
  organizedImplementation : Bool

def WetlandPlanAdministration.complete (work : WetlandPlanAdministration) : Bool :=
  work.coordinatedWithRelevantDepartments && work.formulatedPlan &&
    work.organizedImplementation

theorem formulationAloneDoesNotCompleteWetlandPlanDuty (work : WetlandPlanAdministration)
    (h : work.organizedImplementation = false) : work.complete = false := by
  simp [WetlandPlanAdministration.complete, h]

example : WetlandPlanAdministration.complete ⟨true, true, true⟩ = true := by decide
example : WetlandPlanAdministration.complete ⟨true, true, false⟩ = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市湿地保护条例»
