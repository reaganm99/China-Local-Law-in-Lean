import Std

/- 《周口市居家社区养老服务促进条例》
周口市人民代表大会常务委员会 · 索引公布日 2024-12-24，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
-/

namespace LocalLaw.«河南省».«周口市».«周口市居家社区养老服务促进条例»

/- 原文
第十三条　居家养老服务，主要通过上门、远程支持等方式，为老年人在其住所内提供生活照料、常用临床护理等照护服务及其他支持性服务。
-/

/- 居家养老非临床支持服务。面向老年人在其住所提供生活照料或其他支持，上门和远程支持是典型方式。 -/
inductive HomeSupportMode where
  | visit | remote | other

def homeDailySupport (olderPerson atResidence dailyCare otherSupport : Bool)
    (_mode : HomeSupportMode) : Prop :=
  olderPerson = true ∧ atResidence = true ∧ (dailyCare = true ∨ otherSupport = true)

theorem remoteDailySupportAtResidence (otherSupport : Bool) :
    homeDailySupport true true true otherSupport .remote :=
  ⟨rfl, rfl, Or.inl rfl⟩

example : homeDailySupport true true false true .visit := by
  unfold homeDailySupport
  decide
example : ¬ homeDailySupport true false true false .remote := by
  unfold homeDailySupport
  decide

/- 原文
第十八条　社区养老服务，主要依托社区养老服务设施或者场所，为老年人提供日间照护、短期托养、助餐等服务以及其他支持性服务。
-/

/- 依托社区养老设施或场所的养老服务。社区养老服务主要依托社区养老设施或场所，面向老人提供日间照护、短期托养、助餐及其他支持。 -/
def typicalCommunityCare (olderPerson facility site dayCare respite meal other : Bool) : Prop :=
  olderPerson = true ∧ (facility = true ∨ site = true) ∧
    (dayCare = true ∨ respite = true ∨ meal = true ∨ other = true)

theorem mealAssistanceThroughCommunitySite :
    typicalCommunityCare true false true false false true false :=
  ⟨rfl, Or.inr rfl, Or.inr (Or.inr (Or.inl rfl))⟩

example : typicalCommunityCare true true false false true false false := by
  unfold typicalCommunityCare
  decide
example : ¬ typicalCommunityCare true false false false true false false := by
  unfold typicalCommunityCare
  decide

/- 原文
第二十八条　市、县（市）、区人民政府依托本市行政区域内资源禀赋，打造康养小镇、康养园区、田园综合体等居家社区养老康养载体，开发地方特色品牌康养项目，培育银发经济经营主体，满足多样化养老消费需求，推进居家社区养老服务多业态发展。
-/

/- 市、县（市）、区政府推动居家社区养老康养业态。依托本地资源，建设康养载体、开发地方特色品牌项目并培育银发经济经营主体。 -/
def eldercareDevelopment (localResources platforms localBrand operators : Bool) : Prop :=
  localResources = true ∧ platforms = true ∧ localBrand = true ∧ operators = true

theorem eldercareDevelopmentRequiresLocalBrand {a b c d : Bool}
    (h : eldercareDevelopment a b c d) : c = true := h.2.2.1

example : eldercareDevelopment true true true true := by
  unfold eldercareDevelopment
  decide
example : ¬ eldercareDevelopment true true false true := by
  unfold eldercareDevelopment
  decide

/- 原文
第三十二条　市、县（市）、区人民代表大会常务委员会通过听取和审议专项工作报告，开展执法检查，组织人大代表开展专题调研、视察、联动监督等方式，加强对本行政区域内居家社区养老服务工作的监督。
-/

/- 人大常委会对本行政区域居家社区养老服务的监督。条文列举专项报告听审、执法检查及组织人大代表调研、视察、联动监督等方式。 -/
inductive EldercareOversightMethod where
  | specialReport | enforcementInspection | deputyResearch | deputyVisit | jointOversight
  | other
  deriving DecidableEq

def listedEldercareOversight (standingCommittee ownJurisdiction : Bool)
    (method : EldercareOversightMethod) : Prop :=
  standingCommittee = true ∧ ownJurisdiction = true ∧ method ≠ .other

theorem enforcementInspectionIsListedOversight :
    listedEldercareOversight true true .enforcementInspection :=
  ⟨rfl, rfl, by decide⟩

example : listedEldercareOversight true true .jointOversight := by
  unfold listedEldercareOversight
  decide
example : ¬ listedEldercareOversight true false .specialReport := by
  unfold listedEldercareOversight
  decide

end LocalLaw.«河南省».«周口市».«周口市居家社区养老服务促进条例»
