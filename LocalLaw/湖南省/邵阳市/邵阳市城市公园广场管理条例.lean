import Std

/- 《邵阳市城市公园广场管理条例》
邵阳市人民代表大会常务委员会 · 索引公布日 2026-11-01，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
-/

namespace LocalLaw.«湖南省».«邵阳市».«邵阳市城市公园广场管理条例»

/- 原文
第十四条　禁止在城市公园、广场内焚烧杂物及产生有毒有害气体的物质，禁止向城市公园、广场内倾倒、抛洒废弃物或者排放污水、废水、废气、烟尘。
-/

/- 城市公园、广场内的焚烧、废弃物处置与排放。禁止在园内焚烧杂物或产生有毒有害气体的物质，以及向园内倾倒、抛洒废弃物或排放条文列举的污染物。 -/
def pollutingConductProhibited
    (targetsPark burnsMisc burnsHarmful dumpsWaste scattersWaste
      emitsSewage emitsWastewater emitsWasteGas emitsSmokeDust : Bool) : Bool :=
  targetsPark && (burnsMisc || burnsHarmful || dumpsWaste || scattersWaste ||
    emitsSewage || emitsWastewater || emitsWasteGas || emitsSmokeDust)

theorem harmfulBurningProhibited :
    pollutingConductProhibited true false true false false false false false false = true := by
  rfl

example : pollutingConductProhibited true false false false false false false false true = true := by
  rfl
example : pollutingConductProhibited false true true true true true true true true = false := by
  rfl

/- 原文
第十六条　禁止电动自行车和机动车进入城市公园、广场停车场以外的区域，但下列车辆除外：
（一）老、幼、病、残者专用的非机动车；
（二）正在执行任务的警车、消防车、救护车、工程救险车，以及电力、水务及通信等作业车辆；
（三）驻园单位公务车辆，执行环卫、养护等园内管理任务车辆，公园观光车辆。
允许进入城市公园、广场的车辆，应当按照管理机构的要求行驶和停放。
-/

/- 公园广场停车场之外的车辆进入限制与获准车辆管理。停车场以外禁止电动自行车和机动车进入，法定例外车辆除外。获准进入的车辆按管理机构要求行驶和停放。 -/
def vehicleEntryProhibited
    (outsideParking electricBicycle motorVehicle listedException : Bool) : Bool :=
  outsideParking && (electricBicycle || motorVehicle) && !listedException

def admittedVehicleComplies (admitted followsDriving followsParking : Bool) : Bool :=
  !admitted || (followsDriving && followsParking)

theorem listedVehicleException (outsideParking electricBicycle motorVehicle : Bool) :
    vehicleEntryProhibited outsideParking electricBicycle motorVehicle true = false := by
  cases outsideParking <;> cases electricBicycle <;> cases motorVehicle <;> rfl

example : vehicleEntryProhibited true true false false = true := by rfl
example : vehicleEntryProhibited false true false false = false := by rfl
example : admittedVehicleComplies true true false = false := by rfl
example : admittedVehicleComplies true true true = true := by rfl

/- 原文
第十七条　禁止携带犬类或者其他具有攻击性的宠物进入城市综合公园和管理机构禁止进入的其他城市公园、广场。
携带宠物进入准入的城市公园、广场时，应当以牵引等方式有效管护，不得妨碍和危害他人，并及时清理排泄物。
管理机构应当在城市公园、广场设置告示牌，告知宠物入园的禁止事项或者相关注意事项。
-/

/- 公园广场的宠物准入与携带人义务。城市综合公园或管理机构禁止进入的其他城市公园、广场禁止携带犬类或其他攻击性宠物。携带宠物进入准入地点须有效管护，不得妨碍或危害他人，并及时清理排泄物。 -/
def petEntryProhibited
    (comprehensivePark otherParkWithBan dog otherAggressivePet : Bool) : Bool :=
  (comprehensivePark || otherParkWithBan) && (dog || otherAggressivePet)

def petKeeperComplies
    (effectiveControl obstructs harms timelyCleanup : Bool) : Bool :=
  effectiveControl && !obstructs && !harms && timelyCleanup

theorem harmDefeatsPetCompliance (effectiveControl obstructs timelyCleanup : Bool) :
    petKeeperComplies effectiveControl obstructs true timelyCleanup = false := by
  cases effectiveControl <;> cases obstructs <;> cases timelyCleanup <;> rfl

example : petEntryProhibited false true false true = true := by rfl
example : petEntryProhibited false false true false = false := by rfl
example : petKeeperComplies true false false true = true := by rfl
example : petKeeperComplies true true false true = false := by rfl

end LocalLaw.«湖南省».«邵阳市».«邵阳市城市公园广场管理条例»
