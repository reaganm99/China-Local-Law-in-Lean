import Std

/- 《芜湖市城市管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2025-12-12，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市城市管理条例»

/- 原文
第十五条　游客应当文明游园，遵守公园管理规定，爱护园内动植物和设施，保护公园环境。
除下列车辆外，其他车辆未经公园管理单位允许，不得进入公园：
（一）老、弱、病、残专用轮椅车，婴幼儿手推车；
（二）公园内专用观光车辆；
（三）公园内施工、养护等作业车辆；
（四）执行任务的公安、消防、救护、抢险等特种车辆以及其他执行公务的车辆。
设有自行车道的公园，应当允许未安装动力装置的自行车进入。
允许进入公园的车辆，应当按照规定的速度和路线行驶，并在指定地点停放。执行紧急任务的特种车辆除外。
-/

/- 第三款、第四款。有自行车道的公园须允许未安装动力装置的自行车进入。获准进入的车辆须依规行驶停放，执行紧急任务的特种车辆除外。 -/
def mustAdmitBicycle (hasBikeLane hasPowerDevice : Bool) : Bool :=
  hasBikeLane && !hasPowerDevice

def mustFollowParkTrafficRules (admitted emergencySpecialVehicle : Bool) : Bool :=
  admitted && !emergencySpecialVehicle

theorem unpoweredBicycleEntryCarriesTrafficDuties (hasBikeLane hasPowerDevice : Bool)
    (lane : hasBikeLane = true) (unpowered : hasPowerDevice = false) :
    mustAdmitBicycle hasBikeLane hasPowerDevice = true ∧
    mustFollowParkTrafficRules (mustAdmitBicycle hasBikeLane hasPowerDevice) false = true := by
  simp [mustAdmitBicycle, mustFollowParkTrafficRules, lane, unpowered]

example : mustAdmitBicycle true false = true := rfl
example : mustAdmitBicycle false false = false := rfl
example : mustAdmitBicycle true true = false := rfl
example : mustFollowParkTrafficRules true true = false := rfl

/- 原文
第三十四条　违反本条例第二十三条第一款规定，未在规定地点停放机动车的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离；机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处一百元罚款，并可以依法将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。
-/

/- 未在规定地点停放机动车的处理。违反第二十三条第一款时可以口头警告并令其驶离。驾驶人不在场或在场但拒绝立即驶离，且妨碍通行时处一百元罚款，并可依法拖移。 -/
def mayWarnAndOrderDeparture (parkedOutsideDesignatedPlace : Bool) : Bool :=
  parkedOutsideDesignatedPlace

def parkingFineYuan
    (parkedOutsideDesignatedPlace obstructsPassage driverPresent refusesDeparture : Bool) :
    Option Nat :=
  if parkedOutsideDesignatedPlace && obstructsPassage &&
      (!driverPresent || (driverPresent && refusesDeparture)) then
    some 100
  else
    none

theorem presentDriverWithoutRefusalHasNoFine
    (parkedOutsideDesignatedPlace obstructsPassage : Bool) :
    parkingFineYuan parkedOutsideDesignatedPlace obstructsPassage true false = none := by
  simp [parkingFineYuan]

example : parkingFineYuan true true false false = some 100 := rfl
example : parkingFineYuan true true true true = some 100 := rfl
example : parkingFineYuan true false true true = none := rfl
example : parkingFineYuan true true true false = none := rfl

end LocalLaw.«安徽省».«芜湖市».«芜湖市城市管理条例»
