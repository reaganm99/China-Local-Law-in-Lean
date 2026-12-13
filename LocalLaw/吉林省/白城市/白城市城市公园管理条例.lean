import Std

/- 《白城市城市公园管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2025-12-12，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
-/

namespace LocalLaw.«吉林省».«白城市».«白城市城市公园管理条例»

/- 原文
第二十条　车辆不得进入未设有相应专用车道的城市公园，下列车辆除外：
（一）老、幼、病、残者专用的非机动车；
（二）公园专用车辆；
（三）公园内施工、养护等作业车辆；
（四）执行任务的公安、消防、救护、抢险等特种车辆。
进入公园的车辆，应当按照规定的速度和路线行驶，并在指定地点停放。执行紧急任务的特种车辆除外。
-/

/- 城市公园车辆进入及入园后行驶、停放规则。无相应专用车道时，四类车辆可以适用入园例外。进入公园后，执行紧急任务的特种车辆适用行驶及停放例外。 -/
inductive ParkVehicle where
  | personalNonMotorized | parkService | parkWork | specialOnTask | specialOnUrgentTask | other

def parkEntryAllowed (dedicatedLane : Bool) : ParkVehicle → Bool
  | .other => dedicatedLane
  | _ => true

def parkDrivingAndParkingCompliant (vehicle : ParkVehicle)
    (prescribedSpeed prescribedRoute designatedParking : Bool) : Bool :=
  match vehicle with
  | .specialOnUrgentTask => true
  | _ => prescribedSpeed && prescribedRoute && designatedParking

theorem parkWorkVehicleMustFollowDrivingAndParkingRules
    (dedicatedLane speed route parking : Bool)
    (h : parkDrivingAndParkingCompliant .parkWork speed route parking = true) :
    parkEntryAllowed dedicatedLane .parkWork = true ∧
    speed = true ∧ route = true ∧ parking = true := by
  cases speed <;> cases route <;> cases parking <;>
    simp_all [parkEntryAllowed, parkDrivingAndParkingCompliant]

example : parkEntryAllowed false .other = false := rfl
example : parkDrivingAndParkingCompliant .specialOnUrgentTask false false false = true := rfl
example : parkDrivingAndParkingCompliant .specialOnTask true false true = false := rfl

end LocalLaw.«吉林省».«白城市».«白城市城市公园管理条例»
