import Std

/- 《乌兰察布市城乡规划管理条例》
乌兰察布市人民代表大会 · 索引公布日 2024-08-07，施行日 2024-08-07
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市城乡规划管理条例»

/- 原文
第十三条　城市总体规划、镇总体规划的内容应当包括：城市、镇的空间结构、发展布局，生态空间，功能分区，用地布局，综合交通体系，禁止、限制和适宜建设的地域范围，各类专项规划等。
规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、生态及环境保护、自然与历史文化遗产保护以及防灾减灾等内容，应当作为城市总体规划、镇总体规划的强制性内容。
-/

/- 总体规划强制性内容。城市和镇总体规划均应纳入列举的八组强制性内容 -/
inductive OverallPlan
  | city | town
  deriving DecidableEq

inductive MandatoryTopic
  | planningBoundary | constructionLandScale | publicFacilities
  | waterSources | farmlandAndGreenSpace | ecologicalProtection
  | culturalAndNaturalHeritage | disasterReduction
  deriving DecidableEq

def listedMandatoryTopics (_plan : OverallPlan) : List MandatoryTopic :=
  [.planningBoundary, .constructionLandScale, .publicFacilities,
   .waterSources, .farmlandAndGreenSpace, .ecologicalProtection,
   .culturalAndNaturalHeritage, .disasterReduction]

theorem mandatoryIncludesFacilitiesAndDisaster (plan : OverallPlan) :
    MandatoryTopic.publicFacilities ∈ listedMandatoryTopics plan ∧
    MandatoryTopic.disasterReduction ∈ listedMandatoryTopics plan := by
  cases plan <;> decide

def coversListedTopics (plan : OverallPlan) (topics : List MandatoryTopic) : Bool :=
  (listedMandatoryTopics plan).all topics.contains

example : coversListedTopics .city (listedMandatoryTopics .city) = true := by decide
example : coversListedTopics .town [.planningBoundary, .publicFacilities] = false := by decide

/- 原文
第二十五条　以出让方式取得国有土地使用权的建设项目，建设单位在取得建设项目的批准、核准、备案文件和签订国有土地使用权出让合同后，向市、旗县人民政府城乡规划行政主管部门申请领取建设用地规划许可证。
市、旗县人民政府城乡规划行政主管部门不得在建设用地规划许可证中，擅自改变作为国有土地使用权出让合同组成部分的规划条件。
-/

/- 出让项目申请建设用地规划许可证。对已通过出让取得国有土地使用权的建设项目，申请前须取得适用的批准、核准或备案文件并签订出让合同 -/
inductive ProjectRecord
  | approval | verification | filing

def hasApplicationPrerequisites (record : Option ProjectRecord) (contractSigned : Bool) :
    Bool :=
  record.isSome && contractSigned

theorem unsignedContractBlocksApplication (record : ProjectRecord) :
    hasApplicationPrerequisites (some record) false = false := by
  rfl

example : hasApplicationPrerequisites (some .filing) true = true := by decide
example : hasApplicationPrerequisites none true = false := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市城乡规划管理条例»
