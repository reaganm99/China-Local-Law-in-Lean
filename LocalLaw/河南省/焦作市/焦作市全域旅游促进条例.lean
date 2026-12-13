import Std

/- 《焦作市全域旅游促进条例》
焦作市人民代表大会常务委员会 · 索引公布日 2020-11-05，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市全域旅游促进条例»

/- 原文
第三十三条　市、县（市、区)文化和旅游主管部门应当引导旅游经营者发展观光农业、休闲农业、创意农业、户外运动基地、市民农场等乡村旅游业态，开展果蔬采摘、民俗文化、田园观光、科普教育、休闲健身、农事体验、避暑疗养等乡村旅游活动，设计、推广乡村旅游精品线路。
-/

/- 文旅主管部门的乡村旅游引导职责。引导旅游经营者发展乡村旅游业态、开展乡村旅游活动，并设计与推广精品线路。 -/
def ruralTourismGuidanceMet (formats activities routeDesign routePromotion : Bool) : Bool :=
  formats && activities && routeDesign && routePromotion

theorem ruralTourismGuidanceNeedsRoutePromotion (formats activities : Bool) :
    ruralTourismGuidanceMet formats activities true false = false := by
  simp [ruralTourismGuidanceMet]

example : ruralTourismGuidanceMet true true true true = true := by decide
example : ruralTourismGuidanceMet false true true true = false := by decide

/- 原文
第三十四条　市、县（市、区)人民政府应当鼓励和支持依托农村公路建设旅游咨询站点、特色驿站、观景平台、汽车营地、农产品销售网点等设施，拓展路域旅游服务功能。
-/

/- 依托农村公路建设的列举旅游服务设施。政府应当鼓励和支持依托农村公路建设旅游咨询站点、特色驿站、观景平台、汽车营地和农产品销售网点等设施。本模型仅判断明示列举项目。 -/
def listedRuralRoadProject (usesRuralRoad informationStop themedStop viewpoint carCamp produceOutlet : Bool) : Bool :=
  usesRuralRoad && (informationStop || themedStop || viewpoint || carCamp || produceOutlet)

theorem ruralRoadCampIsListed (informationStop themedStop viewpoint produceOutlet : Bool) :
    listedRuralRoadProject true informationStop themedStop viewpoint true produceOutlet = true := by
  simp [listedRuralRoadProject]

example : listedRuralRoadProject true false false false false true = true := by decide
example : listedRuralRoadProject false false false true false false = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市全域旅游促进条例»


/- 《焦作市全域旅游促进条例》
焦作市人民代表大会常务委员会 · 索引公布日 2020-11-05，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市全域旅游促进条例».Extra20

/- 原文
第二十条　市、县（市、区)人民政府应当依托中华优秀传统文化、革命文化、社会主义先进文化，挖掘、保护和利用本地文化旅游资源，打造文化旅游品牌。
-/

/- 全条。市、县（市、区）人民政府应依托中华优秀传统文化、革命文化、社会主义先进文化，挖掘、保护和利用本地文化旅游资源，打造品牌。 -/
def localCultureBrand (municipalOrCountyLevelGovernment : Bool) ( drawOnTraditionalCulture : Bool) ( drawOnRevolutionaryCulture : Bool) ( drawOnAdvancedSocialistCulture : Bool) ( discover : Bool) ( protect : Bool) ( useResources : Bool) ( buildBrand : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (drawOnTraditionalCulture && drawOnRevolutionaryCulture && drawOnAdvancedSocialistCulture && discover && protect && useResources && buildBrand)

theorem localCultureBrand_when_applicable ( drawOnTraditionalCulture : Bool) ( drawOnRevolutionaryCulture : Bool) ( drawOnAdvancedSocialistCulture : Bool) ( discover : Bool) ( protect : Bool) ( useResources : Bool) ( buildBrand : Bool) :
    localCultureBrand true drawOnTraditionalCulture drawOnRevolutionaryCulture drawOnAdvancedSocialistCulture discover protect useResources buildBrand = true ↔ drawOnTraditionalCulture = true ∧ drawOnRevolutionaryCulture = true ∧ drawOnAdvancedSocialistCulture = true ∧ discover = true ∧ protect = true ∧ useResources = true ∧ buildBrand = true := by
  simp [localCultureBrand, Bool.and_eq_true, and_assoc]

example : localCultureBrand true true true true true true true true = true := by decide
example : localCultureBrand true true true true true true true false = false := by decide
example : localCultureBrand false true true true true true true false = true := by decide

/- 原文
第二十一条　市、县（市、区)人民政府应当加强对下列中华优秀传统文化资源的挖掘、保护和利用：
（一）黄河、大运河（永济渠）文化；
（二）温、苏、邢、卜等姓氏根亲文化；
（三）卜子夏、司马懿、竹林七贤、韩愈、李商隐、郭熙、许衡、朱载堉等名人文化；
（四）府城遗址、山阳故城、妙乐寺塔、寨卜昌古建筑群、嘉应观等物质文化遗产；
（五）太极拳、"四大怀药"（怀山药、怀地黄、怀牛膝、怀菊花）种植与炮制技艺、董永传说、唢呐艺术、怀梆、当阳峪绞胎瓷烧制技艺等非物质文化遗产；
（六）其他中华优秀传统文化资源。
-/

