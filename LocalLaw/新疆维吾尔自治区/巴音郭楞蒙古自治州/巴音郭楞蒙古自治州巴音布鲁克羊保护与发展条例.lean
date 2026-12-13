import Std

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2026-08-20，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例»

/- 原文
第八条　巴音布鲁克羊生产经营者可以依法成立巴音布鲁克羊遗传资源保护与产业发展商会、协会等行业组织，为成员提供信息、技术、营销、培训等服务，规范行业自律管理，维护行业公平竞争，开展交流合作。
-/

/- 行业组织成立条件。生产经营者可以依法成立商会、协会等行业组织 -/
def mayFormTradeOrganization (operator compliesWithLaw : Bool) : Bool :=
  operator && compliesWithLaw

theorem formationRequiresBothConditions (operator compliesWithLaw : Bool)
    (h : mayFormTradeOrganization operator compliesWithLaw = true) :
    operator = true ∧ compliesWithLaw = true := by
  simpa [mayFormTradeOrganization] using h

example : mayFormTradeOrganization true true = true := by decide
example : mayFormTradeOrganization true false = false := by decide

/- 原文
第二十五条　自治州、有关县（市）人民政府应当积极争取国家、自治区项目和资金支持，研究制定畜牧良种、饲草料、圈舍改造、农机购置等农牧业政策补贴，提升生产经营积极性。
巴音布鲁克羊生产经营者用地符合规定的，享受设施农业用地政策。
-/

/- 第二款。巴音布鲁克羊生产经营者用地符合规定的享受设施农业用地政策 -/
def eligibleForFacilityLandPolicy (operator landUseCompliant : Bool) : Bool :=
  operator && landUseCompliant

theorem noncompliantLandFailsEligibility (operator : Bool) :
    eligibleForFacilityLandPolicy operator false = false := by
  simp [eligibleForFacilityLandPolicy]

example : eligibleForFacilityLandPolicy true true = true := by decide
example : eligibleForFacilityLandPolicy true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例»


/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2026-08-20，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例».Extra3

/- 原文
第三条　本条例所称巴音布鲁克羊，是指列入《国家级畜禽遗传资源保护名录》，主产于巴音郭楞蒙古自治州和静县巴音布鲁克草原，具有遗传性能稳定、耐高寒、抗病力强、耐粗饲等特点的地方品种羊。
-/

/- 地方品种的法律范围。名录所列且主产于和静县巴音布鲁克草原、具有条示品种特性的地方羊纳入条例定义 -/
def registeredBayinbulukeSheepDefinition (domesticSheepBreed listedInNationalRegistry principalOriginBayinbulukeGrassland legallyDescribedBreedTraits : Bool) : Bool :=
  domesticSheepBreed && listedInNationalRegistry && principalOriginBayinbulukeGrassland && legallyDescribedBreedTraits

theorem registeredBayinbulukeSheepDefinitionBoundary :
    registeredBayinbulukeSheepDefinition true true true true = true ∧ registeredBayinbulukeSheepDefinition true true true false = false := by decide

example : registeredBayinbulukeSheepDefinition true true true true = true := by decide
example : registeredBayinbulukeSheepDefinition true true true false = false := by decide

/- 原文
第四条　巴音布鲁克羊遗传资源保护与产业发展工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持政府主导、社会参与、保护优先、高效利用、科技支撑、绿色发展的原则，实现经济效益、社会效益和生态效益的有机统一。
-/

/- 保护和产业发展原则。坚持党的领导、政府主导社会参与、保护优先高效利用及科技支撑绿色发展 -/
def bayinbulukeConservationGovernance (partyLeadership governmentLed societalParticipation conservationPriority efficientUse scienceSupport greenDevelopment : Bool) : Bool :=
  partyLeadership && governmentLed && societalParticipation && conservationPriority && efficientUse && scienceSupport && greenDevelopment

theorem bayinbulukeConservationGovernanceBoundary :
    bayinbulukeConservationGovernance true true true true true true true = true ∧ bayinbulukeConservationGovernance true true true true true true false = false := by decide

example : bayinbulukeConservationGovernance true true true true true true true = true := by decide
example : bayinbulukeConservationGovernance true true true true true true false = false := by decide

/- 原文
第九条　巴音布鲁克羊遗传资源保护范围包括活体、卵子、精液、胚胎、基因物质等遗传材料。
-/

/- 遗传资源的管理类别。巴音布鲁克羊活体与本条列明的遗传材料纳入保护范围 -/
def protectedBayinbulukeMaterialCategory (derivedFromBayinbulukeSheep liveAnimal listedGeneticMaterial : Bool) : Bool :=
  derivedFromBayinbulukeSheep && (liveAnimal || listedGeneticMaterial)

theorem protectedBayinbulukeMaterialCategoryBoundary :
    protectedBayinbulukeMaterialCategory true true true = true ∧ protectedBayinbulukeMaterialCategory false true true = false := by decide

example : protectedBayinbulukeMaterialCategory true true true = true := by decide
example : protectedBayinbulukeMaterialCategory false true true = false := by decide

/- 原文
第十三条　巴音布鲁克羊遗传资源保护区、保种场内不得引进其他品种种羊与巴音布鲁克羊杂交，依法进行科学研究的除外。
-/

/- 保种场与保护区的禁令和科研例外。保护区和保种场禁止以他种种羊实施本条禁止行为，依法开展科研除外 -/
def breedingRestrictionInPreservationAreas (preservationArea breedingConservationFarm interbreedCrossing lawfulScientificResearch : Bool) : Bool :=
  (preservationArea || breedingConservationFarm) && interbreedCrossing && !lawfulScientificResearch

theorem breedingRestrictionInPreservationAreasBoundary :
    breedingRestrictionInPreservationAreas true true true false = true ∧ breedingRestrictionInPreservationAreas true true true true = false := by decide

example : breedingRestrictionInPreservationAreas true true true false = true := by decide
example : breedingRestrictionInPreservationAreas true true true true = false := by decide

/- 原文
第十四条　享受中央和自治区财政资金支持的巴音布鲁克羊遗传资源保护区、保种场，未经国务院农业农村主管部门或者自治区农业农村主管部门批准不得擅自处理受保护的巴音布鲁克羊遗传资源。
-/

/- 财政支持单位处理受保护资源的审批。享受中央和自治区财政支持的保护区保种场处理受保护资源须经国务院或自治区农业农村主管部门批准 -/
def subsidizedResourceDisposalApproval (coveredConservationEntity supportedByCentralAndRegionalFunds protectedResourceDisposal nationalAgricultureApproval regionalAgricultureApproval : Bool) : Bool :=
  coveredConservationEntity && supportedByCentralAndRegionalFunds && protectedResourceDisposal && (nationalAgricultureApproval || regionalAgricultureApproval)

theorem subsidizedResourceDisposalApprovalBoundary :
    subsidizedResourceDisposalApproval true true true true true = true ∧ subsidizedResourceDisposalApproval true true false true true = false := by decide

example : subsidizedResourceDisposalApproval true true true true true = true := by decide
example : subsidizedResourceDisposalApproval true true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例».Extra3
