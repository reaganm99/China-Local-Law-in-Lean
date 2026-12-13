import Std

/- 《盐城市饮用水安全保护条例》
盐城市人民代表大会常务委员会 · 索引公布日 2020-12-10，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市饮用水安全保护条例»

/- 原文
第九条　市、县（市、区）人民政府供水主管部门应当根据上一级城乡供水专项规划、本级国民经济和社会发展规划、国土空间总体规划以及水资源综合规划，会同有关部门编制城乡供水专项规划。城乡供水专项规划经上一级供水主管部门技术论证，报本级人民政府批准后组织实施。
-/

/- 城乡供水专项规划组织实施的程序条件。组织实施前须经上一级供水主管部门技术论证，并由本级人民政府批准 -/
def waterPlanImplementationProcedure (higherTechnicalReview localGovernmentApproval : Bool) :
    Bool :=
  higherTechnicalReview && localGovernmentApproval

theorem implementation_requires_local_approval (review : Bool) :
    waterPlanImplementationProcedure review false = false := by
  cases review <;> rfl

example : waterPlanImplementationProcedure true true = true := rfl
example : waterPlanImplementationProcedure false true = false := rfl

/- 原文
第十二条　新建居民住宅供水设施应当按照一户一表、水表出户的要求进行设计和建设。
已建居民住宅供水设施不符合前款要求的，供水主管部门应当编制改造计划，改造计划报本级人民政府批准后组织实施。
-/

/- 已建居民住宅供水设施的改造计划义务。已建设施未满足一户一表或水表出户要求时，供水主管部门应编制改造计划 -/
def retrofitPlanRequired (existingFacility oneMeterPerHousehold metersOutside : Bool) :
    Bool :=
  existingFacility && !(oneMeterPerHousehold && metersOutside)

theorem indoor_meter_triggers_retrofit_plan :
    ∀ oneMeterPerHousehold, retrofitPlanRequired true oneMeterPerHousehold false = true := by
  intro oneMeterPerHousehold
  cases oneMeterPerHousehold <;> rfl

example : retrofitPlanRequired true false true = true := rfl
example : retrofitPlanRequired true true true = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市饮用水安全保护条例»


/- 《盐城市饮用水安全保护条例》
盐城市人民代表大会常务委员会 · 索引公布日 2020-12-10，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市饮用水安全保护条例».Extra22

/- 原文
第二十二条　新建、改造的饮用水设备、管网应当经清洗、消毒，由具备法定资质的水质检测机构检验合格后，方可投入使用。
-/

/- 全文。新建或改造后的饮用水设备和管网须完成清洗与消毒，经法定资质机构检验合格后才可使用。 -/
def meetsUsePrerequisites22
    (newOrAltered cleaned disinfected institutionQualified passedInspection : Bool) : Bool :=
  newOrAltered && cleaned && disinfected && institutionQualified && passedInspection
theorem qualifiedTestAllowsUse22 : meetsUsePrerequisites22 true true true true true = true := rfl
example : meetsUsePrerequisites22 true true true true true = true := rfl
example : meetsUsePrerequisites22 true true true false true = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市饮用水安全保护条例».Extra22
