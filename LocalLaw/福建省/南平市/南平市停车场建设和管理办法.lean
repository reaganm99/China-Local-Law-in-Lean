import Std

/- 《南平市停车场建设和管理办法》
南平市人民代表大会常务委员会 · 索引公布日 2020-10-13，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
-/

namespace LocalLaw.«福建省».«南平市».«南平市停车场建设和管理办法»

/- 原文
第十条　鼓励和支持社会力量参与建设公共停车场：
（一）给予适当的资金补助或者补贴；
（二）单独选址建设的公共停车场，在符合规划条件、不影响使用功能和不减少停车泊位的前提下，可以按土地出让公告约定配建不超过总建筑面积20%的附属设施，用于设置与停车相关的便民配套服务；
（三）享受用地取得、城建费用减免、经营环境优化等国家、省和本市其他鼓励和扶持政策。
-/

/- 社会力量参与公共停车场建设的附属设施。单独选址、符合规划条件、保持使用功能及泊位，并按土地出让公告约定和停车便民用途配建，附属设施面积不得超过总建筑面积百分之二十 -/
def qualifiesForAncillaryFacilities
    (independentSite meetsPlanning keepsFunction keepsSpaces followsNotice parkingService : Bool)
    (ancillaryArea totalArea : Nat) : Prop :=
  independentSite = true ∧ meetsPlanning = true ∧ keepsFunction = true ∧
  keepsSpaces = true ∧ followsNotice = true ∧ parkingService = true ∧
  5 * ancillaryArea ≤ totalArea

theorem ancillaryAreaLimit (site plan function spaces notice service : Bool)
    (ancillaryArea totalArea : Nat)
    (eligible : qualifiesForAncillaryFacilities site plan function spaces notice service
      ancillaryArea totalArea) : 5 * ancillaryArea ≤ totalArea :=
  eligible.2.2.2.2.2.2

example : qualifiesForAncillaryFacilities true true true true true true 20 100 := by
  unfold qualifiesForAncillaryFacilities
  decide

example : ¬ qualifiesForAncillaryFacilities true true true true true true 21 100 := by
  unfold qualifiesForAncillaryFacilities
  decide

/- 原文
第十三条　停车供需矛盾突出的居住区、商业街区，其周边城市道路具备节假日、夜间等时段性停车条件的，城市管理行政主管部门可以会同公安机关交通管理部门设置时段性免费城市道路路内停车泊位。
时段性免费城市道路路内停车泊位，应当公布允许停车的时段、范围等内容。
-/

/- 时段性免费城市道路路内停车泊位。居住区或商业街区停车供需矛盾突出且周边城市道路具备时段性停车条件的，主管部门可以会同公安机关交通管理部门设置 -/
inductive ParkingDistrict where
  | residential | commercial | other

def permitsTimedRoadParking
    (district : ParkingDistrict) (prominentShortage timedRoadSuitable : Bool) : Prop :=
  (district = .residential ∨ district = .commercial) ∧
    prominentShortage = true ∧ timedRoadSuitable = true

theorem timedParkingCapacity (shortage suitable : Bool)
    (suitableRoad : suitable = true) :
    (permitsTimedRoadParking .residential shortage suitable ∧
      permitsTimedRoadParking .commercial shortage suitable) ↔ shortage = true := by
  constructor
  · intro both
    exact both.1.2.1
  · intro shortageExists
    exact ⟨⟨Or.inl rfl, shortageExists, suitableRoad⟩,
      ⟨Or.inr rfl, shortageExists, suitableRoad⟩⟩

example : permitsTimedRoadParking .commercial true true :=
  ⟨Or.inr rfl, rfl, rfl⟩

example : ¬ permitsTimedRoadParking .residential true false := by
  intro eligible
  cases eligible.2.2

end LocalLaw.«福建省».«南平市».«南平市停车场建设和管理办法»
