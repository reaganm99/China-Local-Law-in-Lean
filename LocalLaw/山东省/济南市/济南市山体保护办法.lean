import Std

/- 《济南市山体保护办法》
济南市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
-/

namespace LocalLaw.«山东省».«济南市».«济南市山体保护办法»

/- 原文
第十一条　山体保护规划主要内容包括：山体现状，保护原则、目标和主要任务，重点保护名录及保护控制线，一般保护名录及山体保护范围，管控措施。
-/

/- 全文。山体保护规划包含现状、目标、重点和一般范围及管控措施。 -/
def mountainPlanContents11 (mountainStatus principlesGoalsTasks keyListAndControlLines generalListAndExtent governanceMeasures : Bool) : Bool := mountainStatus && principlesGoalsTasks && keyListAndControlLines && generalListAndExtent && governanceMeasures
theorem mountainPlanContents11Positive : mountainPlanContents11 true true true true true = true := rfl
example : mountainPlanContents11 true true true true true = true := rfl
example : mountainPlanContents11 true true true false true = false := rfl

/- 原文
第三十六条　本办法规定的县、区人民政府职责适用于济南高新区管委会、济南市南部山区管委会。
-/

/- 全文。县区职责同样适用于高新区及南部山区管委会。 -/
def countyMountainDutiesExtend36 (countyDistrictDuty highTechCommittee southernMountainsCommittee : Bool) : Bool := countyDistrictDuty && (highTechCommittee || southernMountainsCommittee)
theorem countyMountainDutiesExtend36Positive : countyMountainDutiesExtend36 true false true = true := rfl
example : countyMountainDutiesExtend36 true false true = true := rfl
example : countyMountainDutiesExtend36 false false true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市山体保护办法»
