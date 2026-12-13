import Std

/- 《枣庄市停车管理条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2024-01-29，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市停车管理条例»

/- 原文
第二十五条　除机械式立体停车场外，实行政府定价或者政府指导价的公共停车场，应当给予车辆不少于三十分钟的免费停放时间，医院、车站、机场、码头等配建停车场的免费停放时间应当适当延长。
军车、警车、消防车、救护车、工程抢险车、市政服务车等在执行公务时实行免费停放。
-/

/- 停车免费时段及公务车辆免费。非机械式立体公共停车场实行政府定价或政府指导价时应至少免费三十分钟，医院等配建停车场在适用基础义务时适当延长，列举及同类车辆执行公务时免费 -/
inductive ParkingPriceRegime where
  | governmentSet | governmentGuided | other

def minimumFreeParkingRequired
    (publicLot mechanicalVertical : Bool) (regime : ParkingPriceRegime) : Bool :=
  publicLot && !mechanicalVertical && (match regime with
    | .governmentSet | .governmentGuided => true
    | .other => false)

def freeParkingTimeCompliant
    (publicLot mechanicalVertical qualifyingAttachedLot : Bool) (regime : ParkingPriceRegime)
    (freeMinutes : Nat) (appropriatelyExtended : Bool) : Bool :=
  !minimumFreeParkingRequired publicLot mechanicalVertical regime ||
    (decide (30 ≤ freeMinutes) && (!qualifyingAttachedLot ||
      (decide (30 < freeMinutes) && appropriatelyExtended)))

def officialVehicleParkingFreeRequired (coveredVehicle carryingOutOfficialDuty : Bool) : Bool :=
  coveredVehicle && carryingOutOfficialDuty

theorem guidedPriceStationRequiresExtension :
    freeParkingTimeCompliant true false true .governmentGuided 30 false = false ∧
      officialVehicleParkingFreeRequired true true = true := by decide

example : freeParkingTimeCompliant true false false .governmentSet 30 false = true := by decide
example : freeParkingTimeCompliant true false false .governmentSet 29 false = false := by decide
example : freeParkingTimeCompliant true true false .governmentGuided 0 false = true := by decide
example : officialVehicleParkingFreeRequired true false = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市停车管理条例»
