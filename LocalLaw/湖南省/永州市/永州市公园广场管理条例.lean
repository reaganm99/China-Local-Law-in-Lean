import Std

/- 《永州市公园广场管理条例》
永州市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
-/

namespace LocalLaw.«湖南省».«永州市».«永州市公园广场管理条例»

/- 原文
第十条　公园和广场的用地范围与性质应当严格保护，非经法定的规划修改程序批准，任何单位和个人不得擅自改变。
-/

/- 公园广场用地变更。未依法获批规划修改时，禁止擅自变更公园和广场用地范围或性质 -/
def unapprovedLandChange (changesExtent changesNature planningApproval : Bool) : Bool :=
  !planningApproval && (changesExtent || changesNature)

theorem planningApprovalExcludesProhibition (changesExtent changesNature : Bool) :
    unapprovedLandChange changesExtent changesNature true = false := rfl

example : unapprovedLandChange false true false = true := by decide
example : unapprovedLandChange true true true = false := by decide

/- 原文
第十四条　除老、幼、病、残者专用的非机动车，执行公务的公安、消防、救护、抢险等特种车辆外，其他车辆不得进入公园或者广场内停车场（位）以外的区域。
-/

/- 车辆进入停车场位以外区域。老幼病残者专用的非机动车和执行公务的特种车辆不受本条车辆禁入规则限制 -/
def vehicleEntryForbidden (entersNonParkingArea dedicatedNonMotor officialSpecial : Bool) : Bool :=
  !(dedicatedNonMotor || officialSpecial) && entersNonParkingArea

theorem officialSpecialVehicleExcepted (entersNonParkingArea dedicatedNonMotor : Bool) :
    vehicleEntryForbidden entersNonParkingArea dedicatedNonMotor true = false := by
  cases dedicatedNonMotor <;> rfl

example : vehicleEntryForbidden true false false = true := by decide
example : vehicleEntryForbidden true true false = false := by decide

/- 原文
第二十三条　违反本条例第十四条规定的，由城市管理主管部门对车辆驾驶人给予警告，责令改正；拒不改正的，对非机动车驾驶人处五十元罚款，对机动车驾驶人处二百元罚款。
-/

/- 违反第十四条的处理。违反第十四条时予以警告并责令改正。拒不改正的，机动车驾驶人罚款二百元，非机动车驾驶人罚款五十元 -/
inductive VehicleEntryPenalty where
  | noAction
  | warningAndCorrection
  | fine (yuan : Nat)
  deriving DecidableEq

def vehicleEntryPenalty (violated refusedCorrection motorVehicle : Bool) : VehicleEntryPenalty :=
  if !violated then .noAction
  else if !refusedCorrection then .warningAndCorrection
  else if motorVehicle then .fine 200
  else .fine 50

theorem warningWithoutRefusal (motorVehicle : Bool) :
    vehicleEntryPenalty true false motorVehicle = .warningAndCorrection := rfl

example : vehicleEntryPenalty true true true = .fine 200 := by decide
example : vehicleEntryPenalty true true false = .fine 50 := by decide
example : vehicleEntryPenalty false true true = .noAction := by decide

end LocalLaw.«湖南省».«永州市».«永州市公园广场管理条例»
