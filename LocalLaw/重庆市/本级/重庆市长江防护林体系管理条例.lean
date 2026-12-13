import Std

/- 《重庆市长江防护林体系管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2019-05-31，施行日 2019-05-31
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
-/

namespace LocalLaw.«重庆市».«本级».«重庆市长江防护林体系管理条例»

/- 原文
第三条　长江防护林体系建设，是指以长江为主线，以其流域水系为单元，通过恢复和增加森林植被，多林种、多树种合理配置，乔灌草并重，网带片点有机结合，建成以防护效益为主的生态公益型林业工程。
-/

/- 建设定义。建设以长江为主线、流域水系为单元，恢复和增加森林植被，多林种多树种合理配置，乔灌草并重，网带片点有机结合，形成以防护效益为主的生态公益型林业工程。 -/
def yangtzeShelterbeltConstruction (yangtzeMainAxis watershedUnits restoresAndIncreasesVegetation diverseForestAndTreeTypes treesShrubsAndGrass combinedSpatialPatterns publicEcologicalForestry primaryProtectionBenefit : Bool) : Bool :=
  yangtzeMainAxis && watershedUnits && restoresAndIncreasesVegetation && diverseForestAndTreeTypes && treesShrubsAndGrass && combinedSpatialPatterns && publicEcologicalForestry && primaryProtectionBenefit

theorem yangtzeShelterbeltConstructionIff (yangtzeMainAxis watershedUnits restoresAndIncreasesVegetation diverseForestAndTreeTypes treesShrubsAndGrass combinedSpatialPatterns publicEcologicalForestry primaryProtectionBenefit : Bool) :
    yangtzeShelterbeltConstruction yangtzeMainAxis watershedUnits restoresAndIncreasesVegetation diverseForestAndTreeTypes treesShrubsAndGrass combinedSpatialPatterns publicEcologicalForestry primaryProtectionBenefit = true ↔ yangtzeMainAxis = true ∧ watershedUnits = true ∧ restoresAndIncreasesVegetation = true ∧ diverseForestAndTreeTypes = true ∧ treesShrubsAndGrass = true ∧ combinedSpatialPatterns = true ∧ publicEcologicalForestry = true ∧ primaryProtectionBenefit = true := by
  simp [yangtzeShelterbeltConstruction, Bool.and_eq_true, and_assoc]

example : yangtzeShelterbeltConstruction true true true true true true true true = true := by decide
example : yangtzeShelterbeltConstruction false true true true true true true true = false := by decide
example : yangtzeShelterbeltConstruction true false true true true true true true = false := by decide
example : yangtzeShelterbeltConstruction true true false true true true true true = false := by decide
example : yangtzeShelterbeltConstruction true true true false true true true true = false := by decide
example : yangtzeShelterbeltConstruction true true true true false true true true = false := by decide
example : yangtzeShelterbeltConstruction true true true true true false true true = false := by decide
example : yangtzeShelterbeltConstruction true true true true true true false true = false := by decide
example : yangtzeShelterbeltConstruction true true true true true true true false = false := by decide

/- 原文
第四条　长江防护林体系建设应当贯彻"共抓大保护、不搞大开发"方针，坚持生态优先、绿色发展，统一规划，因地制宜，因害设防，分类指导，实行山水林田湖草系统治理。
-/

/- 建设方针。建设贯彻共抓大保护、不搞大开发，坚持生态优先和绿色发展，统一规划、因地制宜、因害设防、分类指导，实行山水林田湖草系统治理。 -/
def yangtzeShelterbeltPolicy (jointProtection avoidsLargeScaleDevelopment ecologicalPriority greenDevelopment unifiedPlanning adaptsToLocalConditions addressesLocalHazards classifiedGuidance integratedEcosystemGovernance : Bool) : Bool :=
  jointProtection && avoidsLargeScaleDevelopment && ecologicalPriority && greenDevelopment && unifiedPlanning && adaptsToLocalConditions && addressesLocalHazards && classifiedGuidance && integratedEcosystemGovernance

theorem yangtzeShelterbeltPolicyIff (jointProtection avoidsLargeScaleDevelopment ecologicalPriority greenDevelopment unifiedPlanning adaptsToLocalConditions addressesLocalHazards classifiedGuidance integratedEcosystemGovernance : Bool) :
    yangtzeShelterbeltPolicy jointProtection avoidsLargeScaleDevelopment ecologicalPriority greenDevelopment unifiedPlanning adaptsToLocalConditions addressesLocalHazards classifiedGuidance integratedEcosystemGovernance = true ↔ jointProtection = true ∧ avoidsLargeScaleDevelopment = true ∧ ecologicalPriority = true ∧ greenDevelopment = true ∧ unifiedPlanning = true ∧ adaptsToLocalConditions = true ∧ addressesLocalHazards = true ∧ classifiedGuidance = true ∧ integratedEcosystemGovernance = true := by
  simp [yangtzeShelterbeltPolicy, Bool.and_eq_true, and_assoc]

