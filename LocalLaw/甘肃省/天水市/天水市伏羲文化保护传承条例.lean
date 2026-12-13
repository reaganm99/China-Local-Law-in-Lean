import Std

/- 《天水市伏羲文化保护传承条例》
天水市人民代表大会常务委员会 · 索引公布日 2023-10-25，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
-/

namespace LocalLaw.«甘肃省».«天水市».«天水市伏羲文化保护传承条例»

/- 原文
第三条　本条例所称伏羲文化保护传承对象包括：本市行政区域内的伏羲庙、卦台山等与伏羲相关的古建筑、古遗址及文物，伏羲祭典，有关的民俗、口头传说及其文字记录等非物质文化遗产。
-/

/- 市域内两类伏羲文化保护传承对象。以市域内已认定的伏羲相关古迹文物或相关非遗为本模型两类对象 -/
def relevantRelicIncludedRule (localRelevantSiteOrRelic localRelevantIntangibleHeritage : Bool) : Bool :=
  localRelevantSiteOrRelic || localRelevantIntangibleHeritage
theorem relevantRelicIncluded (localRelevantSiteOrRelic localRelevantIntangibleHeritage : Bool) : localRelevantSiteOrRelic = true → relevantRelicIncludedRule localRelevantSiteOrRelic localRelevantIntangibleHeritage = true := by
  cases localRelevantSiteOrRelic <;> cases localRelevantIntangibleHeritage <;> decide
example : relevantRelicIncludedRule true false = true := by decide
example : relevantRelicIncludedRule false false = false := by decide

/- 原文
第四条　伏羲文化保护传承应当坚持中国共产党的领导，坚持以人民为中心，坚持创造性转化、创新性发展，贯彻保护为主、抢救第一、合理利用、传承发展的工作方针，坚持统筹规划、科学保护，坚持政府负责、部门协同、社会参与的原则。
-/

/- 保护传承的统筹规划与科学保护。保护传承坚持统筹规划和科学保护 -/
def coordinatedPlanRequiresScientificProtectionRule (coordinatedPlanning scientificProtection : Bool) : Bool :=
  coordinatedPlanning && scientificProtection
theorem coordinatedPlanRequiresScientificProtection (coordinatedPlanning scientificProtection : Bool) : coordinatedPlanRequiresScientificProtectionRule coordinatedPlanning scientificProtection = true → scientificProtection = true := by
  cases coordinatedPlanning <;> cases scientificProtection <;> decide
example : coordinatedPlanRequiresScientificProtectionRule true true = true := by decide
example : coordinatedPlanRequiresScientificProtectionRule true false = false := by decide

end LocalLaw.«甘肃省».«天水市».«天水市伏羲文化保护传承条例»
