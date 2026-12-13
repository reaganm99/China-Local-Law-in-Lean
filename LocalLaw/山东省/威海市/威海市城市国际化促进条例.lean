import Std

/- 《威海市城市国际化促进条例》
威海市人民代表大会常务委员会 · 索引公布日 2021-08-03，施行日 2021-08-03
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
-/

namespace LocalLaw.«山东省».«威海市».«威海市城市国际化促进条例»

/- 原文
第十四条　市、区（县级市）人民政府应当规划建设或者改造一批国际街区和社区，完善教育、文化、医疗、休闲等配套设施，提供符合国际标准的原生态生活服务环境。
-/

/- 市、区（县级市）政府建设或改造国际街区和社区及完善配套设施的要求。以规划建设或改造及四类列举配套设施为检查项。 -/
def internationalCommunityRequirementsMet
    (plannedNewBuild plannedRenovation education culture medical leisure : Bool) : Bool :=
  (plannedNewBuild || plannedRenovation) && education && culture && medical && leisure

theorem internationalCommunityRequiresMedicalSupport
    (plannedNewBuild plannedRenovation : Bool)
    (h : (plannedNewBuild || plannedRenovation) = true) (medical : Bool) :
    internationalCommunityRequirementsMet plannedNewBuild plannedRenovation
      true true medical true = medical := by
  cases medical <;> simp [internationalCommunityRequirementsMet, h]

example : internationalCommunityRequirementsMet false true true true true true = true := by decide
example : internationalCommunityRequirementsMet true false true true false true = false := by decide

/- 原文
第五十条　建立国际友人奖励制度。对本市经济社会发展和国际交流作出突出贡献的外籍人员，市人民政府可以授予"威海市荣誉市民"称号或者授予"威海友谊奖"。
-/

/- 市人民政府授予两种国际友人奖励的条文授权条件。将外籍身份、对本市经济社会发展和国际交流的突出贡献及所选奖励纳入授权检查。 -/
inductive InternationalAward where
  | honoraryCitizen
  | friendshipAward
  | other

def internationalAwardAuthorized
    (foreignNational socialEconomicContribution exchangeContribution : Bool)
    (award : InternationalAward) : Bool :=
  match award with
  | .honoraryCitizen | .friendshipAward =>
    foreignNational && socialEconomicContribution && exchangeContribution
  | .other => false

theorem listedInternationalAwardRequiresForeignStatus
    (foreignNational : Bool) (award : InternationalAward)
    (h : award = .honoraryCitizen ∨ award = .friendshipAward) :
    internationalAwardAuthorized foreignNational true true award = foreignNational := by
  rcases h with h | h <;> subst award <;> cases foreignNational <;> decide

example : internationalAwardAuthorized true true true .honoraryCitizen = true := by decide
example : internationalAwardAuthorized true true false .friendshipAward = false := by decide
example : internationalAwardAuthorized true true true .other = false := by decide

end LocalLaw.«山东省».«威海市».«威海市城市国际化促进条例»


/- 《威海市城市国际化促进条例》
威海市人民代表大会常务委员会 · 索引公布日 2021-08-03，施行日 2021-08-03
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
-/

namespace LocalLaw.«山东省».«威海市».«威海市城市国际化促进条例».Extra3

/- 原文
第三条　本市城市国际化的战略目标是通过建设开放之城、海洋之城、创新之城、生态之城、宜居之城，打造具有国际要素集聚能力、全球目光吸引能力、国家对外战略承接能力、创新驱动发展能力，具备专精特色的蓝色活力之都。
-/

/- 战略目标的建设方向与能力要求。五个建设方向和四项能力共同构成条文列举的目标要素，专精特色和蓝色活力一并保留。 -/
def hasStrategicGoals (openCity marineCity innovativeCity ecologicalCity livableCity
    attractsFactors attractsAttention servesNationalStrategy innovationDriven
    specialized blueVitality : Bool) : Bool :=
  openCity && marineCity && innovativeCity && ecologicalCity && livableCity &&
    attractsFactors && attractsAttention && servesNationalStrategy && innovationDriven &&
    specialized && blueVitality

