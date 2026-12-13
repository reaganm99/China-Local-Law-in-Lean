import Std

/- 《歙县徽州古城保护条例》
黄山市人民代表大会常务委员会 · 施行日 2016-11-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
-/

namespace LocalLaw.«安徽省».«黄山市».«歙县徽州古城保护条例»

/- 原文
第十九条　徽州古城保护范围内，不符合保护规划以及修建性详细规划的建筑和设施，应当按照规划的要求逐步改造或者拆除。
-/

/- 保护范围内建筑和设施的逐步改造或拆除。对不符合保护规划以及修建性详细规划的建筑和设施，按规划要求逐步改造或拆除。 -/
def gradualAlterationOrRemoval (inProtectionArea failsPlanningRequirements : Bool) : Bool :=
  inProtectionArea && failsPlanningRequirements

theorem requiresGradualAlterationOrRemoval (inProtectionArea failsPlanningRequirements : Bool)
    (area : inProtectionArea = true) (noncompliant : failsPlanningRequirements = true) :
    gradualAlterationOrRemoval inProtectionArea failsPlanningRequirements = true := by
  simp [gradualAlterationOrRemoval, area, noncompliant]

example : gradualAlterationOrRemoval true true = true := by decide
example : gradualAlterationOrRemoval false true = false := by decide

/- 原文
第二十六条　徽州古城核心保护区内的中和街、斗山街、大北街、小北街、打箍井街、渔梁街为机动车禁行区域，公安、消防、救护、抢险等特殊车辆除外，其他机动车未经批准不得通行。电动车、自行车、人力三轮车等非机动车在限定时间不得骑行。
经批准的机动车应当按限定的路线、时间、载荷通行。
-/

/- 六条街的普通机动车通行。六条指定街道内，特殊车辆除外，未经批准的机动车不得通行。 -/
def motorVehiclePassageProhibited (onListedStreet specialVehicle approved : Bool) : Bool :=
  onListedStreet && !specialVehicle && !approved

theorem unapprovedOrdinaryMotorVehicleProhibited (onListedStreet specialVehicle approved : Bool)
    (street : onListedStreet = true) (ordinary : specialVehicle = false)
    (unapproved : approved = false) :
    motorVehiclePassageProhibited onListedStreet specialVehicle approved = true := by
  simp [motorVehiclePassageProhibited, street, ordinary, unapproved]

example : motorVehiclePassageProhibited true false false = true := by decide
example : motorVehiclePassageProhibited true true false = false := by decide
example : motorVehiclePassageProhibited true false true = false := by decide

end LocalLaw.«安徽省».«黄山市».«歙县徽州古城保护条例»