/- 全条。市、县（市、区）人民政府须强化挖掘、保护和利用黄河及大运河文化、姓氏根亲文化、名人文化、物质文化遗产、非物质文化遗产和其他中华优秀传统文化。每一布尔项表示相应类别的三项工作均得到加强。 -/
def traditionalCultureResources (municipalOrCountyLevelGovernment : Bool) ( riverAndCanalCulture : Bool) ( surnameOrigins : Bool) ( historicalFigures : Bool) ( tangibleHeritage : Bool) ( intangibleHeritage : Bool) ( otherExcellentTraditionalCulture : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (riverAndCanalCulture && surnameOrigins && historicalFigures && tangibleHeritage && intangibleHeritage && otherExcellentTraditionalCulture)

theorem traditionalCultureResources_when_applicable ( riverAndCanalCulture : Bool) ( surnameOrigins : Bool) ( historicalFigures : Bool) ( tangibleHeritage : Bool) ( intangibleHeritage : Bool) ( otherExcellentTraditionalCulture : Bool) :
    traditionalCultureResources true riverAndCanalCulture surnameOrigins historicalFigures tangibleHeritage intangibleHeritage otherExcellentTraditionalCulture = true ↔ riverAndCanalCulture = true ∧ surnameOrigins = true ∧ historicalFigures = true ∧ tangibleHeritage = true ∧ intangibleHeritage = true ∧ otherExcellentTraditionalCulture = true := by
  simp [traditionalCultureResources, Bool.and_eq_true, and_assoc]

example : traditionalCultureResources true true true true true true true = true := by decide
example : traditionalCultureResources true true true true true true false = false := by decide
example : traditionalCultureResources false true true true true true false = true := by decide

/- 原文
第二十二条　市、县（市、区)人民政府应当推动沿黄博物馆、黄河文化园、黄河故道风情园、黄河休闲观光区建设，打造中国黄河文化之乡等文化旅游品牌，建设体现黄河文化精神的文化地标。
-/

/- 全条。市、县（市、区）人民政府应推动沿黄博物馆、黄河文化园、黄河故道风情园、黄河休闲观光区建设，打造中国黄河文化之乡等文旅品牌并建设体现黄河文化精神的文化地标。 -/
def yellowRiverCulture (municipalOrCountyLevelGovernment : Bool) ( promoteRiversideMuseums : Bool) ( promoteCultureParks : Bool) ( promoteFormerCourseParks : Bool) ( promoteSightseeingAreas : Bool) ( createBrands : Bool) ( establishCultureLandmarks : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (promoteRiversideMuseums && promoteCultureParks && promoteFormerCourseParks && promoteSightseeingAreas && createBrands && establishCultureLandmarks)

theorem yellowRiverCulture_when_applicable ( promoteRiversideMuseums : Bool) ( promoteCultureParks : Bool) ( promoteFormerCourseParks : Bool) ( promoteSightseeingAreas : Bool) ( createBrands : Bool) ( establishCultureLandmarks : Bool) :
    yellowRiverCulture true promoteRiversideMuseums promoteCultureParks promoteFormerCourseParks promoteSightseeingAreas createBrands establishCultureLandmarks = true ↔ promoteRiversideMuseums = true ∧ promoteCultureParks = true ∧ promoteFormerCourseParks = true ∧ promoteSightseeingAreas = true ∧ createBrands = true ∧ establishCultureLandmarks = true := by
  simp [yellowRiverCulture, Bool.and_eq_true, and_assoc]

example : yellowRiverCulture true true true true true true true = true := by decide
example : yellowRiverCulture true true true true true true false = false := by decide
example : yellowRiverCulture false true true true true true false = true := by decide

/- 原文
第二十六条　市、县（市、区)人民政府应当推进文物价值的挖掘阐释和传播利用，强化重点文物保护和开发，推动建设国家考古遗址公园。
-/

