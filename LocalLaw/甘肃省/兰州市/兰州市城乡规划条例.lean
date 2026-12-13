import Std

/- 《兰州市城乡规划条例》
兰州市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2021-12-02
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市城乡规划条例»

/- 原文
第三十条　地下空间的开发和利用应当与本市经济和技术发展水平相适应，遵循统筹安排、综合开发、合理利用的原则，在符合城乡规划、保证公共安全的前提下，充分考虑防灾减灾、人民防空、地下交通和地下管线等需要，并履行规划审批手续。
-/

/- 地下空间开发利用规划审批。地下空间开发利用符合城乡规划和公共安全并考虑所列公共需要，依法履行审批手续 -/
def undergroundDevelopmentPlanningGate (undergroundDevelopment compatibleWithPlanning publicSafetyAdequate publicNeedsConsidered planningApproval : Bool) : Bool :=
  undergroundDevelopment && compatibleWithPlanning && publicSafetyAdequate && publicNeedsConsidered && planningApproval

theorem undergroundDevelopmentPlanningGateBoundary :
    undergroundDevelopmentPlanningGate true true true true true = true ∧ undergroundDevelopmentPlanningGate true true true true false = false := by decide

example : undergroundDevelopmentPlanningGate true true true true true = true := by decide
example : undergroundDevelopmentPlanningGate true true true true false = false := by decide

/- 原文
第七十九条　按照《甘肃省城乡规划条例》的规定和省人民政府的批准，红古区具有县的规划管理职责。
-/

/- 红古区县级规划职责。根据省条例及省政府批准，红古区承担县的规划管理职责 -/
def hongguCountyPlanningDuty (hongguDistrict planningAdministration provincialApproval : Bool) : Bool :=
  hongguDistrict && planningAdministration && provincialApproval

theorem hongguCountyPlanningDutyBoundary :
    hongguCountyPlanningDuty true true true = true ∧ hongguCountyPlanningDuty true true false = false := by decide

example : hongguCountyPlanningDuty true true true = true := by decide
example : hongguCountyPlanningDuty true true false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市城乡规划条例»
