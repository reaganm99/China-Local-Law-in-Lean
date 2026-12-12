import Std

/- 《苏州市低空经济促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2025-08-06，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市低空经济促进条例»

/- 原文
第十五条　发展和改革、科技、工业和信息化等部门应当推动低空经济领域新型研发机构、重点实验室、技术创新中心、产业创新中心、企业技术中心等创新载体建设，推进共性技术研发。
-/

/- 推动低空经济创新载体建设与共性技术研发。发展改革、科技、工业和信息化等部门承担推动创新载体建设和推进共性技术研发两项职责。 -/
def fulfillsInnovationDuties (promotesCarriers advancesSharedResearch : Bool) : Bool :=
  promotesCarriers && advancesSharedResearch

theorem innovationDutiesIffBoth (carriers research : Bool) :
    fulfillsInnovationDuties carriers research = true ↔ carriers = true ∧ research = true := by
  cases carriers <;> cases research <;> decide

example : fulfillsInnovationDuties true true = true := by decide
example : fulfillsInnovationDuties true false = false := by decide

/- 原文
第四十一条　市、县级市（区）人民政府及其有关部门应当综合运用财政、金融、土地、科技、人才、知识产权等措施，制定推动低空经济发展的政策，并进行定期评估、动态调整。
-/

/- 低空经济促进政策的制定、定期评估和动态调整。市、县级市（区）人民政府及其有关部门应综合运用相关措施制定促进政策，并定期评估、动态调整。 -/
def fulfillsPolicyDuties (usesCombinedMeasures formulatesPolicy reviewsPeriodically adjustsDynamically : Bool) :
    Bool :=
  usesCombinedMeasures && formulatesPolicy && reviewsPeriodically && adjustsDynamically

theorem policyReviewDoesNotReplaceAdjustment :
    fulfillsPolicyDuties true true true false = false := by decide

example : fulfillsPolicyDuties true true true true = true := by decide
example : fulfillsPolicyDuties true true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市低空经济促进条例»
