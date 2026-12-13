import Std

/- 《阜新市城市机动车停车条例》
阜新市人民代表大会常务委员会 · 索引公布日 2024-08-26，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市城市机动车停车条例»

/- 原文
第二条　本市海州区、细河区、太平区、新邱区、清河门区城市机动车停车设施（以下简称停车设施）的规划、建设、管理和机动车停车行为的管理等活动，适用本条例。
-/

/- 列明市辖区内城市机动车停车活动的适用范围。五个列明市辖区内的城市机动车停车设施规划、建设、管理以及机动车停车行为管理适用本条例 -/
inductive ParkingDistrict where
  | haizhou | xihe | taiping | xinqiu | qinghemen | other
  deriving DecidableEq

def listedParkingDistrict : ParkingDistrict → Bool
  | .other => false
  | _ => true

inductive ParkingActivity where
  | facilityPlanning | facilityConstruction | facilityManagement | parkingConductManagement | other
  deriving DecidableEq

def isListedParkingActivity : ParkingActivity → Bool
  | .other => false
  | _ => true

def parkingRegulationApplies (district : ParkingDistrict) (urbanMotorParking : Bool)
    (activity : ParkingActivity) : Prop :=
  listedParkingDistrict district = true ∧ urbanMotorParking = true ∧
    isListedParkingActivity activity = true

theorem parkingConductScopeNeedsListedDistrictAndUrbanParking
    {district : ParkingDistrict} {urbanMotorParking : Bool} :
    parkingRegulationApplies district urbanMotorParking .parkingConductManagement ↔
      listedParkingDistrict district = true ∧ urbanMotorParking = true := by
  constructor
  · intro h
    exact ⟨h.1, h.2.1⟩
  · intro h
    exact ⟨h.1, h.2, rfl⟩

example : parkingRegulationApplies .haizhou true .facilityPlanning := by
  unfold parkingRegulationApplies
  decide

example : ¬ parkingRegulationApplies .other true .parkingConductManagement := by
  unfold parkingRegulationApplies
  decide

example : ¬ parkingRegulationApplies .xihe false .parkingConductManagement := by
  unfold parkingRegulationApplies
  decide

end LocalLaw.«辽宁省».«阜新市».«阜新市城市机动车停车条例»
