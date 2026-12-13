import Std

/- 《包头市气象灾害防御条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-09-20，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市气象灾害防御条例»

/- 原文
第九条　全市各机关、企业事业单位、基层组织和个人应当对根据气象灾害防御规划在其用地范围内建设气象灾害防御设施给予配合；发现气象灾害防御设施受到损坏的，及时通报当地气象主管机构。
-/

/- 防御设施配合与通报。按防御规划在用地范围内建设要求配合；发现设施损坏则单独触发及时通报当地气象主管机构的义务。 -/
def facilityDuties (planned withinLand discoveredDamage : Bool) : Bool × Bool :=
  (planned && withinLand, discoveredDamage)

theorem damageReportIndependent (planned withinLand : Bool) :
    (facilityDuties planned withinLand true).2 = true := by
  rfl

example : facilityDuties true true false = (true, false) := by decide
example : facilityDuties true false true = (false, true) := by decide

/- 原文
第二十五条　大型群众性活动的主办者或者承办者应当将气象安全影响因素纳入应急救援预案，并根据天气变化情况调整活动时间、活动方案等或者采取相应的应急处置措施，确保活动安全。
-/

/- 大型群众性活动预案及应急响应。主办者或承办者应将气象安全因素纳入预案；天气变化时，调整活动时间、调整活动方案或采取相应应急处置措施。 -/
def eventWeatherCompliance (planIncludesWeather weatherChanged adjustedTime
    adjustedPlan emergencyMeasures : Bool) : Bool :=
  planIncludesWeather &&
    (!weatherChanged || adjustedTime || adjustedPlan || emergencyMeasures)

theorem weatherChangeRequiresResponse (planIncludesWeather : Bool) :
    eventWeatherCompliance planIncludesWeather true false false false = false := by
  cases planIncludesWeather <;> decide

example : eventWeatherCompliance true true false true false = true := by decide
example : eventWeatherCompliance true true false false false = false := by decide
example : eventWeatherCompliance true false false false false = true := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市气象灾害防御条例»
