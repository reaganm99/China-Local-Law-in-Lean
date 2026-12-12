import Std

/- 《徐州市公共体育设施条例》
徐州市人民代表大会常务委员会 · 索引公布日 2014-07-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市公共体育设施条例»

/- 原文
第十条　配套建设的公共体育设施应当与主体工程同时设计、同时施工、同时投入使用。
-/

/- 配套建设三个阶段的同步要求。配套公共体育设施须与主体工程同时设计、同时施工、同时投入使用。 -/
def supportingFacilitySynchronized (design construction opening : Bool) : Bool :=
  design && (construction && opening)

theorem supportingFacilityRequiresAllStagesSynchronized (design construction opening : Bool) :
    supportingFacilitySynchronized design construction opening = true ↔
      design = true ∧ construction = true ∧ opening = true := by
  simp [supportingFacilitySynchronized]

example : supportingFacilitySynchronized true true true = true := by decide
example : supportingFacilitySynchronized true true false = false := by decide

/- 原文
第十六条　机关、学校、社会团体以及其他企事业单位的内部体育设施应当在不影响工作、教学、生产秩序的前提下创造条件向社会开放。
-/

/- 内部体育设施开放的前提。相关单位在不影响工作、教学和生产秩序的前提下，应为内部体育设施向社会开放创造条件。 -/
def mustPreparePublicOpening (coveredOrganization workAffected teachingAffected productionAffected : Bool) : Bool :=
  coveredOrganization && (!workAffected && (!teachingAffected && !productionAffected))

theorem internalFacilityOpeningPreconditions (work teaching production : Bool) :
    mustPreparePublicOpening true work teaching production = true ↔
      work = false ∧ teaching = false ∧ production = false := by
  simp [mustPreparePublicOpening]

example : mustPreparePublicOpening true false false false = true := by decide
example : mustPreparePublicOpening true false true false = false := by decide
example : mustPreparePublicOpening false false false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市公共体育设施条例»
