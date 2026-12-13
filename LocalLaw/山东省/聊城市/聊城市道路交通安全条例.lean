import Std

/- 《聊城市道路交通安全条例》
聊城市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2021-12-03
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市道路交通安全条例»

/- 原文
第三条　道路交通安全工作贯彻以人为本、安全第一的理念，遵循科学规划、依法治理、社会参与、高效便民的原则，实现与城乡建设相协调，与经济社会发展相适应。
-/

/- 道路交通安全工作原则。同时检查以人为本、安全第一、科学规划、依法治理、社会参与、高效便民，以及城乡建设协调和经济社会发展适应。 -/
def trafficGovernance (peopleFirst safetyFirst scientificPlanning lawfulGovernance publicParticipation efficientService alignedWithUrbanRuralDevelopment alignedWithEconomicSocialDevelopment : Bool) : Bool :=
  peopleFirst && safetyFirst && scientificPlanning && lawfulGovernance && publicParticipation && efficientService && alignedWithUrbanRuralDevelopment && alignedWithEconomicSocialDevelopment

theorem trafficGovernance_requires_peopleFirst (safetyFirst scientificPlanning lawfulGovernance publicParticipation efficientService alignedWithUrbanRuralDevelopment alignedWithEconomicSocialDevelopment : Bool) :
    trafficGovernance false safetyFirst scientificPlanning lawfulGovernance publicParticipation efficientService alignedWithUrbanRuralDevelopment alignedWithEconomicSocialDevelopment = false := by
  rfl

example : trafficGovernance true true true true true true true true = true := by decide
example : trafficGovernance false true true true true true true true = false := by decide

/- 原文
第四条　优先发展城乡公共交通，规划建设立体交通和智能交通，建立城市慢行交通系统，完善绿色交通体系。
-/

/- 交通体系发展方向。同时检查公共交通优先、立体交通和智能交通规划建设、城市慢行系统及绿色交通体系。 -/
def transportDevelopment (publicTransitPriority layeredTransport smartTransport slowMobility greenTransport : Bool) : Bool :=
  publicTransitPriority && layeredTransport && smartTransport && slowMobility && greenTransport

theorem transportDevelopment_requires_publicTransit (layeredTransport smartTransport slowMobility greenTransport : Bool) :
    transportDevelopment false layeredTransport smartTransport slowMobility greenTransport = false := by
  rfl

example : transportDevelopment true true true true true = true := by decide
example : transportDevelopment false true true true true = false := by decide

/- 原文
第三十九条　遇有开启警报器、标志灯具等执行紧急任务的警车、消防车、救护车、工程救险车，其他车辆和行人应当按照下列规定让行：
（一）其他车辆向右侧变更车道或者靠道路右侧通行；
（二）靠右侧停在安全的地方等待执行紧急任务的车辆通过后再通行；
（三）通过交叉路口时，等待执行紧急任务的车辆通过后再通行。
-/

/- 紧急任务车辆让行。以列举车辆执行紧急任务并发出警示为触发条件。对其他车辆检查向右变更车道或靠右通行，并分别检查安全靠右停车等待及路口等待规定。 -/
def mustWaitAtIntersection (listedVehicle emergencyTask warningSignal hasPassed : Bool) : Bool :=
  listedVehicle && emergencyTask && warningSignal && !hasPassed

theorem mustWaitAtIntersection_before_passage :
    mustWaitAtIntersection true true true false = true := by decide

example : mustWaitAtIntersection true true true false = true := by decide
example : mustWaitAtIntersection true true true true = false := by decide
example : mustWaitAtIntersection true false true false = false := by decide


def otherVehicleKeepsRight (changesLaneToRight travelsOnRight : Bool) : Bool :=
  changesLaneToRight || travelsOnRight

def safeRightSideWait (stopsOnRight safePlace resumesBeforePassage : Bool) : Bool :=
  stopsOnRight && safePlace && !resumesBeforePassage

example : otherVehicleKeepsRight true false = true := by decide
example : otherVehicleKeepsRight false false = false := by decide
example : safeRightSideWait true true false = true := by decide
example : safeRightSideWait true true true = false := by decide

/- 原文
第四十五条　乘车人不得乘坐明知驾驶人未取得驾驶证或者饮酒、服用国家管制的精神药品或者麻醉药品后驾驶的机动车。
-/

/- 乘车人的禁止情形。四类驾驶人状态中有任何一类为乘车人明知，即不得乘坐。 -/
def rideProhibited (knownUnlicensed knownAfterAlcohol knownAfterControlledPsychotropic knownAfterNarcotic : Bool) : Bool :=
  knownUnlicensed || knownAfterAlcohol || knownAfterControlledPsychotropic || knownAfterNarcotic

