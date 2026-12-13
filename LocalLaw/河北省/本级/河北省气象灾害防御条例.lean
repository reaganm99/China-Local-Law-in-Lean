import Std

/- 《河北省气象灾害防御条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
-/

namespace LocalLaw.«河北省».«本级».«河北省气象灾害防御条例»

/- 原文
第十一条　县级以上人民政府有关部门编制土地利用、区域建设、海域开发、环境保护、交通运输、农业、林业、水利、旅游、能源、通信等规划，应当适应气象灾害防御的要求。
-/

/- 有关规划的气象灾害防御要求。县级以上人民政府有关部门编制条款所列领域等规划时，应当使规划适应气象灾害防御要求。 -/
def weatherDefenseRequired (atLeastCounty relevantDepartment drafting coveredDomain : Bool) : Bool :=
  atLeastCounty && relevantDepartment && drafting && coveredDomain

theorem coveredPlanningMustAccommodateWeatherDefense (drafting coveredDomain : Bool)
    (hDrafting : drafting = true) (hDomain : coveredDomain = true) :
    weatherDefenseRequired true true drafting coveredDomain = true := by
  simp [weatherDefenseRequired, hDrafting, hDomain]

example : weatherDefenseRequired true true true true = true := by decide
example : weatherDefenseRequired false true true true = false := by decide
example : weatherDefenseRequired true true false true = false := by decide

/- 原文
第三十九条　县级以上人民政府气象主管机构所属的气象台站在气象灾害影响不再扩大或者趋于减轻时，适时变更或者解除气象灾害预警信息。
-/

/- 气象预警变更或解除。县级以上气象主管机构所属气象台站，应在灾害影响不再扩大或者趋于减轻时适时变更或者解除预警信息。 -/
def timelyWarningActionRequired (stationOfCountyOrHigher stoppedExpanding easing : Bool) : Bool :=
  stationOfCountyOrHigher && (stoppedExpanding || easing)

theorem eitherWeatherTrendTriggersWarningDuty (stoppedExpanding easing : Bool)
    (hTrend : stoppedExpanding = true ∨ easing = true) :
    timelyWarningActionRequired true stoppedExpanding easing = true := by
  rcases hTrend with h | h
  · simp [timelyWarningActionRequired, h]
  · simp [timelyWarningActionRequired, h]

example : timelyWarningActionRequired true true false = true := by decide
example : timelyWarningActionRequired true false true = true := by decide
example : timelyWarningActionRequired true false false = false := by decide
example : timelyWarningActionRequired false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省气象灾害防御条例»
