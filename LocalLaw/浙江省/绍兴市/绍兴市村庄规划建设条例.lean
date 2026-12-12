import Std

/- 《绍兴市村庄规划建设条例》
绍兴市人民代表大会 · 索引公布日 2020-08-18，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市村庄规划建设条例»

/- 原文
第八条　村庄规划编制应当先行综合评估村庄人口变化、区位条件、自然环境、聚落特征、建筑风貌、历史文化、产业特色和发展趋势等要素，符合市、县（市）国土空间总体规划和村庄布局规划，落实生态保护红线和永久基本农田保护红线，遵循国家和省有关村庄规划编制规范。
-/

/- 村庄规划编制的并行要求。分别建模先行综合评估、规划符合性、两类保护红线和编制规范 -/
def villagePlanRequirements
    (priorAssessment spatialPlan layoutPlan ecologicalLine farmlandLine standards : Bool) : Bool :=
  priorAssessment && spatialPlan && layoutPlan && ecologicalLine && farmlandLine && standards

theorem farmlandRedLineRequired (assessment spatial layout ecology standards : Bool) :
    villagePlanRequirements assessment spatial layout ecology false standards = false := by
  simp [villagePlanRequirements]

example : villagePlanRequirements true true true true true true = true := by decide
example : villagePlanRequirements true true false true true true = false := by decide

/- 原文
第二十一条　进村主要道路应当按照公路或者市政道路工程技术标准进行建设和改造，逐步改善村庄出行条件。
村庄主要道路应当布局合理，确保人员车辆进出畅通，硬化路面并同步建设排水设施。村庄道路两侧的建筑物应当与道路保持合理距离。
村民委员会应当根据村庄规划要求组织建设公共停车场或者设置停车泊位。
-/

/- 村庄主要道路的建设要求。检查布局合理、通行畅通、路面硬化与同步建设排水设施 -/
def mainVillageRoadRequirements
    (reasonableLayout unobstructedTravel paved concurrentDrainage : Bool) : Bool :=
  reasonableLayout && unobstructedTravel && paved && concurrentDrainage

theorem drainageMustBeBuiltConcurrently (layout travel paved : Bool) :
    mainVillageRoadRequirements layout travel paved false = false := by
  simp [mainVillageRoadRequirements]

example : mainVillageRoadRequirements true true true true = true := by decide
example : mainVillageRoadRequirements true false true true = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市村庄规划建设条例»
