import Std

/- 《南昌市中心城区农贸市场管理条例》
南昌市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市中心城区农贸市场管理条例»

/- 原文
第三十条　农贸市场开办者不得对场内经营者实行歧视性待遇或者通过设置不合理的限制性条件等形式，破坏市场经营秩序。
-/

/- 场内经营秩序。不得歧视场内经营者，也不得通过不合理的限制性条件破坏经营秩序。 -/
def marketOrderCompliant (discriminatory unreasonableRestriction disruptsOrder : Bool) : Bool :=
  !discriminatory && !(unreasonableRestriction && disruptsOrder)

theorem discriminatoryTreatmentFails (restriction disruption : Bool) :
    marketOrderCompliant true restriction disruption = false := by
  rfl

example : marketOrderCompliant false false true = true := by decide
example : marketOrderCompliant false true true = false := by decide

/- 原文
第三十一条　农贸市场内不得销售法律、法规禁止销售的野生动植物及其制品和非法捕捞的渔获物。
-/

/- 场内商品销售限制。农贸市场内不得销售法律、法规禁止销售的野生动植物及其制品或非法捕捞的渔获物。 -/
def marketSaleProhibited (inMarket prohibitedWildlifeGoods unlawfullyCaughtFish : Bool) : Prop :=
  inMarket = true ∧ (prohibitedWildlifeGoods = true ∨ unlawfullyCaughtFish = true)

theorem eitherCategoryTriggersMarketBan (inMarket prohibitedWildlifeGoods unlawfullyCaughtFish : Bool)
    (inside : inMarket = true)
    (prohibited : prohibitedWildlifeGoods = true ∨ unlawfullyCaughtFish = true) :
    marketSaleProhibited inMarket prohibitedWildlifeGoods unlawfullyCaughtFish :=
  ⟨inside, prohibited⟩

example : marketSaleProhibited true false true := by unfold marketSaleProhibited; decide
example : ¬ marketSaleProhibited false true true := by unfold marketSaleProhibited; decide

end LocalLaw.«江西省».«南昌市».«南昌市中心城区农贸市场管理条例»


/- 《南昌市中心城区农贸市场管理条例》
南昌市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市中心城区农贸市场管理条例».Extra32

/- 原文
第三十二条　经营动物、动物产品的农贸市场应当具备国家规定的动物防疫条件，依法建立并落实清洗、消毒和无害化处理制度，遵守区域隔离等相关规定。
-/

/- 动物产品经营市场防疫管理职责。市场经营动物或产品须满足国家防疫条件并落实法定卫生制度 -/
def animalMarketAdministrativeCompliance (animalBusiness animalProductBusiness agriculturalMarket nationalPreventionStandards statutoryHygieneSystem : Bool) : Bool :=
  (animalBusiness || animalProductBusiness) && agriculturalMarket && nationalPreventionStandards && statutoryHygieneSystem

theorem animalMarketAdministrativeComplianceBoundary :
    animalMarketAdministrativeCompliance true true true true true = true ∧ animalMarketAdministrativeCompliance true true true true false = false := by decide

example : animalMarketAdministrativeCompliance true true true true true = true := by decide
example : animalMarketAdministrativeCompliance true true true true false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市中心城区农贸市场管理条例».Extra32
