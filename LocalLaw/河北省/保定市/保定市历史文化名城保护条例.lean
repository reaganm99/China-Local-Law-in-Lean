import Std

/- 《保定市历史文化名城保护条例》
保定市人民代表大会常务委员会 · 索引公布日 2023-09-25，施行日 2023-12-08
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
-/

namespace LocalLaw.«河北省».«保定市».«保定市历史文化名城保护条例»

/- 原文
第四十九条　鼓励单位和个人在保护对象保护范围内，以下列方式利用历史文化资源：
（一）设立特色博物馆、陈列馆、纪念馆等；
（二）开展民间艺术表演活动、拍摄影视作品等；
（三）设置非物质文化遗产代表性传承人工作室、传习所等，研究和传承非物质文化遗产；
（四）开放符合条件的历史建筑作为公共场所；
（五）制作、展示、推广传统手工艺品；
（六）建立教育体验基地；
（七）其他公益性保护利用活动。
-/

/- 保护范围内的历史建筑开放。鼓励单位和个人将符合条件的历史建筑开放作为公共场所 -/
def encouragesPublicOpening (withinProtectedScope eligibleHistoricBuilding : Bool) : Bool :=
  withinProtectedScope && eligibleHistoricBuilding

theorem publicOpeningRequiresScopeAndEligibility (scope eligible : Bool) :
    encouragesPublicOpening scope eligible = true ↔ scope = true ∧ eligible = true := by
  cases scope <;> cases eligible <;> decide

example : encouragesPublicOpening true true = true := rfl
example : encouragesPublicOpening true false = false := rfl

/- 原文
第五十七条　违反本条例规定，在历史城区、历史文化街区、名镇、名村、传统村落、历史文化风貌区和历史建筑保护范围内擅自进行新建、改建、扩建活动的，由负责行使城乡规划处罚权的部门、乡（镇）人民政府责令停止建设；尚可采取改正措施消除对规划实施影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，并处建设工程造价百分之十以下的罚款。
-/

/- 能消除规划影响的罚款。擅自建设尚可采取改正措施消除规划影响时，罚款为工程造价百分之五至百分之十 -/
def correctableFine (constructionCost fine : Nat) : Prop :=
  5 * constructionCost ≤ 100 * fine ∧ 100 * fine ≤ 10 * constructionCost

theorem correctableFineIncludesBothEndpoints (costUnit : Nat) :
    correctableFine (100 * costUnit) (5 * costUnit) ∧
      correctableFine (100 * costUnit) (10 * costUnit) := by
  unfold correctableFine
  omega

example : correctableFine 1000 80 := by unfold correctableFine; decide
example : ¬ correctableFine 1000 101 := by unfold correctableFine; decide

end LocalLaw.«河北省».«保定市».«保定市历史文化名城保护条例»


/- 《保定市历史文化名城保护条例》
保定市人民代表大会常务委员会 · 索引公布日 2023-09-25，施行日 2023-12-08
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
-/

namespace LocalLaw.«河北省».«保定市».«保定市历史文化名城保护条例».Extra34

/- 原文
第三十四条　重点保护保定古城“靴城四关错十字、市阁莲漪直隶署”的传统空间格局。
-/

/- 传统空间格局。古城重点保护原文所列的传统空间格局，涵盖其靴城四关错十字以及市阁、莲漪、直隶署。 -/
def oldCityPriorityProtection (protectsBootCityFourGatesOffsetCross protectsCityPavilionLianyiAndZhiliOfficeLayout : Bool) : Bool :=
  protectsBootCityFourGatesOffsetCross && protectsCityPavilionLianyiAndZhiliOfficeLayout

theorem oldCityPriorityProtectionIff (protectsBootCityFourGatesOffsetCross protectsCityPavilionLianyiAndZhiliOfficeLayout : Bool) :
    oldCityPriorityProtection protectsBootCityFourGatesOffsetCross protectsCityPavilionLianyiAndZhiliOfficeLayout = true ↔ protectsBootCityFourGatesOffsetCross = true ∧ protectsCityPavilionLianyiAndZhiliOfficeLayout = true := by
  simp [oldCityPriorityProtection, Bool.and_eq_true]

