import Std

/- 《自贡市恐龙地质遗迹保护条例》
自贡市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
-/

namespace LocalLaw.«四川省».«自贡市».«自贡市恐龙地质遗迹保护条例»

/- 原文
第一条　为了加强对恐龙地质遗迹的保护管理，促进科学研究和合理利用，根据《古生物化石保护条例》等法律法规，结合自贡市实际，制定本条例。
-/

/- 立法目的。列入保护管理、科学研究、合理利用三个目的 -/
inductive Article1Purpose where
  | protectionManagement | scientificResearch | reasonableUse | commercialProfit
  deriving DecidableEq

def article1Purposes : List Article1Purpose :=
  [.protectionManagement, .scientificResearch, .reasonableUse]

theorem researchAndReasonableUseArePurposes :
    Article1Purpose.scientificResearch ∈ article1Purposes ∧
    Article1Purpose.reasonableUse ∈ article1Purposes := by decide

example : Article1Purpose.protectionManagement ∈ article1Purposes := by decide
example : Article1Purpose.commercialProfit ∉ article1Purposes := by decide

/- 原文
第三条　本市行政区域内遗存的恐龙化石属于国家所有，不因其所依附的土地所有权和使用权的变更而改变。
国有的博物馆、科学研究单位、高等院校和其他收藏单位收藏的恐龙化石，以及单位和个人捐赠给国家的恐龙化石属于国家所有，不因其收藏单位的终止或者变更而改变其所有权。
-/

/- 恐龙化石国有。区分本市遗存、国有单位收藏和捐赠给国家三项归属依据 -/
structure Article3Facts where
  remainsInCity : Bool
  heldByStateCollection : Bool
  donatedToState : Bool
  landRightsChanged : Bool
  collectionUnitEndedOrChanged : Bool

def article3StateOwned (facts : Article3Facts) : Bool :=
  facts.remainsInCity || facts.heldByStateCollection || facts.donatedToState

theorem ownershipGroundsSurviveRecordedChanges
    (facts : Article3Facts) (landChanged unitChanged : Bool) :
    article3StateOwned
      { facts with landRightsChanged := landChanged, collectionUnitEndedOrChanged := unitChanged } =
    article3StateOwned facts := rfl

example : article3StateOwned ⟨true, false, false, true, false⟩ = true := by decide
example : article3StateOwned ⟨false, false, true, false, true⟩ = true := by decide
example : article3StateOwned ⟨false, false, false, true, true⟩ = false := by decide

/- 原文
第二十一条　支持自贡恐龙博物馆等国有收藏单位加强与高等院校、科研院所和专家学者的合作，建设重点实验室、科研科普基地，开展恐龙地质遗迹科学研究、科学普及和学术研讨、学术交流等活动。
-/

/- 支持交流合作。以国有收藏单位开展的科普及学术活动为明确支持事项 -/
inductive Article21Activity where
  | publicEducation | academicSeminar | academicExchange | retailSale

def article21Supported (stateCollection : Bool) : Article21Activity → Bool
  | .publicEducation | .academicSeminar | .academicExchange => stateCollection
  | .retailSale => false

theorem publicEducationAndExchangeSupported (stateCollection : Bool)
    (isStateCollection : stateCollection = true) :
    article21Supported stateCollection .publicEducation = true ∧
    article21Supported stateCollection .academicExchange = true := by
  subst stateCollection
  decide

example : article21Supported true .academicSeminar = true := by decide
example : article21Supported false .academicExchange = false := by decide

end LocalLaw.«四川省».«自贡市».«自贡市恐龙地质遗迹保护条例»
