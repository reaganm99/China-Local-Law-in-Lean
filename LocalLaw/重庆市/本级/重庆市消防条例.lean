import Std

/- 《重庆市消防条例》
重庆市人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
-/

namespace LocalLaw.«重庆市».«本级».«重庆市消防条例»

/- 原文
第七条　本市加强与其他省、自治区、直辖市的消防工作协作，建立健全消防规划、监测预警、应急处置、物资调配、人才培养、科研攻关等方面的合作机制，实现信息互通、资源共享、联勤联动，服务国家重大发展战略，推动区域高质量发展。
-/

/- 省际消防合作。建立联省消防计划、监测预警、处置物资、人才科研合作，实现信息资源及联动共享且服务战略。 -/
def interregionalFireServicesCooperation (cooperatesAcrossProvincialRegions jointPlanning monitoringAndWarning responseCoordination resourceAllocation training research sharesInformationAndResources jointOperations supportsDevelopmentStrategy : Bool) : Bool :=
  cooperatesAcrossProvincialRegions && jointPlanning && monitoringAndWarning && responseCoordination && resourceAllocation && training && research && sharesInformationAndResources && jointOperations && supportsDevelopmentStrategy

theorem interregionalFireServicesCooperationIff (cooperatesAcrossProvincialRegions jointPlanning monitoringAndWarning responseCoordination resourceAllocation training research sharesInformationAndResources jointOperations supportsDevelopmentStrategy : Bool) :
    interregionalFireServicesCooperation cooperatesAcrossProvincialRegions jointPlanning monitoringAndWarning responseCoordination resourceAllocation training research sharesInformationAndResources jointOperations supportsDevelopmentStrategy = true ↔ cooperatesAcrossProvincialRegions = true ∧ jointPlanning = true ∧ monitoringAndWarning = true ∧ responseCoordination = true ∧ resourceAllocation = true ∧ training = true ∧ research = true ∧ sharesInformationAndResources = true ∧ jointOperations = true ∧ supportsDevelopmentStrategy = true := by
  simp [interregionalFireServicesCooperation, Bool.and_eq_true, and_assoc]

example : interregionalFireServicesCooperation true true true true true true true true true true = true := by decide
example : interregionalFireServicesCooperation false true true true true true true true true true = false := by decide
example : interregionalFireServicesCooperation true false true true true true true true true true = false := by decide
example : interregionalFireServicesCooperation true true false true true true true true true true = false := by decide
example : interregionalFireServicesCooperation true true true false true true true true true true = false := by decide
example : interregionalFireServicesCooperation true true true true false true true true true true = false := by decide
example : interregionalFireServicesCooperation true true true true true false true true true true = false := by decide
example : interregionalFireServicesCooperation true true true true true true false true true true = false := by decide
example : interregionalFireServicesCooperation true true true true true true true false true true = false := by decide
example : interregionalFireServicesCooperation true true true true true true true true false true = false := by decide
example : interregionalFireServicesCooperation true true true true true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市消防条例»
