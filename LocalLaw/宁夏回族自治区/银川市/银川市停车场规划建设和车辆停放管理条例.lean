import Std

/- 《银川市停车场规划建设和车辆停放管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2025-08-14，施行日 2025-08-14
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市停车场规划建设和车辆停放管理条例»

/- 原文
第二条　本市行政区域内停车场的规划建设和车辆停放管理适用本条例。
公共交通、道路客货运输、危险化学品运输等机动车辆的专用停车场，不适用本条例。
-/

/- 停车条例适用范围及专用场排除。位于本市行政区域、涉及停车场规划建设或车辆停放管理、不属于条文排除的专用停车场均应满足。 -/
def parkingRegulationScope (withinMunicipality parkingPlanningConstructionOrManagement outsideDedicatedParkingException : Bool) : Bool :=
  withinMunicipality && parkingPlanningConstructionOrManagement && outsideDedicatedParkingException

theorem parkingRegulationScope_iff (withinMunicipality parkingPlanningConstructionOrManagement outsideDedicatedParkingException : Bool) :
    parkingRegulationScope withinMunicipality parkingPlanningConstructionOrManagement outsideDedicatedParkingException = true ↔ withinMunicipality = true ∧ parkingPlanningConstructionOrManagement = true ∧ outsideDedicatedParkingException = true := by
  simp [parkingRegulationScope, Bool.and_eq_true, and_assoc]

example : parkingRegulationScope true true true = true := by decide
example : parkingRegulationScope false true true = false := by decide

/- 原文
第四十条　县（市）区城市管理主管部门施划非机动车道路临时停放区（点），并加强非机动车道路临时停放区（点）的日常管理。
-/

/- 城市管理主管部门两项工作。施划非机动车道路临时停放区、加强日常管理均应满足。 -/
def temporaryRoadParkingDuties (areasMarked dayToDayManagementStrengthened : Bool) : Bool :=
  areasMarked && dayToDayManagementStrengthened

theorem temporaryRoadParkingDuties_iff (areasMarked dayToDayManagementStrengthened : Bool) :
    temporaryRoadParkingDuties areasMarked dayToDayManagementStrengthened = true ↔ areasMarked = true ∧ dayToDayManagementStrengthened = true := by
  simp [temporaryRoadParkingDuties, Bool.and_eq_true]

example : temporaryRoadParkingDuties true true = true := by decide
example : temporaryRoadParkingDuties false true = false := by decide

/- 原文
第四十三条　沿街单位应当规范、有序停放非机动车，对在本单位的城市市容和环境卫生责任区内随意停放非机动车的，应当予以劝阻，引导行为人停放至非机动车停放区（点）。
-/

/- 责任区内随意停放的处置。予以劝阻、引导行为人停放至非机动车停放区均应满足。 -/
def irregularParkingResponse (improperParkingDiscouraged personDirectedToParkingArea : Bool) : Bool :=
  improperParkingDiscouraged && personDirectedToParkingArea

theorem irregularParkingResponse_iff (improperParkingDiscouraged personDirectedToParkingArea : Bool) :
    irregularParkingResponse improperParkingDiscouraged personDirectedToParkingArea = true ↔ improperParkingDiscouraged = true ∧ personDirectedToParkingArea = true := by
  simp [irregularParkingResponse, Bool.and_eq_true]

example : irregularParkingResponse true true = true := by decide
example : irregularParkingResponse false true = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市停车场规划建设和车辆停放管理条例»
