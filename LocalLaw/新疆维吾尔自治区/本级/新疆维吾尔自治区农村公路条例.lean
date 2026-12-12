import Std

/- 《新疆维吾尔自治区农村公路条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-06-03，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农村公路条例»

/- 原文
第十二条　农村公路建设应当符合农村公路规划。
县（市、区）人民政府交通运输主管部门组织实施农村公路建设项目的，应当会同有关部门编制农村公路建设项目年度计划，报本级人民政府批准，并报州、市（地）人民政府（行政公署）交通运输主管部门备案。
有关部门利用项目资金或者单位和个人自筹资金实施农村公路建设项目的，农村公路建设项目应当征求当地人民政府交通运输主管部门的意见。
-/

/- 县级交通运输主管部门组织实施的农村公路建设项目。项目须符合农村公路规划，并会同有关部门编制年度计划，报本级政府批准及上级交通运输主管部门备案。 -/
def countyProjectRequirements (matchesPlan jointAnnualPlan approved filed : Bool) : Bool :=
  matchesPlan && jointAnnualPlan && approved && filed

theorem countyProjectWithoutFilingFails (matchesPlan jointAnnualPlan approved : Bool) :
    countyProjectRequirements matchesPlan jointAnnualPlan approved false = false := by
  simp [countyProjectRequirements]

example : countyProjectRequirements true true true true = true := by decide
example : countyProjectRequirements true true true false = false := by decide

/- 原文
第三十四条　对农村公路及其附属设施造成破坏、损坏的，应当按照不低于农村公路原有的技术标准予以修复，或者按照破坏、损坏程度给予相应的赔偿或者补偿。
-/

/- 农村公路及其附属设施受损后的修复、赔偿或补偿。修复标准须不低于原有技术标准，或者按破坏、损坏程度给予相应赔偿或补偿。 -/
def roadDamageRemedy (repairMeetsOriginalStandard fittingDamages fittingCompensation : Bool) : Bool :=
  repairMeetsOriginalStandard || fittingDamages || fittingCompensation

theorem inadequateRepairWithoutPaymentFails :
    roadDamageRemedy false false false = false := by
  decide

example : roadDamageRemedy true false false = true := by decide
example : roadDamageRemedy false false true = true := by decide
example : roadDamageRemedy false false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农村公路条例»
