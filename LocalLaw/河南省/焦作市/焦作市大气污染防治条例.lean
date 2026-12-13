import Std

/- 《焦作市大气污染防治条例》
焦作市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市大气污染防治条例»

/- 原文
第十九条　市、县（市、区）人民政府应当优化路网布局，优先发展公共交通，加强城市步行和自行车交通系统建设，引导公众低碳、环保出行。
公安机关交通管理部门应当加强智能交通管理系统建设，科学设置道路交通信号，加强道路交通管理，提高通行效率，减少机动车因怠速或者低速行驶造成的大气污染物排放。
-/

/- 地方政府的低碳交通职责。地方政府应优化路网布局、优先发展公共交通、加强城市步行和自行车交通系统建设，并引导低碳环保出行。 -/
def lowCarbonTransportDutiesMet (network transit walking cycling guidance : Bool) : Bool :=
  network && transit && walking && cycling && guidance

theorem walkingNetworkAloneInsufficient (network transit guidance : Bool) :
    lowCarbonTransportDutiesMet network transit true false guidance = false := by
  simp [lowCarbonTransportDutiesMet]

example : lowCarbonTransportDutiesMet true true true true true = true := by decide
example : lowCarbonTransportDutiesMet true false true true true = false := by decide

/- 原文
第二十二条　市人民政府可以划定禁止或者限制重型柴油车通行的区域。
确因需要在禁止或者限制通行的路段行驶的农副产品运输、物流配送、建筑工程、油品配送、市容环卫等符合环保要求的车辆，应当到公安机关交通管理部门办理通行手续，并按照指定的时间、路线行驶。
-/

/- 重型柴油车禁限行路段的必要通行手续。对确有必要在禁限行路段行驶的符合环保要求车辆，核对办理通行手续及按指定时间、路线行驶。假设用途属于条款涵盖的运输或作业。 -/
def restrictedRoadRequirementsMet (restricted necessary environmental paperwork assignedTime assignedRoute : Bool) : Bool :=
  !(restricted && necessary && environmental) || (paperwork && assignedTime && assignedRoute)

theorem restrictedRoadRequiresAssignedRoute :
    restrictedRoadRequirementsMet true true true true true false = false := by
  decide

example : restrictedRoadRequirementsMet true true true true true true = true := by decide
example : restrictedRoadRequirementsMet true true true false true true = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市大气污染防治条例»
