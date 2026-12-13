import Std

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
韶关市人民代表大会常务委员会 · 索引公布日 2019-04-12，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市皇岗山芙蓉山莲花山保护条例»

/- 原文
第二条　本条例适用于本市城区内皇岗山（含鸡公山）、芙蓉山、莲花山（含稔菇山）以及田心工区（以下简称"三山"）的保护、规划、利用和管理，以及在"三山"游览、休闲、科学考察和进行文化教育等活动。
"三山"具体范围由市人民政府批准的"三山"保护规划确定。
"三山"的四至边界线应当设置界标或者其他边界标识。
-/

/- 保护规划和边界标识。由市政府批准的规划确定范围，并在四至边界线上设置界标或其他边界标识。 -/
def art2Complies (planApprovedByCity hasBoundaryMarkers : Bool) : Bool :=
  planApprovedByCity && hasBoundaryMarkers

theorem mountainBoundariesRequireApprovedPlan (planApprovedByCity hasBoundaryMarkers : Bool)
    (h : art2Complies planApprovedByCity hasBoundaryMarkers = true) : planApprovedByCity = true := by
  simp only [art2Complies, Bool.and_eq_true] at h
  exact h.1

example : art2Complies true true = true := by decide
example : art2Complies false true = false := by decide

/- 原文
第三条　"三山"的保护和利用应当遵循保护优先、科学规划、合理利用、统一管理、持续发展的原则。
-/

/- 保护和利用的五项原则。以是否符合保护优先、科学规划、合理利用、统一管理、持续发展为分项输入。 -/
def art3Complies (protectionPriority scientificPlanning reasonableUse unifiedManagement sustainability : Bool) : Bool :=
  protectionPriority && scientificPlanning && reasonableUse && unifiedManagement && sustainability

theorem mountainUseRequiresProtectionPriority (protectionPriority scientificPlanning reasonableUse unifiedManagement sustainability : Bool)
    (h : art3Complies protectionPriority scientificPlanning reasonableUse unifiedManagement sustainability = true) : protectionPriority = true := by
  simp only [art3Complies, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : art3Complies true true true true true = true := by decide
example : art3Complies false true true true true = false := by decide

/- 原文
第四条　市人民政府应当秉持"林在城中、城在林中、融城于山、融[山于]{.mark}城、山城相融、山水相融"的建设理念，利用"三山"自然风景资源，建设可供公众游览、休闲、科学考察和进行文化教育等活动的城市森林公园。
-/

/- 市政府设置城市森林公园。以利用三山自然风景资源建园和向公众开放相关活动的情况为输入。 -/
def art4Complies (usesMountainScenery isUrbanForestPark supportsPublicVisits supportsLeisure supportsScientificVisits supportsCulturalEducation : Bool) : Bool :=
  usesMountainScenery && isUrbanForestPark && supportsPublicVisits && supportsLeisure && supportsScientificVisits && supportsCulturalEducation

theorem forestParkUsesMountainScenery (usesMountainScenery isUrbanForestPark supportsPublicVisits supportsLeisure supportsScientificVisits supportsCulturalEducation : Bool)
    (h : art4Complies usesMountainScenery isUrbanForestPark supportsPublicVisits supportsLeisure supportsScientificVisits supportsCulturalEducation = true) : usesMountainScenery = true := by
  simp only [art4Complies, Bool.and_eq_true] at h
  exact h.1.1.1.1.1

example : art4Complies true true true true true true = true := by decide
example : art4Complies false true true true true true = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市皇岗山芙蓉山莲花山保护条例»
