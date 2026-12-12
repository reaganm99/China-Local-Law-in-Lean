import Std

/- 《河北省固体废物污染环境防治条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
-/

namespace LocalLaw.«河北省».«本级».«河北省固体废物污染环境防治条例»

/- 原文
第十八条　在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内，禁止建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场。
-/

/- 特别保护区域设施建设。在特别保护区域内禁止建设条文列举的固体废物设施和生活垃圾填埋场 -/
inductive ConstructionLocation where
  | ecologicalRedline | permanentFarmlandConcentration | otherSpecialProtection | other
  deriving DecidableEq

inductive WasteFacility where
  | industrialWasteCentralized | constructionWasteCentralized
  | hazardousWasteCentralized | householdWasteLandfill | other
  deriving DecidableEq

def prohibitedFacilityConstruction (location : ConstructionLocation)
    (facility : WasteFacility) : Prop :=
  location ≠ .other ∧ facility ≠ .other

theorem farmlandConcentrationBarsLandfill :
    prohibitedFacilityConstruction .permanentFarmlandConcentration .householdWasteLandfill := by
  unfold prohibitedFacilityConstruction
  decide

example : prohibitedFacilityConstruction .ecologicalRedline .constructionWasteCentralized := by
  unfold prohibitedFacilityConstruction
  decide

example : ¬ prohibitedFacilityConstruction .other .householdWasteLandfill := by
  unfold prohibitedFacilityConstruction
  decide

/- 原文
第三十二条　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。厨余垃圾运输应当采用密闭的专用车辆。
-/

/- 厨余垃圾交付和运输。产生或收集厨余垃圾的单位和其他生产经营者应交由具备相应资质的单位无害化处理；运输厨余垃圾应使用密闭专用车辆 -/
structure FoodWasteHandling where
  generatingOrCollectingOperator : Bool
  qualifiedRecipient : Bool
  harmlessTreatment : Bool
  transportsWaste : Bool
  sealedVehicle : Bool
  dedicatedVehicle : Bool

def compliesWithFoodWasteRequirements (x : FoodWasteHandling) : Prop :=
  (x.generatingOrCollectingOperator = true →
    x.qualifiedRecipient = true ∧ x.harmlessTreatment = true) ∧
  (x.transportsWaste = true → x.sealedVehicle = true ∧ x.dedicatedVehicle = true)

theorem unsealedTransportFails (x : FoodWasteHandling) (transport : x.transportsWaste = true)
    (unsealed : x.sealedVehicle = false) : ¬ compliesWithFoodWasteRequirements x := by
  intro compliance
  have sealed := (compliance.2 transport).1
  rw [unsealed] at sealed
  contradiction

example : compliesWithFoodWasteRequirements ⟨true, true, true, true, true, true⟩ := by
  unfold compliesWithFoodWasteRequirements
  decide

example : ¬ compliesWithFoodWasteRequirements ⟨true, false, true, true, true, true⟩ := by
  unfold compliesWithFoodWasteRequirements
  decide

end LocalLaw.«河北省».«本级».«河北省固体废物污染环境防治条例»
