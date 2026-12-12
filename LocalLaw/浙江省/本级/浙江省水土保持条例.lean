import Std

/- 《浙江省水土保持条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
-/

namespace LocalLaw.«浙江省».«本级».«浙江省水土保持条例»

/- 原文
第六条　省人民政府水行政主管部门应当每五年组织一次全省水土流失调查，对重点区域可以根据需要开展调查，调查结果向社会公告。
水土流失调查结果公告应当包含下列主要内容:
（一）水土流失面积、侵蚀类型、分布状况和流失程度；
（二）水土流失成因、危害及其趋势；
（三）水土流失防治情况及其效益。
-/

/- 全省水土流失调查结果公告。公告涵盖水土流失现状、成因危害和趋势、防治情况及效益；三组内分别检查条文明列的内容。 -/
def erosionNoticeComplete
    (area erosionType distribution severity causes harms trend prevention benefits : Bool) : Bool :=
  area && erosionType && distribution && severity && causes && harms && trend && prevention && benefits

theorem missingTrendMakesNoticeIncomplete (prevention benefits : Bool) :
    erosionNoticeComplete true true true true true true false prevention benefits = false := by
  cases prevention <;> cases benefits <;> decide

example : erosionNoticeComplete true true true true true true true true true = true := by decide
example : erosionNoticeComplete true true false true true true true true true = false := by decide

/- 原文
第二十三条　依照本条例第十九条规定需要编制水土保持方案报告书、报告表的生产建设项目，生产建设单位未编制水土保持方案或者水土保持方案未经批准的，生产建设项目不得开工建设。
-/

/- 生产建设项目开工前的水土保持方案。使用第十九条规定的方案编制义务作为前提；需要编制的项目必须已编制且批准，才通过本条开工限制。 -/
def passesSoilPlanRequirement (requiresPlan prepared approved : Bool) : Bool :=
  !requiresPlan || (prepared && approved)

theorem requiredPlanNeedsPreparationAndApproval (prepared approved : Bool) :
    passesSoilPlanRequirement true prepared approved = true ↔ prepared = true ∧ approved = true := by
  cases prepared <;> cases approved <;> decide

example : passesSoilPlanRequirement true true false = false := by decide
example : passesSoilPlanRequirement true true true = true := by decide
example : passesSoilPlanRequirement false false false = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省水土保持条例»
