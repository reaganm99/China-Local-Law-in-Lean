import Std

/- 《大同市煤炭资源保护办法》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
-/

namespace LocalLaw.«山西省».«大同市».«大同市煤炭资源保护办法»

/- 原文
第十四条　对与煤炭资源共生 、伴生的高岭岩 、煤矸石、煤泥、煤层气和矿井水等矿产资源， 煤炭矿山企业应当综合回收利用或者采取保护措施。
-/

/- 煤炭矿山企业对共生、伴生矿产资源的处置。对共生、伴生矿产资源，可以通过综合回收利用或者采取保护措施满足条文要求。 -/
def associatedResourceHandling (associatedOrCoexisting recovered protectiveMeasures : Bool) : Bool :=
  !associatedOrCoexisting || recovered || protectiveMeasures

theorem associatedResourceNeedsProtectionWithoutRecovery (protectiveMeasures : Bool) :
    associatedResourceHandling true false protectiveMeasures = protectiveMeasures := by
  cases protectiveMeasures <;> decide

example : associatedResourceHandling true true false = true := by decide
example : associatedResourceHandling true false true = true := by decide
example : associatedResourceHandling true false false = false := by decide

/- 原文
第二十五条　在煤矿区进行铁路、高等级公路、工厂、水库、输油管道、输电线路和各种大型建筑物或者建筑群等可能压覆煤炭资源的工程建设的，建设单位应当在建设项目可行性研究阶段向县（区）规划和自然资源主管部门提出申请，县（区）、市规划和自然资源主管部门签署意见后，按有关规定报批。
-/

/- 煤矿区可能压覆煤炭资源的建设项目。建设单位在可行性研究阶段向县（区）主管部门申请，由县（区）和市主管部门签署意见后按规定报批。 -/
def coalCoveringProjectRoute
    (inCoalArea mayCoverCoal appliedAtFeasibilityToCounty
      countyOpinion cityOpinion submittedAfterOpinionsUnderRules : Bool) : Bool :=
  !(inCoalArea && mayCoverCoal) ||
    (appliedAtFeasibilityToCounty && countyOpinion && cityOpinion &&
      submittedAfterOpinionsUnderRules)

theorem coalCoveringProjectNeedsCityOpinion (submitted : Bool) :
    coalCoveringProjectRoute true true true true false submitted = false := by
  cases submitted <;> decide

example : coalCoveringProjectRoute true true true true true true = true := by decide
example : coalCoveringProjectRoute true true false true true true = false := by decide
example : coalCoveringProjectRoute true true true true true false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市煤炭资源保护办法»
