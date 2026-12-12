import Std

/- 《苏州市精神卫生条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-01-19，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市精神卫生条例»

/- 原文
第十三条　市、县级市（区）人民政府应当根据精神卫生服务资源、人口数量等因素，设置公立精神卫生专科医疗机构。
-/

/- 公立精神卫生专科医疗机构的设置依据。市、县级市（区）人民政府设置公立精神卫生专科医疗机构时应考虑精神卫生服务资源、人口数量等因素。 -/
def considersStatedPlanningFactors (considersResources considersPopulation : Bool) : Bool :=
  considersResources && considersPopulation

theorem planningRequiresBothStatedFactors (resources population : Bool) :
    considersStatedPlanningFactors resources population = true →
      resources = true ∧ population = true := by
  cases resources <;> cases population <;> decide

example : considersStatedPlanningFactors true true = true := by decide
example : considersStatedPlanningFactors false true = false := by decide

/- 原文
第二十四条　镇人民政府、街道办事处和有条件的村民委员会、居民委员会应当提供符合心理健康服务要求的场所，配备心理辅导人员或者社会工作者，协调组织志愿者，为有需求的居民提供心理健康宣传教育、心理咨询等服务。
-/

/- 基层向有需求居民提供心理健康公共服务。镇政府、街道办事处及有条件的村民委员会、居民委员会负责提供场所、配备心理辅导人员或者社会工作者、协调志愿者并提供相关服务。 -/
def providesResidentServices (hasSuitableVenue hasCounselor hasSocialWorker
    coordinatesVolunteers servesResidentsInNeed : Bool) : Bool :=
  hasSuitableVenue && (hasCounselor || hasSocialWorker) &&
    coordinatesVolunteers && servesResidentsInNeed

theorem staffAlternativesForResidentServices (counselor socialWorker : Bool) :
    providesResidentServices true counselor socialWorker true true = true ↔
      counselor = true ∨ socialWorker = true := by
  cases counselor <;> cases socialWorker <;> decide

example : providesResidentServices true false true true true = true := by decide
example : providesResidentServices true false false true true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市精神卫生条例»
