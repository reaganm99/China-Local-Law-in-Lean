import Std

/- 《台州市居住出租房屋安全管理规定》
台州市人民代表大会常务委员会 · 索引公布日 2019-04-09，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
-/

namespace LocalLaw.«浙江省».«台州市».«台州市居住出租房屋安全管理规定»

/- 原文
第十四条　下列房屋不得用于居住出租：
（一）经鉴定为危险房屋的；
（二）原规划为非居住用途的地下室或者半地下室；
（三）通天式自建房六层以上的房间；
（四）同一建筑物内设置生产、储存、经营易燃易爆危险品场所的；
（五）不符合建筑、消防安全要求和法律、法规规定不得出租的其他房屋。
-/

/- 第十四条五项居住出租禁用情形。经鉴定的危险房屋、原规划非居住用途的地下室或半地下室、通天式自建房六层及以上房间、同建筑物设置易燃易爆危险品生产储存经营场所的房屋，以及依建筑消防安全和法律法规要求不得出租的其他房屋，任一情形命中即禁止用于居住出租。 -/
structure RentalProhibitionFacts where
  assessedDangerous : Bool
  nonResidentialBasementOrSemiBasement : Bool
  tongtianSelfBuilt : Bool
  floor : Nat
  hazardousPremisesInSameBuilding : Bool
  otherwiseProhibited : Bool

def residenceRentalProhibited (facts : RentalProhibitionFacts) : Bool :=
  facts.assessedDangerous || facts.nonResidentialBasementOrSemiBasement ||
    (facts.tongtianSelfBuilt && decide (6 ≤ facts.floor)) ||
    facts.hazardousPremisesInSameBuilding || facts.otherwiseProhibited

theorem sixthFloorAndAboveProhibited (facts : RentalProhibitionFacts)
    (house : facts.tongtianSelfBuilt = true) (floor : 6 ≤ facts.floor) :
    residenceRentalProhibited facts = true := by
  simp [residenceRentalProhibited, house, floor]

example : residenceRentalProhibited ⟨false, false, true, 6, false, false⟩ = true := by decide
example : residenceRentalProhibited ⟨false, false, true, 5, false, false⟩ = false := by decide
example : residenceRentalProhibited ⟨false, false, false, 8, true, false⟩ = true := by decide

/- 原文
第二十七条　本规定所称的通天式自建房是指农（居）民自建的，楼梯位于房屋内，楼梯间无自然采光通风或者无法直通室外的住宅。
本规定所称的群租房是指商品房同一套间内、其他居住出租房屋单幢建筑内同时设置十个以上出租床位或者实际居住人数超过十人的居住出租房屋。
-/

/- 第二十七条两类房屋定义。通天式自建房须为农（居）民自建的住宅，楼梯位于屋内，且楼梯间无自然采光通风或不能直通室外。群租房在商品房同一套间内或其他居住出租房屋单幢建筑内计数，同时设置至少十个出租床位或实际居住人数超过十人即符合数量条件。 -/
def isTongtianSelfBuiltResidence
    (residentBuiltResidence stairsInside lacksNaturalLightAndVentilation
      noDirectOutdoorAccess : Bool) : Bool :=
  residentBuiltResidence && stairsInside &&
    (lacksNaturalLightAndVentilation || noDirectOutdoorAccess)

inductive RentalCountingUnit where
  | sameCommercialApartment
  | singleOtherResidentialRentalBuilding
  | outsideSpecifiedUnit

def groupRentalThreshold (unit : RentalCountingUnit) (beds occupants : Nat) : Bool :=
  match unit with
  | .sameCommercialApartment | .singleOtherResidentialRentalBuilding =>
    decide (10 ≤ beds) || decide (10 < occupants)
  | .outsideSpecifiedUnit => false

theorem tenOccupantsRequiresTenBeds (beds : Nat) :
    groupRentalThreshold .sameCommercialApartment beds 10 = true ↔ 10 ≤ beds := by
  simp [groupRentalThreshold]

example : groupRentalThreshold .singleOtherResidentialRentalBuilding 9 11 = true := by decide
example : groupRentalThreshold .sameCommercialApartment 9 10 = false := by decide
example : groupRentalThreshold .sameCommercialApartment 10 10 = true := by decide
example : isTongtianSelfBuiltResidence true true false true = true := by decide
example : isTongtianSelfBuiltResidence true false true true = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市居住出租房屋安全管理规定»
