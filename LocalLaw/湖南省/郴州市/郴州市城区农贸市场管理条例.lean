import Std

/- 《郴州市城区农贸市场管理条例》
郴州市人民代表大会常务委员会 · 索引公布日 2019-12-04，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市城区农贸市场管理条例»

/- 原文
第八条　市、县（市、区）人民政府商务管理部门应当会同自然资源和规划、住房和城乡建设、应急管理、市场监督管理、城市管理、公安机关交通管理等部门制定农贸市场建设要求和验收规范，报本级人民政府批准后向社会公布。
-/

/- 农贸市场建设要求和验收规范的制定与公布程序。商务管理部门会同相关部门制定规范，报本级人民政府批准后向社会公布。 -/
def marketStandardsPublicationCompliant (jointlyFormulated approvedBeforePublication : Bool) :
    Prop :=
  jointlyFormulated = true ∧ approvedBeforePublication = true

theorem marketStandardsPublicationRequiresApproval (jointlyFormulated : Bool) :
    ¬ marketStandardsPublicationCompliant jointlyFormulated false := by
  intro h
  cases h.2

example : marketStandardsPublicationCompliant true true := by
  unfold marketStandardsPublicationCompliant
  decide
example : ¬ marketStandardsPublicationCompliant false true := by
  unfold marketStandardsPublicationCompliant
  decide

/- 原文
第十一条　本条例实施前已建成的不符合建设要求和验收规范的农贸市场，市、县（市、区）人民政府应当采取有效措施组织、督促市场开办者实施提质改造，提质改造后经验收合格的，由本级人民政府给予补助。
-/

/- 既有不达标农贸市场提质改造补助。适用于条例实施前已建成且不符合建设要求和验收规范的市场，提质改造后经验收合格，由本级政府给予补助。 -/
def marketUpgradeSubsidyDue (preexisting failedStandards upgraded passedAcceptance : Bool) :
    Prop :=
  preexisting = true ∧ failedStandards = true ∧ upgraded = true ∧ passedAcceptance = true

theorem upgradedMarketSubsidyDependsOnAcceptance (passedAcceptance : Bool) :
    marketUpgradeSubsidyDue true true true passedAcceptance ↔ passedAcceptance = true := by
  simp [marketUpgradeSubsidyDue]

example : marketUpgradeSubsidyDue true true true true := by
  unfold marketUpgradeSubsidyDue
  decide
example : ¬ marketUpgradeSubsidyDue true true true false := by
  unfold marketUpgradeSubsidyDue
  decide

/- 原文
第十七条　农贸市场开办者应当履行农贸市场环境卫生责任，保持干净整洁。
农贸市场开办者应当设置垃圾分类收集容器，督促场内经营者分类投放垃圾。
农贸市场开办者应当做好防疫消毒和病媒生物防控工作，将场内病媒生物密度控制在国家规定的范围内。
-/

/- 市场开办者的分类投放管理义务。市场开办者应当设置分类收集容器，并督促场内经营者分类投放。 -/
def wasteSortingDutiesMet (providesContainers supervisesSorting : Bool) : Prop :=
  providesContainers = true ∧ supervisesSorting = true

theorem sortingContainersAloneAreInsufficient :
    ¬ wasteSortingDutiesMet true false := by
  unfold wasteSortingDutiesMet
  decide

example : wasteSortingDutiesMet true true := by
  unfold wasteSortingDutiesMet
  decide
example : ¬ wasteSortingDutiesMet false true := by
  unfold wasteSortingDutiesMet
  decide

end LocalLaw.«湖南省».«郴州市».«郴州市城区农贸市场管理条例»


/- 《郴州市城区农贸市场管理条例》
郴州市人民代表大会常务委员会 · 索引公布日 2019-12-04，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市城区农贸市场管理条例».Extra21

/- 原文
第二十一条　场内经营者禁止使用明火作业、乱拉乱接电线和经营、使用、储存易燃易爆物品等危害农贸市场公共安全的行为。
-/

/- 第二十一条行政禁止。场内经营者不得从事明火作业、乱拉乱接电线、经营使用储存易燃易爆物品或其他危害农贸市场公共安全的行为 -/
inductive MarketConduct where
  | openFlameWork | improperWiring | tradeFlammableOrExplosiveGoods
  | useFlammableOrExplosiveGoods | storeFlammableOrExplosiveGoods | other
  deriving DecidableEq

def conductProhibited (isOnSiteOperator threatensMarketPublicSafety : Bool)
    (conduct : MarketConduct) : Bool :=
  isOnSiteOperator && (conduct != .other || threatensMarketPublicSafety)

theorem listedConductIsProhibitedForMarketOperators (conduct : MarketConduct)
    (listed : conduct ≠ .other) (danger : Bool) :
    conductProhibited true danger conduct = true := by
  cases conduct <;> simp_all [conductProhibited]

example : conductProhibited true false .openFlameWork = true := by decide
example : conductProhibited true false .other = false := by decide
example : conductProhibited false true .improperWiring = false := by decide

end LocalLaw.«湖南省».«郴州市».«郴州市城区农贸市场管理条例».Extra21
