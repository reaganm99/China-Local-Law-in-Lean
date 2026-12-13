import Std

/- 《枣庄市锂电产业发展促进条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市锂电产业发展促进条例»

/- 原文
第九条　市人民政府设立由高等院校、科研机构、企业、行业协会和有关方面专家组成的锂电产业发展战略咨询专家委员会，为锂电产业发展规划编制、政策措施制定、关键技术攻关、重大项目推进等提供咨询意见。
-/

/- 战略咨询专家委员会的组成。市人民政府设立由高等院校、科研机构、企业、行业协会和有关方面专家组成的委员会 -/
def committeeComposition (universities researchInstitutes enterprises industryAssociations
    relevantExperts : Bool) : Bool :=
  universities && researchInstitutes && enterprises && industryAssociations && relevantExperts

theorem committeeRequiresIndustryAssociation (universities researchInstitutes enterprises
    relevantExperts : Bool) :
    committeeComposition universities researchInstitutes enterprises false relevantExperts =
      false := by
  simp [committeeComposition]

example : committeeComposition true true true true true = true := by decide
example : committeeComposition true false true true true = false := by decide

/- 原文
第三十条　对锂电产业在新增建设用地规划空间和计划指标配比上给予支持，保障锂电产业发展合理用地需求。采取弹性年期出让、先租后让、租让结合、长期租赁等多种灵活供地方式，做好锂电产业土地供应工作。
-/

/- 新增建设用地支持。对锂电产业在规划空间和计划指标配比两个方面给予支持 -/
def landSupport (planningSpace planAllocation : Bool) : Bool :=
  planningSpace && planAllocation

theorem landSupportRequiresAllocation (planningSpace : Bool) :
    landSupport planningSpace false = false := by
  simp [landSupport]

example : landSupport true true = true := by decide
example : landSupport true false = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市锂电产业发展促进条例»


/- 《枣庄市锂电产业发展促进条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市锂电产业发展促进条例».Extra18

/- 原文
第十八条　依托山东省锂电产业创新创业共同体平台开展产业共性技术攻关，系统推进成果转化、企业孵化、上市培育、公共平台搭建、人才引进培养等核心任务。
-/

/- 共性技术攻关的平台依托及条文明列的核心任务。依托山东省锂电产业创新创业共同体平台开展产业共性技术攻关，并系统推进条文明列的六类核心任务。 -/
structure IndustryProgram where
  sharedTechnologyResearchOnConsortiumPlatform : Bool
  resultsCommercialization : Bool
  enterpriseIncubation : Bool
  listingPreparation : Bool
  publicPlatformDevelopment : Bool
  talentRecruitmentAndTraining : Bool

def coreTasksAdvanced (program : IndustryProgram) : Bool :=
  program.resultsCommercialization && program.enterpriseIncubation &&
    program.listingPreparation && program.publicPlatformDevelopment &&
    program.talentRecruitmentAndTraining

def implementsArticle18 (program : IndustryProgram) : Bool :=
  program.sharedTechnologyResearchOnConsortiumPlatform && coreTasksAdvanced program

theorem sharedTechnologyWorkAndCoreTasks (program : IndustryProgram) :
    implementsArticle18 program = true ↔
      program.sharedTechnologyResearchOnConsortiumPlatform = true ∧ coreTasksAdvanced program = true := by
  simp [implementsArticle18]

example : implementsArticle18 ⟨true, true, true, true, true, true⟩ = true := by decide
example : implementsArticle18 ⟨false, true, true, true, true, true⟩ = false := by decide
example : implementsArticle18 ⟨true, true, true, true, false, true⟩ = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市锂电产业发展促进条例».Extra18
