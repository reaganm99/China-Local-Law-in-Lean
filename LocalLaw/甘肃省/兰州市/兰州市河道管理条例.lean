import Std

/- 《兰州市河道管理条例》
兰州市人民代表大会常务委员会 · 索引公布日 2024-06-21，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市河道管理条例»

/- 原文
第一条　为了加强河道管理，保障防洪安全，保护和改善河道生态环境，发挥河道综合功能，促进黄河流域高质量发展，根据《中华人民共和国水法》《中华人民共和国黄河保护法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《甘肃省河道管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强河道管理，保护和改善河道生态环境，促进黄河流域高质量发展。 -/
def riverPurposeApplies (riverManagement ecology basinDevelopment : Bool) : Bool :=
  riverManagement && ecology && basinDevelopment
theorem riverPurposeTrigger (riverManagement ecology basinDevelopment : Bool) :
    riverPurposeApplies riverManagement ecology basinDevelopment = true ↔ (riverManagement = true) ∧ (ecology = true) ∧ (basinDevelopment = true) := by
  cases riverManagement <;> cases ecology <;> cases basinDevelopment <;> decide
example : riverPurposeApplies true true true = true := by decide
example : riverPurposeApplies true false true = false := by decide

/- 原文
第十六条　有堤防的河道，其管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区和两岸堤防及护堤地。无堤防的河道，其管理范围根据历史最高洪水位或者设计洪水位确定。
市、县（区）人民政府按照本省河湖及水利工程土地划界的有关标准依法划定本行政区域内河道的具体管理范围，向社会公告并设立标志。
市、县（区）人民政府水行政主管部门根据堤防的重要程度、堤基土质条件等，经本级人民政府批准，可以在河道管理范围的相连地域划定本行政区域的堤防安全保护区，由本级人民政府向社会公告并设立标志。
在堤防安全保护区内，禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。
-/

/- 第二款河道划界公告。市县区政府依法划定行政区域河道的具体管理范围后，应公告并设立标志。 -/
def boundaryPublicationApplies (localGovernment lawfulDelineation : Bool) : Bool :=
  localGovernment && lawfulDelineation
theorem boundaryPublicationTrigger (localGovernment lawfulDelineation : Bool) :
    boundaryPublicationApplies localGovernment lawfulDelineation = true ↔ (localGovernment = true) ∧ (lawfulDelineation = true) := by
  cases localGovernment <;> cases lawfulDelineation <;> decide
example : boundaryPublicationApplies true true = true := by decide
example : boundaryPublicationApplies true false = false := by decide

/- 原文
第二十二条　市、县（区）人民政府及其相关部门应当做好河道内的生物物种、植被恢复，珍稀野生动物栖息地修复和历史文化遗址、遗产的保护工作。
-/

/- 河道内文化遗产。市县区政府及有关部门应做好河道内历史文化遗址和遗产的保护。 -/
def heritageProtectionApplies (localGovernmentOrDepartment riverArea culturalSiteOrHeritage : Bool) : Bool :=
  localGovernmentOrDepartment && riverArea && culturalSiteOrHeritage
theorem heritageProtectionTrigger (localGovernmentOrDepartment riverArea culturalSiteOrHeritage : Bool) :
    heritageProtectionApplies localGovernmentOrDepartment riverArea culturalSiteOrHeritage = true ↔ (localGovernmentOrDepartment = true) ∧ (riverArea = true) ∧ (culturalSiteOrHeritage = true) := by
  cases localGovernmentOrDepartment <;> cases riverArea <;> cases culturalSiteOrHeritage <;> decide
example : heritageProtectionApplies true true true = true := by decide
example : heritageProtectionApplies true false true = false := by decide

/- 原文
第二十七条　河道因修堤筑坝、防汛抢险、涵闸建设、河道整治、防洪道路等工程占地以及取土的，应当按照节约用地的原则，由当地人民政府调剂解决。需办理土地征收征用手续的，依法办理并给予补偿。
河道修堤筑坝取土，应当限定在堤防安全保护区以外。
-/

/- 征收征用补偿。河道工程用地需办理征收征用手续时，应依法办理并给予补偿。 -/
def landCompensationApplies (riverProject acquisitionRequired : Bool) : Bool :=
  riverProject && acquisitionRequired
theorem landCompensationTrigger (riverProject acquisitionRequired : Bool) :
    landCompensationApplies riverProject acquisitionRequired = true ↔ (riverProject = true) ∧ (acquisitionRequired = true) := by
  cases riverProject <;> cases acquisitionRequired <;> decide
example : landCompensationApplies true true = true := by decide
example : landCompensationApplies true false = false := by decide

/- 原文
第三十条　市人民政府水行政主管部门负责本市行政区域内除湟水（含大通河）外的黄河一级支流河道管理范围内的小型建设项目，以及其他河道管理范围内的建设项目的审查。
-/

/- 市水行政主管部门审查。市管范围内其他河道项目，或非湟水及大通河的黄河一级支流管理范围内小型项目，归市水行政主管部门审查。 -/
def cityProjectReviewApplies (withinCity otherRiverProject firstTierSmallProject excludedRiver : Bool) : Bool :=
  withinCity && (otherRiverProject || (firstTierSmallProject && !excludedRiver))
theorem cityProjectReviewTrigger (withinCity otherRiverProject firstTierSmallProject excludedRiver : Bool) :
    cityProjectReviewApplies withinCity otherRiverProject firstTierSmallProject excludedRiver = true ↔ (withinCity = true) ∧ ((otherRiverProject = true) ∨ ((firstTierSmallProject = true) ∧ (excludedRiver = false))) := by
  cases withinCity <;> cases otherRiverProject <;> cases firstTierSmallProject <;> cases excludedRiver <;> decide
example : cityProjectReviewApplies true false true false = true := by decide
example : cityProjectReviewApplies true false true true = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市河道管理条例»
