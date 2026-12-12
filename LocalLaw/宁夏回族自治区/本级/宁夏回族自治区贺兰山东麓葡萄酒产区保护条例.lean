import Std

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区贺兰山东麓葡萄酒产区保护条例»

/- 原文
第十五条　依法取得产区土地使用权的，应当按照国土空间规划确定的用途开发、利用土地，不得擅自改变土地用途。
连续二年不开发、利用土地的，依照有关法律、行政法规处理。
-/

/- 产区内依法取得使用权的土地。连续二年未开发、利用土地的，依照有关法律、行政法规处理。 -/
def idleLandHandlingTriggered (lawfulRightInRegion : Bool) (consecutiveIdleYears : Nat) :
    Prop :=
  lawfulRightInRegion = true ∧ 2 ≤ consecutiveIdleYears

theorem idleLandBelowTwoYearsDoesNotTrigger (right : Bool) (years : Nat)
    (h : years < 2) : ¬ idleLandHandlingTriggered right years := by
  intro triggered
  exact Nat.not_lt_of_ge triggered.2 h

example : idleLandHandlingTriggered true 2 := by
  unfold idleLandHandlingTriggered
  decide
example : ¬ idleLandHandlingTriggered true 1 := by
  unfold idleLandHandlingTriggered
  decide

/- 原文
第十八条　产区内新建、改建、扩建葡萄酒庄，应当由产区管理机构组织评估论证。经评估论证符合要求的，按照有关规定办理项目建设手续。
葡萄酒庄以外的葡萄酒产业建设项目按照有关规定办理。
-/

/- 产区内新建、改建、扩建葡萄酒庄。适用的葡萄酒庄项目须由产区管理机构组织评估论证，经评估论证符合要求后按有关规定办理建设手续。 -/
def wineryProjectProcedureReady
    (coveredWineryProject agencyOrganizedAssessment meetsRequirements : Bool) : Bool :=
  coveredWineryProject && agencyOrganizedAssessment && meetsRequirements

theorem wineryProcedureRequiresFavorableAssessment (covered organized meets : Bool)
    (h : wineryProjectProcedureReady covered organized meets = true) :
    organized = true ∧ meets = true := by
  cases covered <;> cases organized <;> cases meets <;>
    simp_all [wineryProjectProcedureReady]

example : wineryProjectProcedureReady true true true = true := by decide
example : wineryProjectProcedureReady true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区贺兰山东麓葡萄酒产区保护条例»