example : yangtzeShelterbeltPolicy true true true true true true true true true = true := by decide
example : yangtzeShelterbeltPolicy false true true true true true true true true = false := by decide
example : yangtzeShelterbeltPolicy true false true true true true true true true = false := by decide
example : yangtzeShelterbeltPolicy true true false true true true true true true = false := by decide
example : yangtzeShelterbeltPolicy true true true false true true true true true = false := by decide
example : yangtzeShelterbeltPolicy true true true true false true true true true = false := by decide
example : yangtzeShelterbeltPolicy true true true true true false true true true = false := by decide
example : yangtzeShelterbeltPolicy true true true true true true false true true = false := by decide
example : yangtzeShelterbeltPolicy true true true true true true true false true = false := by decide
example : yangtzeShelterbeltPolicy true true true true true true true true false = false := by decide

/- 原文
第十二条　长江防护林体系建设包括人工造林、飞机播种造林、封山育林和低产低效林改造。
-/

/- 建设类型。建设包括人工造林、飞机播种造林、封山育林和低产低效林改造。 -/
inductive ShelterbeltActivity where
  | planting | aerialSeeding | closedHillsideRegeneration | improveLowYieldLowEfficiencyForest | other
  deriving DecidableEq

def listedConstructionType : ShelterbeltActivity → Bool
  | .planting | .aerialSeeding | .closedHillsideRegeneration | .improveLowYieldLowEfficiencyForest => true
  | .other => false

theorem listedConstructionTypeIff (activity : ShelterbeltActivity) :
    listedConstructionType activity = true ↔ activity ≠ .other := by
  cases activity <;> decide

example : listedConstructionType .closedHillsideRegeneration = true := by decide
example : listedConstructionType .other = false := by decide

/- 原文
第十四条　长江防护林体系建设以区县（自治县）为单位负责实施，以乡镇为单位实行项目负责人、技术负责人和施工负责人责任制，保证建设进度和质量。
-/

/- 建设责任。区县或自治县为单位负责实施，乡镇为单位落实项目、技术和施工负责人责任制，保证进度和质量。 -/
def constructionResponsibilities (countyLevelImplementation townshipProjectResponsibility townshipTechnicalResponsibility townshipWorksResponsibility scheduleEnsured qualityEnsured : Bool) : Bool :=
  countyLevelImplementation && townshipProjectResponsibility && townshipTechnicalResponsibility && townshipWorksResponsibility && scheduleEnsured && qualityEnsured

theorem constructionResponsibilitiesIff (countyLevelImplementation townshipProjectResponsibility townshipTechnicalResponsibility townshipWorksResponsibility scheduleEnsured qualityEnsured : Bool) :
    constructionResponsibilities countyLevelImplementation townshipProjectResponsibility townshipTechnicalResponsibility townshipWorksResponsibility scheduleEnsured qualityEnsured = true ↔ countyLevelImplementation = true ∧ townshipProjectResponsibility = true ∧ townshipTechnicalResponsibility = true ∧ townshipWorksResponsibility = true ∧ scheduleEnsured = true ∧ qualityEnsured = true := by
  simp [constructionResponsibilities, Bool.and_eq_true, and_assoc]

example : constructionResponsibilities true true true true true true = true := by decide
example : constructionResponsibilities false true true true true true = false := by decide
example : constructionResponsibilities true false true true true true = false := by decide
example : constructionResponsibilities true true false true true true = false := by decide
example : constructionResponsibilities true true true false true true = false := by decide
example : constructionResponsibilities true true true true false true = false := by decide
example : constructionResponsibilities true true true true true false = false := by decide

/- 原文
第二十一条　长江防护林体系建设实行国家投资和群众投资、投劳相结合，鼓励社会团体、经济组织和民间筹资营造长江防护林。
-/

/- 投入安排。国家投资与群众投资、投劳相结合，并鼓励社会团体、经济组织和民间筹资造林。 -/
def constructionSupport (combinedStateAndPublicInvestmentAndLabor encouragesSocialGroupFunding encouragesEnterpriseFunding encouragesPrivateFunding : Bool) : Bool :=
  combinedStateAndPublicInvestmentAndLabor && encouragesSocialGroupFunding && encouragesEnterpriseFunding && encouragesPrivateFunding

