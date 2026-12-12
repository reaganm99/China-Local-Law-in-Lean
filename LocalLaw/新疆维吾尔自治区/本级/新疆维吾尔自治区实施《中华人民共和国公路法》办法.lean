import Std

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国公路法》办法»

/- 原文
第五条　公路规划的编制和审批，按照《中华人民共和国公路法》执行。批准的公路规划需要修改的，经科学论证后，由原编制机关提出修改方案，报原批准机关批准。
新建、改建、扩建公路建设项目应当符合公路规划，对未纳入公路规划或者与公路规划不一致的公路建设项目，不予批准。
-/

/- 新建、改建、扩建公路建设项目的规划审查。未纳入公路规划或者与公路规划不一致的项目，不予批准。 -/
def article5PlanningRefusalGround (included consistent : Bool) : Prop :=
  included = false ∨ consistent = false

theorem article5_planning_refusal_ground (included consistent : Bool) :
    ¬ article5PlanningRefusalGround included consistent ↔
      included = true ∧ consistent = true := by
  cases included <;> cases consistent <;>
    simp [article5PlanningRefusalGround]

example : article5PlanningRefusalGround true false := by
  simp [article5PlanningRefusalGround]

example : ¬ article5PlanningRefusalGround true true := by
  simp [article5PlanningRefusalGround]

/- 原文
第二十一条　在公路上增设或者改造平交道口的，应当经公路管理机构批准。属于经营性公路的，公路管理机构应当在批准前征求公路经营企业的意见。
-/

/- 公路平交道口增设或改造的批准及征求意见。增设或改造须经公路管理机构批准；经营性公路还须在批准前征求公路经营企业意见。 -/
def article21IntersectionProcedure
    (operatingHighway agencyApproved operatorConsultedBeforeApproval : Bool) : Prop :=
  agencyApproved = true ∧
    (operatingHighway = true → operatorConsultedBeforeApproval = true)

theorem article21_operating_highway_approval_and_consultation
    (agencyApproved operatorConsultedBeforeApproval : Bool) :
    article21IntersectionProcedure true agencyApproved operatorConsultedBeforeApproval ↔
      agencyApproved = true ∧ operatorConsultedBeforeApproval = true := by
  simp [article21IntersectionProcedure]

example : article21IntersectionProcedure false true false := by
  simp [article21IntersectionProcedure]

example : ¬ article21IntersectionProcedure true true false := by
  simp [article21IntersectionProcedure]

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国公路法》办法»
