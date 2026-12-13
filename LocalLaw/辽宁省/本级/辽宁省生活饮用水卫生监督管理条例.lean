import Std

/- 《辽宁省生活饮用水卫生监督管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2017-11-30，施行日 2018-02-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省生活饮用水卫生监督管理条例»

/- 原文
第十九条　 **生活饮用水相关设施的建设、施工单位和为公众提供生活饮用水的机场、车站、医院、学校、宾馆、餐饮娱乐场所等公共场所以及居民小区，不得采购、使用无卫生许可和不符合国家卫生标准的涉水产品。
-/

/- 条文明确覆盖的情形。列明的单位或场所不得采购、使用同时无卫生许可且不符合国家卫生标准的涉水产品。 -/
inductive ProductAct where
  | purchase | use | other

def productActProhibitedForDualDefects
    (listedEntity noPermit belowStandards : Bool) (act : ProductAct) : Bool :=
  match act with
  | .purchase | .use => listedEntity && noPermit && belowStandards
  | .other => false

theorem bothActsCoveredForDualDefects (noPermit belowStandards : Bool) :
    (productActProhibitedForDualDefects true noPermit belowStandards .purchase = true ∧
      productActProhibitedForDualDefects true noPermit belowStandards .use = true) ↔
      noPermit = true ∧ belowStandards = true := by
  simp [productActProhibitedForDualDefects]

example : productActProhibitedForDualDefects true true true .purchase = true := rfl
example : productActProhibitedForDualDefects true true true .use = true := rfl
example : productActProhibitedForDualDefects false true true .use = false := rfl

/- 原文
第二十六条　 **县卫生计生行政主管部门应当建立卫生监督协管员的定期培训和考核制度，在社区和乡村聘任卫生监督协管员，协助做好生活饮用水卫生巡查和检测等工作。
-/

/- 县级主管部门的制度与聘任职责。县卫生计生行政主管部门应建立协管员定期培训和考核制度，在社区和乡村聘任协管员。 -/
def inspectorProgramRequirements
    (periodicTraining assessment communityAppointments villageAppointments : Bool) : Bool :=
  periodicTraining && assessment && communityAppointments && villageAppointments

theorem appointmentsCoverBothAreas (communityAppointments villageAppointments : Bool) :
    inspectorProgramRequirements true true communityAppointments villageAppointments =
      true ↔ communityAppointments = true ∧ villageAppointments = true := by
  simp [inspectorProgramRequirements]

example : inspectorProgramRequirements true true true true = true := rfl
example : inspectorProgramRequirements true true true false = false := rfl
example : inspectorProgramRequirements true false true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省生活饮用水卫生监督管理条例»