theorem constructionSupportIff (combinedStateAndPublicInvestmentAndLabor encouragesSocialGroupFunding encouragesEnterpriseFunding encouragesPrivateFunding : Bool) :
    constructionSupport combinedStateAndPublicInvestmentAndLabor encouragesSocialGroupFunding encouragesEnterpriseFunding encouragesPrivateFunding = true ↔ combinedStateAndPublicInvestmentAndLabor = true ∧ encouragesSocialGroupFunding = true ∧ encouragesEnterpriseFunding = true ∧ encouragesPrivateFunding = true := by
  simp [constructionSupport, Bool.and_eq_true, and_assoc]

example : constructionSupport true true true true = true := by decide
example : constructionSupport false true true true = false := by decide
example : constructionSupport true false true true = false := by decide
example : constructionSupport true true false true = false := by decide
example : constructionSupport true true true false = false := by decide

/- 原文
第二十二条　地方各级人民政府根据长江防护林体系建设的需要，每年通过预算安排相应资金，用于长江防护林的营造、抚育、保护和管理。
地方各级人民政府应用好国家和上级人民政府的扶持资金。
-/

/- 资金安排。地方各级政府依建设需要每年安排预算用于营造、抚育、保护和管理，并用好国家和上级政府扶持资金。 -/
def shelterbeltBudget (localLevelsCovered annualNeedsBasedBudget supportsEstablishment supportsTending supportsProtection supportsManagement properUseOfSupportFunding : Bool) : Bool :=
  localLevelsCovered && annualNeedsBasedBudget && supportsEstablishment && supportsTending && supportsProtection && supportsManagement && properUseOfSupportFunding

theorem shelterbeltBudgetIff (localLevelsCovered annualNeedsBasedBudget supportsEstablishment supportsTending supportsProtection supportsManagement properUseOfSupportFunding : Bool) :
    shelterbeltBudget localLevelsCovered annualNeedsBasedBudget supportsEstablishment supportsTending supportsProtection supportsManagement properUseOfSupportFunding = true ↔ localLevelsCovered = true ∧ annualNeedsBasedBudget = true ∧ supportsEstablishment = true ∧ supportsTending = true ∧ supportsProtection = true ∧ supportsManagement = true ∧ properUseOfSupportFunding = true := by
  simp [shelterbeltBudget, Bool.and_eq_true, and_assoc]

example : shelterbeltBudget true true true true true true true = true := by decide
example : shelterbeltBudget false true true true true true true = false := by decide
example : shelterbeltBudget true false true true true true true = false := by decide
example : shelterbeltBudget true true false true true true true = false := by decide
example : shelterbeltBudget true true true false true true true = false := by decide
example : shelterbeltBudget true true true true false true true = false := by decide
example : shelterbeltBudget true true true true true false true = false := by decide
example : shelterbeltBudget true true true true true true false = false := by decide

/- 原文
第三十六条　在不影响长江防护林功能的前提下，鼓励开展林下种植业，养殖业和森林旅游业等多种经营活动。
-/

/- 经营鼓励。林下种植业、养殖业和森林旅游业等多种经营活动在不影响防护林功能的前提下受到鼓励。 -/
inductive ListedForestOperation where
  | underForestPlanting | animalRaising | forestTourism | unspecified
  deriving DecidableEq

def listedOperationEncouraged (activity : ListedForestOperation) (impairsProtection : Bool) : Bool :=
  (activity != .unspecified) && !impairsProtection

theorem listedOperationEncouragedIff (activity : ListedForestOperation) (impairsProtection : Bool) :
    listedOperationEncouraged activity impairsProtection = true ↔
    activity ≠ .unspecified ∧ impairsProtection = false := by
  cases activity <;> cases impairsProtection <;> decide

example : listedOperationEncouraged .forestTourism false = true := by decide
example : listedOperationEncouraged .forestTourism true = false := by decide

/- 原文
第四十三条　本条例所界定数量有以上、以下的，均含本数。
-/

/- 数量边界。以上、以下均含本数。 -/
def meetsCountBound (isLower : Bool) (value bound : Nat) : Bool :=
  if isLower then decide (bound ≤ value) else decide (value ≤ bound)

theorem inclusiveCountBoundary (bound : Nat) :
    meetsCountBound true bound bound = true ∧ meetsCountBound false bound bound = true := by
  simp [meetsCountBound]

example : meetsCountBound true 5 5 = true := by decide
example : meetsCountBound true 4 5 = false := by decide
example : meetsCountBound false 6 5 = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市长江防护林体系管理条例»