theorem rideProhibited_when_known_unlicensed (alcohol psychotropic narcotic : Bool) :
    rideProhibited true alcohol psychotropic narcotic = true := by rfl

example : rideProhibited false false true false = true := by decide
example : rideProhibited false false false false = false := by decide

/- 原文
第六十九条　违反本条例第十八条规定，强迫、指使他人饮酒、服用国家管制的精神药品或者麻醉药品后驾驶机动车的，处一千元罚款。
强迫、指使他人饮酒、服用国家管制的精神药品或者麻醉药品后驾驶营运机动车的，处二千元罚款。
-/

/- 强迫或指使他人驾驶的罚款。有强迫或指使行为且有条文列举的驾驶情形时，驾驶营运机动车按二千元计，其他机动车按一千元计。 -/
def drivingFine (coerced directed listedDriving commercial : Bool) : Option Nat :=
  if (coerced || directed) && listedDriving then
    some (if commercial then 2000 else 1000)
  else
    none

theorem drivingFine_for_directing_commercial_driving :
    drivingFine false true true true = some 2000 := by decide

example : drivingFine true false true false = some 1000 := by decide
example : drivingFine true true false true = none := by decide

/- 原文
第八十三条　本条例下列用语的含义为：
（一）"电动自行车"，是指以车载蓄电池作为辅助能源，具备脚踏骑行功能和电助动或者电驱动功能的两轮自行车。
（二）"三轮车""四轮车"，是指未列入《道路机动车辆生产企业及产品公告》目录，以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于客运经营、运送物品以及进行工程专项作业的轮式车辆。
（三）"道路交通安全设施"，是指道路交通信号系统、交通标志、交通标线、交通隔离物、安全岛和服务于交通管理的辅助设施。辅助设施包括交通监控系统、交通信息诱导系统、交通通讯系统、非现场执法系统（固定式电子警察），以及地下附属管线设施、交通岗亭等。
（四）"轻微道路交通事故"，是指机动车在道路上发生没有人员伤亡，仅造成轻微财产损失（单车车辆损失约在二千元以下），车辆可以移动的道路交通事故。
-/

/- 车辆、交通安全设施及轻微事故定义。电动自行车须满足两轮、车载蓄电池作为辅助能源、脚踏骑行以及电助动或电驱动。轻微道路交通事故须系机动车在道路上发生且无人伤亡，仅有轻微财产损失，车辆可移动。以输入表示原文所称轻微财产损失，保留约数判断。 三轮车与四轮车按轮数、公告目录、动力、道路行驶和列举用途识别。交通安全设施以原文所列类别识别。 -/
def electricBicycle (wheels : Nat) (onboardAuxiliaryBattery supportsPedaling electricAssist electricDrive : Bool) : Bool :=
  wheels == 2 && onboardAuxiliaryBattery && supportsPedaling && (electricAssist || electricDrive)

def minorRoadAccident (motorVehicle onRoad hasCasualties onlyMinorPropertyLoss movable : Bool) : Bool :=
  motorVehicle && onRoad && !hasCasualties && onlyMinorPropertyLoss && movable

theorem minorRoadAccident_excludes_casualties (onlyMinorPropertyLoss movable : Bool) :
    minorRoadAccident true true true onlyMinorPropertyLoss movable = false := by rfl

example : electricBicycle 2 true true false true = true := by decide
example : electricBicycle 2 true false true true = false := by decide
example : minorRoadAccident true true false true true = true := by decide
example : minorRoadAccident true true false true false = false := by decide
def regulatedThreeOrFourWheeler (wheels : Nat)
    (inAnnouncement poweredOrTowed travelsOnRoad listedUse : Bool) : Bool :=
  (wheels == 3 || wheels == 4) && !inAnnouncement && poweredOrTowed && travelsOnRoad && listedUse

def isRoadTrafficSafetyFacility
    (signalSystem signs markings separation safetyIsland trafficManagementAuxiliary : Bool) : Bool :=
  signalSystem || signs || markings || separation || safetyIsland || trafficManagementAuxiliary

example : regulatedThreeOrFourWheeler 3 false true true true = true := by decide
example : regulatedThreeOrFourWheeler 4 true true true true = false := by decide
example : isRoadTrafficSafetyFacility false false false false true false = true := by decide
example : isRoadTrafficSafetyFacility false false false false false false = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市道路交通安全条例»
