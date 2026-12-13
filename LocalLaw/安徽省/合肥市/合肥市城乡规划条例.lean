import Std

/- 《合肥市城乡规划条例》
合肥市人民代表大会常务委员会 · 施行日 2013-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市城乡规划条例»

/- 原文
第十五条　修建性详细规划的内容应当包括：建设条件分析、空间布局、日照分析、景观设计、交通组织方案和设计、消防设计、市政工程管线规划设计、节能设计、管线综合、竖向规划和建设时序等。
-/

/- 修建性详细规划列明的内容。规划应纳入条文列明的内容项目。 -/
structure DetailedPlanContents where
  siteConditions : Bool
  spatialLayout : Bool
  sunlight : Bool
  landscape : Bool
  trafficOrganizationAndDesign : Bool
  fireDesign : Bool
  utilityNetworkDesign : Bool
  energyEfficiency : Bool
  utilityCoordination : Bool
  verticalPlan : Bool
  constructionSchedule : Bool

def listedDetailedPlanContentsPresent (plan : DetailedPlanContents) : Bool :=
  plan.constructionSchedule && plan.siteConditions && plan.spatialLayout &&
    plan.sunlight && plan.landscape && plan.trafficOrganizationAndDesign &&
    plan.fireDesign && plan.utilityNetworkDesign && plan.energyEfficiency &&
    plan.utilityCoordination && plan.verticalPlan

theorem missingScheduleIncomplete (plan : DetailedPlanContents)
    (missing : plan.constructionSchedule = false) :
    listedDetailedPlanContentsPresent plan = false := by
  simp [listedDetailedPlanContentsPresent, missing]

example :
    listedDetailedPlanContentsPresent ⟨true, true, true, true, true, true, true, true, true, true, true⟩ =
      true := rfl
example :
    listedDetailedPlanContentsPresent ⟨true, true, false, true, true, true, true, true, true, true, true⟩ =
      false := rfl

/- 原文
第十六条　乡规划和村庄规划一般分为乡总体规划、村庄总体规划和乡建设规划、村庄建设规划。
乡总体规划的主要内容应当包括：乡级行政区域内的村庄、集镇布点，村庄和集镇的位置、性质、规模和发展方向，村庄和集镇的交通、供水、排水、供电、邮电、商业、绿化、消防设施和器材、污水处理、垃圾收集和处理、环境卫生等生产和生活服务设施的配置。
村庄总体规划主要内容应当包括：村庄布点，村庄的位置、性质、规模和发展方向，村庄的交通、供水、排水、供电、邮电、商业、绿化、消防设施和器材、污水处理、垃圾收集和处理、环境卫生等生产和生活服务设施的配置。
乡建设规划的主要内容应当包括：住宅、乡（镇）村企业、乡（镇）村公共设施、公益事业等各项建设的用地布局、用地规模，有关的经济技术指标，近期建设工程以及重点地段建设具体安排。
村庄建设规划的主要内容应当包括：道路、住宅、供水、排水、供电、垃圾收集、生活污水处理等农村生产、生活服务设施的配置，公益事业、畜禽养殖场所等各项建设的用地布局、建设要求，以及对耕地等自然资源和历史文化遗产、防灾减灾等的具体安排。
-/

/- 乡和村庄总体规划与建设规划的列明内容类别。乡与村庄的总体规划均包括布局、发展和服务设施配置。乡建设规划与村庄建设规划分别具有条文列举的建设事项。 -/
inductive RuralPlan where
  | townshipMaster | villageMaster | townshipConstruction | villageConstruction

inductive RuralPlanTopic where
  | settlementDistribution | settlementProfile | developmentDirection
  | settlementServices | landLayout | landScale | economicTechnicalIndicators
  | nearTermProjects | priorityAreaArrangements | ruralServiceFacilities
  | constructionRequirements | naturalResources | culturalHeritage | disasterReduction
  deriving DecidableEq

def listedRuralPlanTopics : RuralPlan → List RuralPlanTopic
  | .townshipMaster | .villageMaster =>
      [.settlementDistribution, .settlementProfile, .developmentDirection, .settlementServices]
  | .townshipConstruction =>
      [.landLayout, .landScale, .economicTechnicalIndicators, .nearTermProjects, .priorityAreaArrangements]
  | .villageConstruction =>
      [.ruralServiceFacilities, .landLayout, .constructionRequirements, .naturalResources,
        .culturalHeritage, .disasterReduction]

theorem bothMasterPlansAddressDevelopment :
    .developmentDirection ∈ listedRuralPlanTopics .townshipMaster ∧
    .developmentDirection ∈ listedRuralPlanTopics .villageMaster := by decide

example : .culturalHeritage ∈ listedRuralPlanTopics .villageConstruction := by decide
example : .nearTermProjects ∉ listedRuralPlanTopics .villageMaster := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市城乡规划条例»
