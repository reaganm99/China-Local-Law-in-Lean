import Std

/- 《重庆市乡村振兴促进条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-07-22，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
-/

namespace LocalLaw.«重庆市».«重庆市乡村振兴促进条例»

/- 原文
第十七条　各级人民政府应当推进农村土地整理和农用地科学安全利用，推进高标准农田建设和农田宜机化改造，优先支持适应丘陵山区的农业机械科研开发、应用推广，推进主要农作物生产机械化，加强农田水利等基础设施建设，提高防汛抗旱能力，改善农业生产条件。
在高标准农田建设中新增的耕地作为占补平衡补充耕地指标在市域内调剂，所得收益用于高标准农田建设。
-/

/- 高标准农田新增耕地指标调剂和收益用途。在高标准农田建设中新增的耕地作为占补平衡补充耕地指标在市域内调剂，所得收益用于高标准农田建设。 -/
def farmlandAdjustment (highStandard newFromProject withinCity proceedsForConstruction : Bool) : Bool :=
  highStandard && newFromProject && withinCity && proceedsForConstruction

theorem farmlandAdjustmentChecks (h n c p : Bool) :
    farmlandAdjustment h n c p = true ↔ h = true ∧ n = true ∧ c = true ∧ p = true := by
  cases h <;> cases n <;> cases c <;> cases p <;> decide

example : farmlandAdjustment true true true true = true := rfl
example : farmlandAdjustment true true false true = false := rfl
example : farmlandAdjustment true true true false = false := rfl

/- 原文
第六十二条　市、区县（自治县）人民政府应当优化城乡土地资源配置，保障乡村产业、公共服务设施和农民住宅等方面的合理用地需求，建设用地指标应当向乡村发展倾斜，探索灵活多样的供地新方式，提高土地使用效率。
支持集体经济组织及其成员通过自营、出租、入股、合作等方式盘活闲置宅基地和房屋，因地制宜发展乡村产业。
-/

/- 闲置宅基地和房屋盘活支持。支持集体经济组织及其成员通过自营、出租、入股、合作等方式盘活闲置宅基地和房屋。模型覆盖其中明列方式。 -/
inductive ReuseMethod where
  | selfOperate | lease | contributeShares | cooperate | other
  deriving DecidableEq

def listedIdleReuse (collective member idle : Bool) (method : ReuseMethod) : Bool :=
  (collective || member) && idle && decide (method ≠ .other)

theorem memberIdleReuse (method : ReuseMethod) :
    listedIdleReuse false true true method = true ↔ method ≠ .other := by
  cases method <;> decide

example : listedIdleReuse true false true .contributeShares = true := rfl
example : listedIdleReuse false true false .lease = false := rfl
example : listedIdleReuse false false true .cooperate = false := rfl

/- 原文
第六十三条　经国土空间规划确定为工业、商业等经营性用途并依法登记的集体经营性建设用地，土地所有权人可以依法通过出让、出租等方式交由单位或者个人使用，优先用于发展集体所有制经济和乡村产业。
-/

/- 集体经营性建设用地交由他人使用。规划确定为经营性用途并依法登记的集体经营性建设用地，可由土地所有权人依法出让或出租等。 -/
def qualifiesForTransfer (collectiveCommercial planned registered owner lawfulMethod : Bool) : Bool :=
  collectiveCommercial && planned && registered && owner && lawfulMethod

theorem registrationRequiredForTransfer (land plan reg owner method : Bool)
    (h : qualifiesForTransfer land plan reg owner method = true) : reg = true := by
  cases land <;> cases plan <;> cases reg <;> cases owner <;> cases method <;> simp_all [qualifiesForTransfer]

example : qualifiesForTransfer true true true true true = true := rfl
example : qualifiesForTransfer true false true true true = false := rfl
example : qualifiesForTransfer true true false true true = false := rfl

end LocalLaw.«重庆市».«重庆市乡村振兴促进条例»


/- 《重庆市乡村振兴促进条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-07-22，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
-/

namespace LocalLaw.«重庆市».«本级».«重庆市乡村振兴促进条例».Extra6

/- 原文
第六条　村民委员会、农村集体经济组织、新型农业经营主体和服务主体等在乡镇人民政府的指导下，组织、动员农民积极参与乡村振兴，发挥农民的积极性、主动性、创造性。
-/

/- 农民参与的组织职责。村委会、集体和各类经营服务主体受乡镇政府指导，组织动员农民并发挥其主体性。 -/
def ruralRevitalizationParticipation (coveredVillageOrEconomicOrganization townshipGuidance organizesFarmers mobilizesActiveParticipation promotesFarmerInitiativeAndCreativity : Bool) : Bool :=
  coveredVillageOrEconomicOrganization && townshipGuidance && organizesFarmers && mobilizesActiveParticipation && promotesFarmerInitiativeAndCreativity

theorem ruralRevitalizationParticipationIff (coveredVillageOrEconomicOrganization townshipGuidance organizesFarmers mobilizesActiveParticipation promotesFarmerInitiativeAndCreativity : Bool) :
    ruralRevitalizationParticipation coveredVillageOrEconomicOrganization townshipGuidance organizesFarmers mobilizesActiveParticipation promotesFarmerInitiativeAndCreativity = true ↔ coveredVillageOrEconomicOrganization = true ∧ townshipGuidance = true ∧ organizesFarmers = true ∧ mobilizesActiveParticipation = true ∧ promotesFarmerInitiativeAndCreativity = true := by
  simp [ruralRevitalizationParticipation, Bool.and_eq_true, and_assoc]

example : ruralRevitalizationParticipation true true true true true = true := by decide
example : ruralRevitalizationParticipation false true true true true = false := by decide
example : ruralRevitalizationParticipation true false true true true = false := by decide
example : ruralRevitalizationParticipation true true false true true = false := by decide
example : ruralRevitalizationParticipation true true true false true = false := by decide
example : ruralRevitalizationParticipation true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市乡村振兴促进条例».Extra6
