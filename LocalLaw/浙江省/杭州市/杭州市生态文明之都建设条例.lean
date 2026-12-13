import Std

/- 《杭州市生态文明之都建设条例》
杭州市人民代表大会 · 索引公布日 2025-08-12，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市生态文明之都建设条例»

/- 原文
第五十五条　市和区、县（市）人民政府应当合理规划城镇功能布局，保持城镇特色风貌；建设承载历史记忆、体现地域特征、富有地方特色的美丽城镇群，持续完善城镇环境基础设施，形成宜居宜业的镇村生活圈。
-/

/- 市和区、县（市）人民政府的美丽城镇建设。建成的美丽城镇群兼有历史记忆、地域特征和地方特色，相关建设还包括合理布局、保持风貌、持续完善环境基础设施和形成宜居宜业生活圈 -/
def fulfillsTownDevelopment (plannedLayout retainedCharacter historicalMemory
    regionalFeatures localCharacter improvedInfrastructure livableAndWorkable : Prop) : Prop :=
  plannedLayout ∧ retainedCharacter ∧ (historicalMemory ∧ regionalFeatures ∧ localCharacter) ∧
    improvedInfrastructure ∧ livableAndWorkable

theorem townClusterHasRequiredCharacter
    (plannedLayout retainedCharacter historicalMemory regionalFeatures localCharacter
      improvedInfrastructure livableAndWorkable : Prop)
    (complies : fulfillsTownDevelopment plannedLayout retainedCharacter historicalMemory
      regionalFeatures localCharacter improvedInfrastructure livableAndWorkable) :
    historicalMemory ∧ regionalFeatures ∧ localCharacter :=
  complies.2.2.1

example : fulfillsTownDevelopment True True True True True True True := by
  unfold fulfillsTownDevelopment
  decide
example : ¬ fulfillsTownDevelopment True True True False True True True := by
  unfold fulfillsTownDevelopment
  decide

/- 原文
第七十四条　本市建立自然资源统一调查评价监测体系。规划和自然资源主管部门应当会同林业、水利、农业农村等部门，根据职责分工落实自然资源调查监测任务，对土地、矿产、森林、水、湿地等自然资源开展调查、评价、监测，建立自然资源数据库，并依法公开调查监测成果。
-/

/- 规划和自然资源主管部门的自然资源调查监测。依职责联合有关部门落实调查监测，开展调查、评价、监测，建立数据库并依法公开成果 -/
def fulfillsResourceSurveyDuties (jointWorkByRole survey evaluation monitoring
    database lawfulPublication : Prop) : Prop :=
  jointWorkByRole ∧ survey ∧ evaluation ∧ monitoring ∧ database ∧ lawfulPublication

theorem databaseAloneDoesNotCompleteDuties
    (jointWorkByRole survey evaluation monitoring database lawfulPublication : Prop)
    (_hasDatabase : database) (missingPublication : ¬ lawfulPublication) :
    ¬ fulfillsResourceSurveyDuties jointWorkByRole survey evaluation monitoring
      database lawfulPublication :=
  fun complies => missingPublication complies.2.2.2.2.2

example : fulfillsResourceSurveyDuties True True True True True True := by
  unfold fulfillsResourceSurveyDuties
  decide
example : ¬ fulfillsResourceSurveyDuties True True True True True False := by
  unfold fulfillsResourceSurveyDuties
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市生态文明之都建设条例»


/- 《杭州市生态文明之都建设条例》
杭州市人民代表大会 · 索引公布日 2025-08-12，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市生态文明之都建设条例».Extra1

/- 原文
第一条　为了建设生态文明之都，打造美丽中国样本，推进人与自然和谐共生的现代化，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。以生态文明之都、美丽中国样本和人与自然和谐共生的现代化为立法目标，结合本市实际 -/
def coversPurposes (ecologicalCity nationalExample harmonyModernization : Bool) : Bool :=
  ecologicalCity && nationalExample && harmonyModernization

theorem cityGoalRequired (nationalExample harmonyModernization : Bool) :
    coversPurposes false nationalExample harmonyModernization = false := by rfl

example : coversPurposes true true true = true := by decide
example : coversPurposes true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市生态文明之都建设条例».Extra1
