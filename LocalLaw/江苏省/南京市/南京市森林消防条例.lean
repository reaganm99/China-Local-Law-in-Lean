import Std

/- 《南京市森林消防条例》
南京市人民代表大会常务委员会 · 索引公布日 2006-01-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
-/

namespace LocalLaw.«江苏省».«南京市».«南京市森林消防条例»

/- 原文
第六条　各级森林消防指挥部应当组织有关部门制定森林消防突发事件应急组织工作预案和先期应急处置方案，报同级政府批准后实施。
-/

/- 预案和方案的批准程序。应急组织工作预案和先期应急处置方案须经同级政府批准后实施。 -/
def plansMayBeImplemented (organizationPlan initialResponsePlan approvedByPeerGovernment : Bool) :
    Prop :=
  organizationPlan = true ∧ initialResponsePlan = true ∧ approvedByPeerGovernment = true

theorem approvalRequiredForImplementation (organizationPlan initialResponsePlan : Bool) :
    ¬ plansMayBeImplemented organizationPlan initialResponsePlan false := by
  intro h
  cases h.2.2

example : plansMayBeImplemented true true true := by
  unfold plansMayBeImplemented
  decide

example : ¬ plansMayBeImplemented true true false := by
  unfold plansMayBeImplemented
  decide

/- 原文
第九条　国有林场、省级以上森林公园、风景名胜区，以及市人民政府划定的生态区位重要、火灾多发的有林地和距该林地边缘一公里以内的区域，为市级防范森林火灾的重点林区。
县（区）人民政府应当按照当地森林资源分布情况划分本区域防范森林火灾的重点林区。
市、县（区）人民政府应当在重点林区设置标志牌，明确重点林区的范围和森林消防责任人。
-/

/- 市级重点林区的划定。国有林场、省级以上森林公园、风景名胜区以及市政府划定的生态区位重要且火灾多发的有林地及其边缘一公里以内区域属于市级重点林区。 -/
def municipalPriorityForest (stateForest provincialOrHigherForestPark scenicArea
    qualifyingDesignatedForestLand : Bool) (distanceMetres : Nat) : Prop :=
  stateForest = true ∨ provincialOrHigherForestPark = true ∨ scenicArea = true ∨
    (qualifyingDesignatedForestLand = true ∧ distanceMetres ≤ 1000)

theorem designatedForestBufferIncludesBoundary (distanceMetres : Nat) :
    municipalPriorityForest false false false true distanceMetres ↔ distanceMetres ≤ 1000 := by
  simp [municipalPriorityForest]

example : municipalPriorityForest false false false true 1000 := by
  unfold municipalPriorityForest
  decide

example : ¬ municipalPriorityForest false false false true 1001 := by
  unfold municipalPriorityForest
  decide

example : municipalPriorityForest true false false false 1001 := by
  unfold municipalPriorityForest
  decide

end LocalLaw.«江苏省».«南京市».«南京市森林消防条例»
