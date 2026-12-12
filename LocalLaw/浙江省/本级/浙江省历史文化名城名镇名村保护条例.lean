import Std

/- 《浙江省历史文化名城名镇名村保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
-/

namespace LocalLaw.«浙江省».«本级».«浙江省历史文化名城名镇名村保护条例»

/- 原文
第十条　具备下列条件的城市，可以申报省历史文化名城：
（一）保存文物特别丰富；
（二）历史建筑集中成片；
（三）保留着传统格局和历史风貌；
（四）历史上曾经作为政治、经济、文化、交通中心或者军事要地，或者发生过重要历史事件，或者其传统产业、历史上建设的重大工程对本地区的发展产生过重要影响；
（五）在所申报的历史文化名城保护范围内有两个以上经省人民政府批准公布的历史文化街区。
-/

/- 省历史文化名城申报条件。城市须同时满足文物、历史建筑、传统格局与风貌、历史重要性、获省政府批准公布街区数量五类条件。 -/
def cityApplicationEligible
    (richRelics concentratedBuildings preservesLayoutAndCharacter formerCenterOrStronghold
      importantEvent influentialIndustryOrProject : Bool)
    (approvedDistrictsInProtectionArea : Nat) : Bool :=
  richRelics && concentratedBuildings && preservesLayoutAndCharacter &&
    (formerCenterOrStronghold || importantEvent || influentialIndustryOrProject) &&
    decide (2 ≤ approvedDistrictsInProtectionArea)

theorem city_application_requires_two_approved_districts (districts : Nat) :
    cityApplicationEligible true true true false true false districts =
      decide (2 ≤ districts) := by rfl

example : cityApplicationEligible true true true false true false 2 = true := by decide
example : cityApplicationEligible true true true false true false 1 = false := by decide
example : cityApplicationEligible true true true false false false 3 = false := by decide

/- 原文
第二十七条　在历史文化街区、名镇、名村核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
公路、铁路、高压电力线路、输油管线、燃气干线管道不得穿越历史文化街区、名镇、名村核心保护范围；已经建设的，应当按照保护规划逐步迁出。
-/

/- 历史文化街区、名镇、名村核心保护范围的新建、扩建。核心保护范围禁止新建和扩建，必要的基础设施或公共服务设施适用例外。 -/
def coreConstructionProhibited
    (inCore isNewOrExpansion necessaryInfrastructure necessaryPublicService : Bool) : Bool :=
  inCore && isNewOrExpansion && !(necessaryInfrastructure || necessaryPublicService)

theorem core_construction_prohibited_without_exception
    (necessaryInfrastructure necessaryPublicService : Bool) :
    coreConstructionProhibited true true necessaryInfrastructure necessaryPublicService =
      !(necessaryInfrastructure || necessaryPublicService) := by rfl

example : coreConstructionProhibited true true false false = true := by decide
example : coreConstructionProhibited true true false true = false := by decide
example : coreConstructionProhibited false true false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省历史文化名城名镇名村保护条例»
