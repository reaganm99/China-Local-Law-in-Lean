import Std

/- 《烟台葡萄酒产区保护条例》
烟台市人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
-/

namespace LocalLaw.«山东省».«烟台市».«烟台葡萄酒产区保护条例»

/- 原文
第十条　市、区（市）人民政府及其有关部门应当加强气象灾害和病虫害监测工作，依法及时发布预报、预警。
鼓励和支持产区内酿酒葡萄种植者建设气象观测等设施，完善酿酒葡萄种植基地信息化系统，做好极端天气应对、病虫害监测预警等工作。
-/

/- 市、区（市）政府及有关部门的气象灾害职责。政府及有关部门应加强气象灾害监测并依法及时发布预报和预警。 -/
def weatherDutyComplete (monitoringStrengthened lawfulTimelyForecast lawfulTimelyWarning : Bool) : Bool :=
  monitoringStrengthened && lawfulTimelyForecast && lawfulTimelyWarning

theorem weatherDutyRequiresLawfulTimelyWarning (monitoringStrengthened lawfulTimelyForecast lawfulTimelyWarning : Bool)
    (h : weatherDutyComplete monitoringStrengthened lawfulTimelyForecast lawfulTimelyWarning = true) : lawfulTimelyWarning = true := by
  cases lawfulTimelyWarning <;> simp [weatherDutyComplete] at *

example : weatherDutyComplete true true true = true := by decide
example : weatherDutyComplete true true false = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台葡萄酒产区保护条例»
