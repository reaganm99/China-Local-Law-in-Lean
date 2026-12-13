import Std

/- 《镇江市历史文化名城保护条例》
镇江市人民代表大会常务委员会 · 索引公布日 2019-12-11，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市历史文化名城保护条例»

/- 原文
第十九条　历史文化街区、历史文化名镇、历史文化名村核心保护范围内，除必要的基础设施和公共服务设施建设外，不得从事新建、改建、扩建活动。
-/

/- 核心保护范围的新建、改建和扩建。核心保护范围内的三类建设原则上禁止，必要基础设施和公共服务设施建设除外 -/
def constructionProhibited (core construction necessaryInfrastructure publicService : Bool) : Bool :=
  core && construction && !(necessaryInfrastructure || publicService)

theorem prohibited_without_exception :
    constructionProhibited true true false false = true := rfl

example : constructionProhibited true true true false = false := rfl
example : constructionProhibited true true false true = false := rfl
example : constructionProhibited false true false false = false := rfl

/- 原文
第二十八条　在保护范围内，违法建（构）筑物及其他设施应当依法予以拆除，不符合保护规划要求的建（构）筑物及其他设施，应当逐步改造或者搬迁。
在保护范围内，拆除文物保护单位、不可移动文物、历史建筑以外的建（构）筑物及其他设施的，应当向城乡规划主管部门提出申请。城乡规划主管部门接到申请后，应当会同同级文物主管部门进行审查，作出是否同意拆除的决定。
-/

/- 保护范围内拆除普通建构筑物及其他设施的申请。拆除对象既非文物保护单位、亦非不可移动文物或历史建筑时，应向城乡规划主管部门提出申请 -/
def removalApplicationRequired (protectedArea removing culturalRelicUnit immovableRelic historicalBuilding : Bool) : Bool :=
  protectedArea && removing && !(culturalRelicUnit || immovableRelic || historicalBuilding)

theorem historical_building_outside_application_rule (unit relic : Bool) :
    removalApplicationRequired true true unit relic true = false := by
  simp [removalApplicationRequired]

example : removalApplicationRequired true true false false false = true := rfl
example : removalApplicationRequired true true false true false = false := rfl
example : removalApplicationRequired false true false false false = false := rfl

end LocalLaw.«江苏省».«镇江市».«镇江市历史文化名城保护条例»


/- 《镇江市历史文化名城保护条例》
镇江市人民代表大会常务委员会 · 索引公布日 2019-12-11，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市历史文化名城保护条例».Extra18

/- 原文
第十八条　在保护范围内禁止以下行为：
（一）开山、采石（矿）、取土、爆破等破坏传统格局和历史风貌的活动；
（二）修建生产、经营、储存、使用爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（三）占用保护规划确定保留的道路、河湖水系、园林绿地；
（四）损毁、破坏、刻划、涂污保护对象；
（五）破坏保护对象的其他活动。
-/

/- 全文。在保护范围内，破坏传统格局、修建所列危险物品设施、占用规划保留地物或者破坏保护对象受到禁止。 -/
def heritageConductProhibited18 (inProtectedArea harmsHistoricalLayout hazardousFacilityConstruction occupiesReservedSite damagesProtectedObject : Bool) : Bool := inProtectedArea && (harmsHistoricalLayout || hazardousFacilityConstruction || occupiesReservedSite || damagesProtectedObject)
theorem heritageConductProhibited18Positive : heritageConductProhibited18 true false false true false = true := rfl
example : heritageConductProhibited18 true false false true false = true := rfl
example : heritageConductProhibited18 false false false true false = false := rfl

end LocalLaw.«江苏省».«镇江市».«镇江市历史文化名城保护条例».Extra18
