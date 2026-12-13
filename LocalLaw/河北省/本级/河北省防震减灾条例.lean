import Std

/- 《河北省防震减灾条例》
河北省人民代表大会常务委员会 · 索引公布日 2020-07-30，施行日 2020-07-30
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
-/

namespace LocalLaw.«河北省».«本级».«河北省防震减灾条例»

/- 原文
第十八条　地震预报意见实行统一发布制度。本省行政区域内的地震预报意见，由省人民政府按照国家规定的程序发布。
新闻媒体报道与地震预报有关的信息，应当以国务院或者省人民政府发布的地震预报意见为准。
-/

/- 媒体报道依据。新闻媒体报道地震预报相关信息时，应以国务院或者省人民政府发布的预报意见为准 -/
def forecastReportingComplies (relatedReport stateCouncilBasis provincialBasis : Bool) : Bool :=
  !relatedReport || stateCouncilBasis || provincialBasis

theorem provincialBasisRequired {provincialBasis : Bool}
    (complies : forecastReportingComplies true false provincialBasis = true) :
    provincialBasis = true := by
  simpa [forecastReportingComplies] using complies

example : forecastReportingComplies true false true = true := by decide
example : forecastReportingComplies true false false = false := by decide

/- 原文
第四十一条　非地震灾区的县级以上人民政府根据震情和灾情，应当组织和动员社会力量对地震灾区及时提供援助。
-/

/- 援助义务的政府范围。该条要求非地震灾区的县级以上人民政府根据震情和灾情组织、动员社会力量及时援助地震灾区 -/
def isAidDutyAuthority (outsideDisasterArea countyLevelOrAbove : Bool) : Bool :=
  outsideDisasterArea && countyLevelOrAbove

theorem disasterAreaGovernmentOutsideScope (countyLevelOrAbove : Bool) :
    isAidDutyAuthority false countyLevelOrAbove = false := by
  rfl

example : isAidDutyAuthority true true = true := by decide
example : isAidDutyAuthority true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省防震减灾条例»
