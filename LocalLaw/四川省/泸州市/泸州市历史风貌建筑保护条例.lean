import Std

/- 《泸州市历史风貌建筑保护条例》
泸州市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市历史风貌建筑保护条例»

/- 原文
第七条　市人民政府应当设立历史风貌建筑保护专家委员会（以下简称"专家委员会"），负责历史风貌建筑保护的有关评审工作，对建设和管理中的重大事项实施论证，为保护委员会以及相关部门的决策提供咨询意见。
专家委员会由规划、建筑、园林、文物、历史、社会、经济和法律等方面的专家组成。
-/

/- 专家委员会法定职责。专家委员会负责评审、重大事项论证和提供决策咨询。 -/
def expertFunctionsCovered (reviews deliberation advice : Bool) : Bool :=
  reviews && deliberation && advice

theorem expert_functions_require_deliberation (r a : Bool) : expertFunctionsCovered r false a = false := by
  simp [expertFunctionsCovered, *]

example : expertFunctionsCovered true true true = true := by decide
example : expertFunctionsCovered true false true = false := by decide

/- 原文
第十三条　具有较高的历史文化价值、突出的建筑艺术特征或者一定的科学文化价值，且不属于文物建筑的建（构）筑物，但符合下列条件之一的，可以认定为历史建筑：
（一）能够反映泸州历史文化和民俗传统，具有特定时代特征和山水环境地域特色；
（二）与重要政治、经济、文化、军事等历史事件或者历史名人相关联；
（三）建筑形体、空间、色彩、细部和装饰等代表一定时期建筑设计风格和艺术特色；
（四）建筑材料、建筑结构、施工工艺代表了一定历史时期建造科学和技术；
（五）具有其他重大历史文化意义的码头、渡口、桥梁、作坊、商铺、厂房、仓库和宗教场所等；
（六）在一定地域内具有标志性或者象征性，具有群体心理认同感；
（七）具有其他价值和特征的。
符合前款规定，已经严重破损或者灭失但是具有重要历史文化价值的建（构）筑物，按照历史原貌修复重建的，也可以确定为历史建筑。
-/

/- 第一款价值和身份门槛及列举条件。达到价值门槛、非文物建筑且符合至少一项列举条件时具备第一款认定条件。 -/
def historicBuildingEligible (qualifyingValue relicBuilding meetsListedCondition : Bool) : Bool :=
  qualifyingValue && !relicBuilding && meetsListedCondition

theorem relic_building_excluded (v c : Bool) : historicBuildingEligible v true c = false := by
  simp [historicBuildingEligible, *]

example : historicBuildingEligible true false true = true := by decide
example : historicBuildingEligible true true true = false := by decide

/- 原文
第十四条　不属于文物建筑，也未公布为历史建筑的建（构）筑物，但符合下列条件之一的，可以认定为传统风貌建筑：
（一）对传统格局和历史风貌的形成具有价值和意义；
（二）具有一定建成年代，能够反映历史风貌和地方特色。
-/

/- 传统风貌建筑认定条件。非文物建筑、未公布为历史建筑且满足两类价值条件之一。 -/
def traditionalBuildingEligible (relic publishedHistoric patternValue ageAndLocalCharacter : Bool) : Bool :=
  !relic && !publishedHistoric && (patternValue || ageAndLocalCharacter)

theorem published_historic_building_excluded (r p a : Bool) : traditionalBuildingEligible r true p a = false := by
  simp [traditionalBuildingEligible, *]

example : traditionalBuildingEligible false false false true = true := by decide
example : traditionalBuildingEligible false true true true = false := by decide

/- 原文
第十五条　未被确定为历史文化街区，但符合下列条件的区域，可以认定为传统风貌建筑区：
（一）彰显传统风貌特征的建筑集中成片，或者传统街巷保存较为完整；
（二）空间格局、景观形态、建筑样式等能够较完整地体现地方某一历史时期地域文化特点。
-/