example : oldCityPriorityProtection true true = true := by decide
example : oldCityPriorityProtection false true = false := by decide
example : oldCityPriorityProtection true false = false := by decide

/- 原文
第三十五条　修缮古城墙，控制护城河、府河、长城南大街等沿线绿地，串联现有公园绿地，保持古城独特的“靴形”城垣轮廓形制。
-/

/- 城垣轮廓。应修缮城墙、管控沿线绿地、连通现有公园绿地并保持靴形城垣轮廓。 -/
def oldCityWallPreservation (repairsOldCityWall controlsMoatFuRiverAndSouthChangchengAvenueGreenery linksExistingParkGreenSpaces preservesBootShapedOutline : Bool) : Bool :=
  repairsOldCityWall && controlsMoatFuRiverAndSouthChangchengAvenueGreenery && linksExistingParkGreenSpaces && preservesBootShapedOutline

theorem oldCityWallPreservationIff (repairsOldCityWall controlsMoatFuRiverAndSouthChangchengAvenueGreenery linksExistingParkGreenSpaces preservesBootShapedOutline : Bool) :
    oldCityWallPreservation repairsOldCityWall controlsMoatFuRiverAndSouthChangchengAvenueGreenery linksExistingParkGreenSpaces preservesBootShapedOutline = true ↔ repairsOldCityWall = true ∧ controlsMoatFuRiverAndSouthChangchengAvenueGreenery = true ∧ linksExistingParkGreenSpaces = true ∧ preservesBootShapedOutline = true := by
  simp [oldCityWallPreservation, Bool.and_eq_true, and_assoc]

example : oldCityWallPreservation true true true true = true := by decide
example : oldCityWallPreservation false true true true = false := by decide
example : oldCityWallPreservation true false true true = false := by decide
example : oldCityWallPreservation true true false true = false := by decide
example : oldCityWallPreservation true true true false = false := by decide

/- 原文
第三十六条　保护以东大街、西大街、莲池南大街（东大街以南段）、北大街为代表的古城内历史街巷。维修、改善、整治沿街建筑物及构筑物，保持与周边文物保护单位、历史建筑风貌相协调。
-/

/- 历史街巷及沿街建筑。保护古城历史街巷，维修改善整治沿街建筑物、构筑物并与周边文物保护单位、历史建筑风貌协调。 -/
def historicStreetsProtection (protectsHistoricStreets repairsImprovesAndRenovatesStreetStructures harmonizesWithNearbyProtectedRelics harmonizesWithNearbyHistoricBuildings : Bool) : Bool :=
  protectsHistoricStreets && repairsImprovesAndRenovatesStreetStructures && harmonizesWithNearbyProtectedRelics && harmonizesWithNearbyHistoricBuildings

theorem historicStreetsProtectionIff (protectsHistoricStreets repairsImprovesAndRenovatesStreetStructures harmonizesWithNearbyProtectedRelics harmonizesWithNearbyHistoricBuildings : Bool) :
    historicStreetsProtection protectsHistoricStreets repairsImprovesAndRenovatesStreetStructures harmonizesWithNearbyProtectedRelics harmonizesWithNearbyHistoricBuildings = true ↔ protectsHistoricStreets = true ∧ repairsImprovesAndRenovatesStreetStructures = true ∧ harmonizesWithNearbyProtectedRelics = true ∧ harmonizesWithNearbyHistoricBuildings = true := by
  simp [historicStreetsProtection, Bool.and_eq_true, and_assoc]

example : historicStreetsProtection true true true true = true := by decide
example : historicStreetsProtection false true true true = false := by decide
example : historicStreetsProtection true false true true = false := by decide
example : historicStreetsProtection true true false true = false := by decide
example : historicStreetsProtection true true true false = false := by decide

/- 原文
第三十八条　划定总督署—西大街、东大街—北大街、淮军公所—清河道署等历史文化街区的核心保护范围和建设控制地带。保护和延续街区的传统格局、历史风貌及与其相互依存的自然景观和环境。
-/

