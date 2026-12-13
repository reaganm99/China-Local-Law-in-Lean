import Std

/- 《大同市城乡规划条例》
大同市人民代表大会常务委员会 · 索引公布日 2014-11-28，施行日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
-/

namespace LocalLaw.«山西省».«大同市».«大同市城乡规划条例»

/- 原文
第二十三条　批准的城乡规划，由组织编制机关依法向社会公布，法律、行政法规规定不得公开的除外。
-/

/- 批准后的城乡规划公布。组织编制机关应依法向社会公布已批准的城乡规划，法律或行政法规规定不得公开的除外。 -/
def planningPublicationRequired
    (approved statuteProhibits regulationProhibits : Bool) : Bool :=
  approved && !(statuteProhibits || regulationProhibits)

theorem eitherStatutoryProhibitionPrecludesDuty (statuteProhibits regulationProhibits : Bool)
    (prohibited : (statuteProhibits || regulationProhibits) = true) :
    planningPublicationRequired true statuteProhibits regulationProhibits = false := by
  simp [planningPublicationRequired, prohibited]

example : planningPublicationRequired true false false = true := by decide
example : planningPublicationRequired true false true = false := by decide
example : planningPublicationRequired false false false = false := by decide

/- 原文
第二十六条　城镇旧区改造应当整体规划，合理确定建设规模，成片开发；保护历史文化遗产、历史环境，传承传统风貌；完善绿地、商业网点、停车场等基础设施和公共服务设施，优化城市交通，增强城市综合功能。
-/

/- 城镇旧区改造的规划与开发要求。刻画整体规划、合理确定建设规模及成片开发三项要求。 -/
def oldDistrictPlanningRequirementsMet
    (overallPlan reasonableScale contiguousDevelopment : Bool) : Bool :=
  overallPlan && reasonableScale && contiguousDevelopment

theorem piecemealRedevelopmentFailsPlanningRequirements (overallPlan reasonableScale : Bool) :
    oldDistrictPlanningRequirementsMet overallPlan reasonableScale false = false := by
  simp [oldDistrictPlanningRequirementsMet]

example : oldDistrictPlanningRequirementsMet true true true = true := by decide
example : oldDistrictPlanningRequirementsMet true true false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市城乡规划条例»
