import Std

/- 《苏州市禁止猎捕陆生野生动物条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市禁止猎捕陆生野生动物条例»

/- 原文
第三条　市和县级市、区人民政府应当加强对禁止猎捕陆生野生动物工作的领导，组织开展保护陆生野生动物的宣传教育，提高全体公民对陆生野生动物的保护意识，保证本条例的实施。
-/

/- 人民政府职责，宣传教育和实施保障。市和县级市、区人民政府均应组织开展陆生野生动物保护宣传教育，并保证条例的实施。 -/
inductive GovernmentLevel where
  | municipality
  | countyLevelCity
  | district
  | township
  deriving DecidableEq

inductive GovernmentDuty where
  | organizeConservationEducation
  | ensureImplementation

def coveredGovernment (level : GovernmentLevel) : Prop :=
  level = .municipality ∨ level = .countyLevelCity ∨ level = .district

def hasArticle3Duty (level : GovernmentLevel) (duty : GovernmentDuty) : Prop :=
  match duty with
  | .organizeConservationEducation => coveredGovernment level
  | .ensureImplementation => coveredGovernment level

theorem education_and_implementation_at_three_levels (level : GovernmentLevel)
    (covered : coveredGovernment level) :
    hasArticle3Duty level .organizeConservationEducation ∧
    hasArticle3Duty level .ensureImplementation :=
  ⟨covered, covered⟩

example : hasArticle3Duty .district .organizeConservationEducation := by
  unfold hasArticle3Duty coveredGovernment
  decide

example : ¬ hasArticle3Duty .township .ensureImplementation := by
  unfold hasArticle3Duty coveredGovernment
  decide

/- 原文
第九条　在本市行政区域内，从事第八条第一款规定的陆生野生动物及其制品出售、购买、利用活动的单位和个人，应当依法办理审批或者备案手续。
运输、携带、邮寄第八条第一款规定的陆生野生动物及其制品出县级市、区境的单位和个人，应当持有法律、法规规定的审批、备案证明材料和检疫证明。
-/

/- 第一款，审批或者备案手续。在本市行政区域内从事第八条第一款所指出售、购买、利用活动的单位和个人，应依法办理审批或者备案手续。 -/
inductive RegulatedParty where
  | organization
  | individual
  deriving DecidableEq

def formalitiesRequired (inCity coveredByArticle8FirstParagraph : Bool)
    (party : RegulatedParty) : Prop :=
  match party with
  | .organization => inCity = true ∧ coveredByArticle8FirstParagraph = true
  | .individual => inCity = true ∧ coveredByArticle8FirstParagraph = true

theorem in_city_covered_activity_requires_formalities (party : RegulatedParty) :
    formalitiesRequired true true party := by
  cases party <;> simp [formalitiesRequired]

example : formalitiesRequired true true .individual := by
  unfold formalitiesRequired
  decide

example : ¬ formalitiesRequired true false .organization := by
  unfold formalitiesRequired
  decide

example : ¬ formalitiesRequired false true .organization := by
  unfold formalitiesRequired
  decide

end LocalLaw.«江苏省».«苏州市».«苏州市禁止猎捕陆生野生动物条例»


/- 《苏州市禁止猎捕陆生野生动物条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市禁止猎捕陆生野生动物条例».Extra7

/- 原文
第七条　在本市行政区域内，全面禁止以食用为目的猎捕、交易、运输在野外环境自然生长繁殖的陆生野生动物。
-/

/- 禁止范围。本市禁以食用为目的猎捕、交易、运输在野外自然生长繁殖的陆生野生动物。 -/
inductive WildlifeActivity where
  | capture | trade | transport | other
  deriving DecidableEq

def wildlifeFoodUseProhibited (inCity forConsumption naturallyWildTerrestrialAnimal : Bool)
    (activity : WildlifeActivity) : Bool :=
  inCity && forConsumption && naturallyWildTerrestrialAnimal && (activity != .other)

theorem transportProhibitionIff (inCity forConsumption naturallyWildTerrestrialAnimal : Bool) :
    wildlifeFoodUseProhibited inCity forConsumption naturallyWildTerrestrialAnimal .transport = true ↔
    inCity = true ∧ forConsumption = true ∧ naturallyWildTerrestrialAnimal = true := by
  simp [wildlifeFoodUseProhibited, Bool.and_eq_true, and_assoc]

example : wildlifeFoodUseProhibited true true true .trade = true := by decide
example : wildlifeFoodUseProhibited true false true .trade = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市禁止猎捕陆生野生动物条例».Extra7