theorem capabilitiesRequired (a b c d e f : Bool) :
    hasStrategicGoals true true true true true a b c d e f =
      (a && b && c && d && e && f) := by rfl

example : hasStrategicGoals true true true true true true true true true true true = true := by decide
example : hasStrategicGoals true true true true true true true false true true true = false := by decide

/- 原文
第二十条　积极参加国际组织发起的儿童友好型城市、老年友好型城市等创建活动。
-/

/- 国际组织发起的友好型城市创建活动。积极参加国际组织发起的儿童友好型、老年友好型等城市创建活动。 -/
inductive Campaign where
  | childFriendly | seniorFriendly | other (comparableCreationActivity : Bool)

def callsForActiveParticipation (internationalOrganizationInitiated : Bool)
    (campaign : Campaign) : Bool :=
  internationalOrganizationInitiated && (match campaign with
    | .childFriendly | .seniorFriendly => true
    | .other comparable => comparable)

theorem namedCampaignsCovered :
    callsForActiveParticipation true .childFriendly = true ∧
    callsForActiveParticipation true .seniorFriendly = true := by decide

example : callsForActiveParticipation true (.other true) = true := by decide
example : callsForActiveParticipation false .childFriendly = false := by decide

/- 原文
第三十条　市、区（县级市）人民政府制定产业发展规划和政策，应当结合区位、经济、文化等特色优势，立足日韩、面向全球，深度融入"一带一路"建设，全方位对接国家开放发展战略，拓展开放发展空间，实现产业国际化融合。
-/

/- 市、区和县级市人民政府制定产业发展规划和政策。制定时结合特色优势、立足日韩并面向全球、融入一带一路、对接国家开放战略，并以拓展开放空间和产业国际化融合为方向。 -/
inductive Government where
  | city | district | countyLevelCity | other

def coveredIndustryPlanning (government : Government) (industrialPlanOrPolicy : Bool) : Bool :=
  industrialPlanOrPolicy && (match government with
    | .city | .district | .countyLevelCity => true
    | .other => false)

def fulfillsIndustryPlanningRule (government : Government) (industrialPlanOrPolicy
    usesLocalStrengths basedOnJapanAndKorea globalOrientation beltAndRoad alignedWithNationalStrategy
    expandsOpening pursuesInternationalIntegration : Bool) : Bool :=
  if coveredIndustryPlanning government industrialPlanOrPolicy then
    usesLocalStrengths && basedOnJapanAndKorea && globalOrientation && beltAndRoad &&
      alignedWithNationalStrategy && expandsOpening && pursuesInternationalIntegration
  else true

theorem globalOrientationRequired (government : Government)
    (covered : coveredIndustryPlanning government true = true) :
    fulfillsIndustryPlanningRule government true true true false true true true true = false := by
  simp [fulfillsIndustryPlanningRule, covered]

example : fulfillsIndustryPlanningRule .district true true true true true true true true = true := by decide
example : fulfillsIndustryPlanningRule .countyLevelCity true true true true false true true true = false := by decide

/- 原文
第三十四条　对标国际生态与经济可持续良性互动城市，建设国际水准的生态治理运行体系，全面提升低碳经济发展水平，打造蓝碳产业发展领先城市。
-/

/- 国际对标和生态经济发展目标。落实对标、生态治理体系、低碳经济提升及蓝碳产业领先城市四个建设要求。 -/
def achievesEcologicalDevelopmentGoals (internationalBenchmark internationalGovernance
    raisesLowCarbonDevelopment buildsBlueCarbonLeader : Bool) : Bool :=
  internationalBenchmark && internationalGovernance && raisesLowCarbonDevelopment &&
    buildsBlueCarbonLeader

theorem governanceAloneInsufficient (benchmark lowCarbon blueCarbon : Bool) :
    achievesEcologicalDevelopmentGoals benchmark true lowCarbon blueCarbon =
      (benchmark && lowCarbon && blueCarbon) := by
  cases benchmark <;> rfl

example : achievesEcologicalDevelopmentGoals true true true true = true := by decide
example : achievesEcologicalDevelopmentGoals true true true false = false := by decide

end LocalLaw.«山东省».«威海市».«威海市城市国际化促进条例».Extra3