/- 传统风貌建筑区认定条件。非已确定历史文化街区并具备建筑或街巷条件，以及历史时期地域文化体现条件。 -/
def traditionalDistrictEligible (historicDistrict clusteredBuildings preservedStreets reflectsLocalPeriod : Bool) : Bool :=
  !historicDistrict && (clusteredBuildings || preservedStreets) && reflectsLocalPeriod

theorem preserved_streets_can_satisfy_first_condition : traditionalDistrictEligible false false true true = true := by
  simp [traditionalDistrictEligible, *]

example : traditionalDistrictEligible false true false true = true := by decide
example : traditionalDistrictEligible false false true false = false := by decide

/- 原文
第十六条　历史建筑和传统风貌建筑的认定，由市、县人民政府住房城乡建设主管部门在征求建（构）筑物所有权人、利害关系人以及社会公众意见后，会同同级城乡规划、文物等有关部门进行初审，经专家委员会评审后，报市、县人民政府确定。
对于具有重大历史文化价值，但所有权人对被认定为历史建筑、传统风貌建筑有异议的，市、县（区）人民政府可以在实施腾迁或者收购以后，按照前款规定的程序确定。
-/

/- 第一款初审和报请确定程序。征求各方意见后会同有关部门初审，经专家评审后报政府确定。 -/
def maySubmitForDesignation (consultedAllGroups jointPreliminaryReview expertReview : Bool) : Bool :=
  consultedAllGroups && jointPreliminaryReview && expertReview

theorem designation_submission_requires_expert_review (c j : Bool) : maySubmitForDesignation c j false = false := by
  simp [maySubmitForDesignation, *]

example : maySubmitForDesignation true true true = true := by decide
example : maySubmitForDesignation true true false = false := by decide

/- 原文
第四十九条　市、县（区）人民政府应当根据保护图则、保护规划和合理利用的需要，完善历史风貌建筑和历史风貌建筑区周边道路、供水、排水、供电、环卫、消防和安防等设施。
前款规定的设施，因保护需要无法按照现行技术标准和规范建设管理的，相关部门应当制定适应保护需要的建设管理要求和保障方案。
-/

/- 第二款建设管理要求和保障方案。因保护需要无法按现行技术标准和规范建设管理时，相关部门须制定适应保护需要的要求和方案。 -/
def adaptedRequirementsAndPlanRequired (preservationNeeds cannotFollowStandardsBecauseOfPreservation : Bool) : Bool :=
  preservationNeeds && cannotFollowStandardsBecauseOfPreservation

theorem current_standards_possible_no_special_trigger : adaptedRequirementsAndPlanRequired true false = false := by
  simp [adaptedRequirementsAndPlanRequired, *]

example : adaptedRequirementsAndPlanRequired true true = true := by decide
example : adaptedRequirementsAndPlanRequired true false = false := by decide

/- 原文
第五十九条　本条例下列用语的含义：
（一）泸州历史城区，是指《泸州历史文化名城保护规划》确定的，位于泸州市江阳区中心半岛，原老城墙范围以内,北至沱江岸线,南至白招牌路和三星街的泸州大曲窖池南侧外墙,西至枇杷沟,东至长江岸线的区域。
（二）文物建筑，是指已公布为各级文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物中的建（构）筑物。
-/

/- 第二项文物建筑定义。已公布为文物保护单位或尚未核定公布的不可移动文物中的建构筑物属于文物建筑。 -/
def isCulturalRelicBuilding (builtStructure publishedProtectedUnit unpublishedImmovableRelic : Bool) : Bool :=
  builtStructure && (publishedProtectedUnit || unpublishedImmovableRelic)

theorem unpublished_immovable_relic_structure_included : isCulturalRelicBuilding true false true = true := by
  simp [isCulturalRelicBuilding, *]

example : isCulturalRelicBuilding true true false = true := by decide
example : isCulturalRelicBuilding true false false = false := by decide

end LocalLaw.«四川省».«泸州市».«泸州市历史风貌建筑保护条例»
