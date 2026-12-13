import Std

/- 《山西省气象条例》
山西省人民代表大会常务委员会 · 索引公布日 1998-09-29，施行日 1998-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
-/

namespace LocalLaw.«山西省».«本级».«山西省气象条例»

/- 原文
第五条　县级以上人民政府应加强对气象工作的领导和气象基础设施的建设，将地方气象事业项目所需基本建设投资、气象事业经费分别纳入本级国民经济和社会发展计划及财政预算，并逐步增加对气象科学研究的投资。地方规定的津贴、补贴应由当地政府统筹安排解决。
-/

/- 气象事业项目投入。县级以上政府须将地方气象事业项目所需基本建设投资纳入本级国民经济和社会发展计划，将气象事业经费纳入本级财政预算。 -/
def weatherFundingAllocation (capitalInDevelopmentPlan operatingInBudget : Bool) : Bool :=
  capitalInDevelopmentPlan && operatingInBudget

theorem weatherFundingRequiresBothAllocations (capitalInDevelopmentPlan operatingInBudget : Bool) :
    weatherFundingAllocation capitalInDevelopmentPlan operatingInBudget = true ↔
      capitalInDevelopmentPlan = true ∧ operatingInBudget = true := by
  simp [weatherFundingAllocation]

example : weatherFundingAllocation true true = true := by decide
example : weatherFundingAllocation false true = false := by decide
example : weatherFundingAllocation true false = false := by decide

/- 原文
第十四条　无线寻呼系统、声讯服务系统、计算机网络、电子屏幕等媒体，在经营活动中传播的气象预报和灾害性天气警报，必须是当地气象主管部门所属台站直接提供的适时气象信息。
-/

/- 媒体经营活动中的气象信息传播。在条文所列媒体的经营活动中传播气象预报及灾害性天气警报时，信息应由当地气象主管部门所属台站直接提供，且须适时。 -/
def mediaWeatherInformation (directFromLocalAuthorityStation timely : Bool) : Bool :=
  directFromLocalAuthorityStation && timely

theorem mediaWeatherInformationRequiresStationAndTimeliness
    (directFromLocalAuthorityStation timely : Bool) :
    mediaWeatherInformation directFromLocalAuthorityStation timely = true ↔
      directFromLocalAuthorityStation = true ∧ timely = true := by
  simp [mediaWeatherInformation]

example : mediaWeatherInformation true true = true := by decide
example : mediaWeatherInformation true false = false := by decide
example : mediaWeatherInformation false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省气象条例»