/- 全条。市、县（市、区）人民政府应推进文物价值挖掘阐释与传播利用，强化重点文物保护和开发，并推动国家考古遗址公园建设。 -/
def archaeologicalHeritage (municipalOrCountyLevelGovernment : Bool) ( investigateValue : Bool) ( interpretValue : Bool) ( communicateValue : Bool) ( useValue : Bool) ( protectKeyRelics : Bool) ( developKeyRelics : Bool) ( promoteNationalArchaeologicalParks : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (investigateValue && interpretValue && communicateValue && useValue && protectKeyRelics && developKeyRelics && promoteNationalArchaeologicalParks)

theorem archaeologicalHeritage_when_applicable ( investigateValue : Bool) ( interpretValue : Bool) ( communicateValue : Bool) ( useValue : Bool) ( protectKeyRelics : Bool) ( developKeyRelics : Bool) ( promoteNationalArchaeologicalParks : Bool) :
    archaeologicalHeritage true investigateValue interpretValue communicateValue useValue protectKeyRelics developKeyRelics promoteNationalArchaeologicalParks = true ↔ investigateValue = true ∧ interpretValue = true ∧ communicateValue = true ∧ useValue = true ∧ protectKeyRelics = true ∧ developKeyRelics = true ∧ promoteNationalArchaeologicalParks = true := by
  simp [archaeologicalHeritage, Bool.and_eq_true, and_assoc]

example : archaeologicalHeritage true true true true true true true true = true := by decide
example : archaeologicalHeritage true true true true true true true false = false := by decide
example : archaeologicalHeritage false true true true true true true false = true := by decide

/- 原文
第二十八条　市、县（市、区)人民政府应当加强对焦作煤矿工人大罢工旧址、"特别能战斗"精神、太行第四专区及焦作市党政军机关旧址、晋冀鲁豫野战军第九纵队司令部旧址、宋学义故居等革命文化资源，以及人民胜利渠渠首、叠彩洞、南水北调焦作精神等社会主义先进文化资源的挖掘、保护和利用，建设社会（红色）资源旅游访问点，打造爱国主义教育基地，推动爱国主义教育和红色基因传承。
-/

/- 全条。市、县（市、区）人民政府应加强所列革命文化资源和社会主义先进文化资源的挖掘、保护与利用，建设社会（红色）资源旅游访问点，打造爱国主义教育基地，推动爱国主义教育和红色基因传承。 -/
def revolutionaryCultureTourism (municipalOrCountyLevelGovernment : Bool) ( strengthenRevolutionaryResourceWork : Bool) ( strengthenAdvancedSocialistResourceWork : Bool) ( buildVisitorSites : Bool) ( buildEducationBases : Bool) ( promotePatriotismEducation : Bool) ( promoteRedHeritage : Bool) : Bool :=
  !municipalOrCountyLevelGovernment || (strengthenRevolutionaryResourceWork && strengthenAdvancedSocialistResourceWork && buildVisitorSites && buildEducationBases && promotePatriotismEducation && promoteRedHeritage)

theorem revolutionaryCultureTourism_when_applicable ( strengthenRevolutionaryResourceWork : Bool) ( strengthenAdvancedSocialistResourceWork : Bool) ( buildVisitorSites : Bool) ( buildEducationBases : Bool) ( promotePatriotismEducation : Bool) ( promoteRedHeritage : Bool) :
    revolutionaryCultureTourism true strengthenRevolutionaryResourceWork strengthenAdvancedSocialistResourceWork buildVisitorSites buildEducationBases promotePatriotismEducation promoteRedHeritage = true ↔ strengthenRevolutionaryResourceWork = true ∧ strengthenAdvancedSocialistResourceWork = true ∧ buildVisitorSites = true ∧ buildEducationBases = true ∧ promotePatriotismEducation = true ∧ promoteRedHeritage = true := by
  simp [revolutionaryCultureTourism, Bool.and_eq_true, and_assoc]

example : revolutionaryCultureTourism true true true true true true true = true := by decide
example : revolutionaryCultureTourism true true true true true true false = false := by decide
example : revolutionaryCultureTourism false true true true true true false = true := by decide

/- 原文
第四十条　鼓励和支持旅游经营者依托焦作山水、太极拳、"四大怀药"等医养资源，开发养生养老旅游产品，建设旅游度假区，促进康养旅游发展。
-/

/- 全条文旅活动范围。鼓励和支持旅游经营者依托焦作山水、太极拳、四大怀药等医养资源，开发养生养老旅游产品、建设旅游度假区并促进康养旅游发展。 -/
inductive wellnessTourismActor where
  | tourismOperator
  | other

inductive wellnessTourismActivity where
  | developWellnessAndRetirementProducts
  | buildTourismResorts
  | promoteWellnessTourism
  | other

def wellnessTourism (wellnesstourismActor : wellnessTourismActor) (activity : wellnessTourismActivity)
    (drawOnLocalHealthAndRetirementResources : Bool) : Bool :=
  match wellnesstourismActor, activity with
  | .tourismOperator, .developWellnessAndRetirementProducts => drawOnLocalHealthAndRetirementResources
  | .tourismOperator, .buildTourismResorts => drawOnLocalHealthAndRetirementResources
  | .tourismOperator, .promoteWellnessTourism => drawOnLocalHealthAndRetirementResources
  | _, _ => false

theorem wellnessTourism_matching_actor_needed (activity : wellnessTourismActivity) (localResources : Bool) :
    wellnessTourism .other activity localResources = false := by
  cases activity <;> rfl

example : wellnessTourism .tourismOperator .developWellnessAndRetirementProducts true = true := by decide
example : wellnessTourism .tourismOperator .other true = false := by decide

example : wellnessTourism .tourismOperator .buildTourismResorts false = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市全域旅游促进条例».Extra20
