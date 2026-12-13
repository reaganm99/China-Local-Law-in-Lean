import Std

/- 《重庆市突发事件应对条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
-/

namespace LocalLaw.«重庆市».«本级».«重庆市突发事件应对条例»

/- 原文
第九条　市、区县（自治县）人民政府建立健全与驻渝中国人民解放军、中国人民武装警察部队联合应对突发事件的机制，加强共训共练、联勤联演、灾区情况勘测、应急资源投送、现场救援协同等方面的联动。
-/

/- 应急联动行政机制。市区县人民政府与驻渝人民解放军及武警建立应急联动机制，按条文推进训练、勘测、资源和救援协同。 -/
def emergencyJointResponseGovernance (cityAndCountyGovernments coordinationWithStationedLiberationArmy coordinationWithStationedArmedPolice jointTrainingAndExercises disasterAssessmentCoordination resourceCoordination onsiteRescueCoordination : Bool) : Bool :=
  cityAndCountyGovernments && coordinationWithStationedLiberationArmy && coordinationWithStationedArmedPolice && jointTrainingAndExercises && disasterAssessmentCoordination && resourceCoordination && onsiteRescueCoordination

theorem emergencyJointResponseGovernanceIff (cityAndCountyGovernments coordinationWithStationedLiberationArmy coordinationWithStationedArmedPolice jointTrainingAndExercises disasterAssessmentCoordination resourceCoordination onsiteRescueCoordination : Bool) :
    emergencyJointResponseGovernance cityAndCountyGovernments coordinationWithStationedLiberationArmy coordinationWithStationedArmedPolice jointTrainingAndExercises disasterAssessmentCoordination resourceCoordination onsiteRescueCoordination = true ↔ cityAndCountyGovernments = true ∧ coordinationWithStationedLiberationArmy = true ∧ coordinationWithStationedArmedPolice = true ∧ jointTrainingAndExercises = true ∧ disasterAssessmentCoordination = true ∧ resourceCoordination = true ∧ onsiteRescueCoordination = true := by
  simp [emergencyJointResponseGovernance, Bool.and_eq_true, and_assoc]

example : emergencyJointResponseGovernance true true true true true true true = true := by decide
example : emergencyJointResponseGovernance false true true true true true true = false := by decide
example : emergencyJointResponseGovernance true false true true true true true = false := by decide
example : emergencyJointResponseGovernance true true false true true true true = false := by decide
example : emergencyJointResponseGovernance true true true false true true true = false := by decide
example : emergencyJointResponseGovernance true true true true false true true = false := by decide
example : emergencyJointResponseGovernance true true true true true false true = false := by decide
example : emergencyJointResponseGovernance true true true true true true false = false := by decide

/- 原文
第三十六条　本市加强区域应急救援中心和区县（自治县）综合应急救援基地建设，提升救援中心和救援基地应急指挥、综合救援、培训演练、物资储运等功能，推动跨区域技术交流、队伍融合与战法协同。
-/

/- 应急救援中心建设。推进区域中心和区县基地建设，提高指挥、救援、培训、储运能力并推动跨区域合作。 -/
def emergencyHubDevelopment (regionalHubs countyComprehensiveBases responseCommand integratedRescue trainingAndExercises storageAndDelivery interregionalExchangeAndCoordination : Bool) : Bool :=
  regionalHubs && countyComprehensiveBases && responseCommand && integratedRescue && trainingAndExercises && storageAndDelivery && interregionalExchangeAndCoordination

theorem emergencyHubDevelopmentIff (regionalHubs countyComprehensiveBases responseCommand integratedRescue trainingAndExercises storageAndDelivery interregionalExchangeAndCoordination : Bool) :
    emergencyHubDevelopment regionalHubs countyComprehensiveBases responseCommand integratedRescue trainingAndExercises storageAndDelivery interregionalExchangeAndCoordination = true ↔ regionalHubs = true ∧ countyComprehensiveBases = true ∧ responseCommand = true ∧ integratedRescue = true ∧ trainingAndExercises = true ∧ storageAndDelivery = true ∧ interregionalExchangeAndCoordination = true := by
  simp [emergencyHubDevelopment, Bool.and_eq_true, and_assoc]

example : emergencyHubDevelopment true true true true true true true = true := by decide
example : emergencyHubDevelopment false true true true true true true = false := by decide
example : emergencyHubDevelopment true false true true true true true = false := by decide
example : emergencyHubDevelopment true true false true true true true = false := by decide
example : emergencyHubDevelopment true true true false true true true = false := by decide
example : emergencyHubDevelopment true true true true false true true = false := by decide
example : emergencyHubDevelopment true true true true true false true = false := by decide
example : emergencyHubDevelopment true true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市突发事件应对条例»