/- 历史文化街区。划定历史文化街区核心保护范围和建设控制地带，保护和延续传统格局、历史风貌及相互依存的自然景观和环境。 -/
def historicDistrictPreservation (designatesCoreProtectionArea designatesConstructionControlZone preservesTraditionalLayout preservesHistoricCharacter preservesRelatedLandscapeAndEnvironment : Bool) : Bool :=
  designatesCoreProtectionArea && designatesConstructionControlZone && preservesTraditionalLayout && preservesHistoricCharacter && preservesRelatedLandscapeAndEnvironment

theorem historicDistrictPreservationIff (designatesCoreProtectionArea designatesConstructionControlZone preservesTraditionalLayout preservesHistoricCharacter preservesRelatedLandscapeAndEnvironment : Bool) :
    historicDistrictPreservation designatesCoreProtectionArea designatesConstructionControlZone preservesTraditionalLayout preservesHistoricCharacter preservesRelatedLandscapeAndEnvironment = true ↔ designatesCoreProtectionArea = true ∧ designatesConstructionControlZone = true ∧ preservesTraditionalLayout = true ∧ preservesHistoricCharacter = true ∧ preservesRelatedLandscapeAndEnvironment = true := by
  simp [historicDistrictPreservation, Bool.and_eq_true, and_assoc]

example : historicDistrictPreservation true true true true true = true := by decide
example : historicDistrictPreservation false true true true true = false := by decide
example : historicDistrictPreservation true false true true true = false := by decide
example : historicDistrictPreservation true true false true true = false := by decide
example : historicDistrictPreservation true true true false true = false := by decide
example : historicDistrictPreservation true true true true false = false := by decide

/- 原文
第四十一条　适度疏解影响古城风貌与历史文化氛围的大型商业综合体、批发市场、工厂、大型体育场、中小学校等，依法改造影响古城风貌的建筑物、构筑物，拆除违法建筑物、构筑物。
-/

/- 疏解、改造与拆除。适度疏解影响古城风貌与历史文化氛围的大型设施，依法改造影响古城风貌的建筑构筑物，拆除违法建筑构筑物。 -/
def oldCityInterventions (listedLargeFacility harmsCityscape harmsHistoricAtmosphere isStructure
    unlawfulStructure : Bool) : Bool × Bool × Bool :=
  (listedLargeFacility && harmsCityscape && harmsHistoricAtmosphere,
   isStructure && harmsCityscape,
   isStructure && unlawfulStructure)

theorem historicCityAlterationRemedy (listedLargeFacility harmsHistoricAtmosphere : Bool) :
    (oldCityInterventions listedLargeFacility true harmsHistoricAtmosphere true false).2 = (true, false) := by
  rfl

example : oldCityInterventions true true true true true = (true, true, true) := by decide
example : oldCityInterventions true false false true false = (false, false, false) := by decide

/- 原文
第四十五条　设置主题旅游环线，串联古城内历史文化资源，整体引导历史城区文化旅游发展。
-/

/- 主题旅游环线。设置主题旅游环线，应串联古城历史文化资源，整体引导历史城区文化旅游发展。 -/
def themedHistoricTourismRoute (establishesThemedLoop linksHistoricAndCulturalResources guidesDistrictTourismOverall : Bool) : Bool :=
  establishesThemedLoop && linksHistoricAndCulturalResources && guidesDistrictTourismOverall

theorem themedHistoricTourismRouteIff (establishesThemedLoop linksHistoricAndCulturalResources guidesDistrictTourismOverall : Bool) :
    themedHistoricTourismRoute establishesThemedLoop linksHistoricAndCulturalResources guidesDistrictTourismOverall = true ↔ establishesThemedLoop = true ∧ linksHistoricAndCulturalResources = true ∧ guidesDistrictTourismOverall = true := by
  simp [themedHistoricTourismRoute, Bool.and_eq_true, and_assoc]

example : themedHistoricTourismRoute true true true = true := by decide
example : themedHistoricTourismRoute false true true = false := by decide
example : themedHistoricTourismRoute true false true = false := by decide
example : themedHistoricTourismRoute true true false = false := by decide

end LocalLaw.«河北省».«保定市».«保定市历史文化名城保护条例».Extra34
