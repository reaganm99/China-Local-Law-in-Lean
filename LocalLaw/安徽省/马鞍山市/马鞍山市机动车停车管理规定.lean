import Std

/- 《马鞍山市机动车停车管理规定》
马鞍山市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市机动车停车管理规定»

/- 原文
第二条　本规定适用于本市行政区域内的停车设施规划、建设和停车行为管理活动。
公共交通车辆、道路客货运输车辆、危险品运输车辆、工程运输车辆等专用车辆的停车管理，按照国家和省、市有关规定执行。
-/

/- 本市停车管理活动与专用车辆例外。本市停车设施规划、建设和停车行为纳入本规定，专用车辆停车管理依有关规定执行 -/
inductive ParkingActivity where
  | planning | construction | parking
  deriving DecidableEq

inductive ParkingRule where
  | thisProvision | relevantRules | outsideScope
  deriving DecidableEq

def parkingRule (inCity specialVehicle : Bool) (activity : ParkingActivity) : ParkingRule :=
  if !inCity then .outsideScope
  else if activity == .parking && specialVehicle then .relevantRules
  else .thisProvision

theorem specialParkingUsesApplicableRules :
    parkingRule true true .parking = .relevantRules := rfl

example : parkingRule true false .parking = .thisProvision := rfl
example : parkingRule false false .construction ≠ .thisProvision := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市机动车停车管理规定»
