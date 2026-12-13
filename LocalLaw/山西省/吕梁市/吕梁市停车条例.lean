import Std

/- 《吕梁市停车条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2022-12-13，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市停车条例»

/- 原文
第三十一条　非机动车驾驶人应当按照标志、标线标明的方向，将非机动车有序停放在非机动车停车设施内。
-/

/- 非机动车停车。停车地点、方向和秩序须同时合规 -/
def nonMotorParkingCompliant (insideFacility correctDirection orderly : Bool) : Bool :=
  insideFacility && correctDirection && orderly

theorem nonMotorParkingRejectsWrongDirection (insideFacility orderly : Bool) :
    nonMotorParkingCompliant insideFacility false orderly = false := by
  cases insideFacility <;> cases orderly <;> decide

example : nonMotorParkingCompliant true true true = true := by decide
example : nonMotorParkingCompliant true true false = false := by decide

/- 原文
第三十九条　违反本条例规定，在公共通行区域机动车不按规定停放，公安机关交通管理部门可以指出违法行为，并予以口头警告，责令改正；拒不改正的，按照下列规定处罚：
不在停车泊位内停放的，处一百元罚款，并可以拖移车辆到指定地点；
在停车泊位内不按规定时间、方向停放的，处一百元罚款，并可以拖移车辆到指定地点；
（三）在政府设置的免费停车设施内，车辆连续停放超过七十二小时的，处两百元罚款，并可以拖移车辆到指定地点。
-/

/- 第三项罚款条件。公共通行区域内机动车在政府设置的免费停车设施连续停放超过七十二小时，经责令仍拒不改正的处两百元罚款 -/
def freeParkingFine (publicPassage governmentFreeParking refusedCorrection : Bool)
    (hours : Nat) : Bool :=
  publicPassage && governmentFreeParking && refusedCorrection && decide (72 < hours)

theorem freeParkingNoFineAtSeventyTwo
    (publicPassage governmentFreeParking refusedCorrection : Bool) :
    freeParkingFine publicPassage governmentFreeParking refusedCorrection 72 = false := by
  cases publicPassage <;> cases governmentFreeParking <;> cases refusedCorrection <;> decide

example : freeParkingFine true true true 73 = true := by decide
example : freeParkingFine true true false 73 = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市停车条例»
