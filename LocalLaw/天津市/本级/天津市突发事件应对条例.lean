import Std

/- 《天津市突发事件应对条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
-/

namespace LocalLaw.«天津市».«天津市突发事件应对条例»

/- 原文
第六十二条　市和区人民政府及其有关部门为应对突发事件的紧急需要，可以依法征用单位或者个人的房屋、设备、设施、场地、交通工具和其他财产。
被征用的财产在使用完毕或者突发事件应急处置工作结束后，应当及时返还。财产被征用或者征用后毁损、灭失的，应当按照有关规定给予公平、合理的补偿。
-/

/- 被征用财产的返还和补偿。财产一经征用即产生补偿要求，使用完毕或应急处置结束时还应及时返还。 -/
def requisitionObligations
    (requisitioned useEnded responseEnded : Bool) : Bool × Bool :=
  (requisitioned && (useEnded || responseEnded), requisitioned)

theorem responseEndRequiresReturnAndCompensation (useEnded : Bool) :
    requisitionObligations true useEnded true = (true, true) := by
  simp [requisitionObligations]

example : requisitionObligations true true false = (true, true) := by decide
example : requisitionObligations true false false = (false, true) := by decide
example : requisitionObligations false false true = (false, false) := by decide

end LocalLaw.«天津市».«天津市突发事件应对条例»


/- 《天津市突发事件应对条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
-/

namespace LocalLaw.«天津市».«本级».«天津市突发事件应对条例».Extra7

/- 原文
第七条　本市加强与北京市、河北省突发事件应对区域合作与交流，强化信息互通、资源共享和重大突发事件联防联控，在应急预案联编联演、应急指挥会商研判、应急处置和应急救援机制建设等方面加强协同联动，提升区域突发事件协同应对能力。
-/

/- 京津冀突发事件协作职责。天津同北京河北共享信息资源、开展联防联控及预案协调 -/
def regionalEmergencyCoordination (beijingOrHebeiPartner sharedInformationAndResources jointPreparedness : Bool) : Bool :=
  beijingOrHebeiPartner && sharedInformationAndResources && jointPreparedness

theorem regionalEmergencyCoordinationBoundary :
    regionalEmergencyCoordination true true true = true ∧ regionalEmergencyCoordination true true false = false := by decide

example : regionalEmergencyCoordination true true true = true := by decide
example : regionalEmergencyCoordination true true false = false := by decide

/- 原文
第六十四条　突发事件的威胁和危害得到控制或者消除的，履行统一领导职责或者组织处置突发事件的人民政府应当宣布解除应急响应，停止执行应急处置措施，有序撤离现场应急救援人员，同时视情况采取或者继续实施疫病防治、疫情或者灾害监控、污染治理、宣传疏导以及心理援助等必要措施，防止发生自然灾害、事故灾难、公共卫生事件的次生衍生事件或者重新引发社会安全事件，组织受影响地区尽快恢复社会秩序。
-/

/- 法定政府解除应急的条件。突发事件威胁危害得到控制或消除时由统一领导或处置政府宣布解除响应 -/
def emergencyResponseTerminationRequired (threatControlled threatEliminated unifiedLeadingGovernment governmentOrganizingResponse : Bool) : Bool :=
  (threatControlled || threatEliminated) && (unifiedLeadingGovernment || governmentOrganizingResponse)

theorem emergencyResponseTerminationRequiredBoundary :
    emergencyResponseTerminationRequired true true true true = true ∧ emergencyResponseTerminationRequired true true false false = false := by decide

example : emergencyResponseTerminationRequired true true true true = true := by decide
example : emergencyResponseTerminationRequired true true false false = false := by decide

end LocalLaw.«天津市».«本级».«天津市突发事件应对条例».Extra7
