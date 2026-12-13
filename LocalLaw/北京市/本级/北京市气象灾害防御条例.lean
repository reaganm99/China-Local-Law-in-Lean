import Std

/-
《北京市气象灾害防御条例》 · 2018年11月23日通过，2019年1月1日起施行
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
-/

namespace LocalLaw.«北京市».«气象灾害防御»

/- 原文
第四条　市和区人民政府应当加强对气象灾害防御工作的组织、领导和协调，健全管理体制和工作机制，将气象灾害防御工作纳入本级国民经济和社会发展规划，所需经费列入本级政府预算。

市和区气象主管机构及政府有关部门应当按照职责分工，共同做好本行政区域的气象灾害防御工作。
-/

-- 限于市、区人民政府的本级发展规划与政府预算义务。
@[reducible]
def planningAndBudgetMet (includedInOwnPlan includedInOwnBudget : Bool) : Prop :=
  includedInOwnPlan = true ∧ includedInOwnBudget = true

theorem planningAndBudgetAreBothRequired {inPlan inBudget : Bool}
    (h : planningAndBudgetMet inPlan inBudget) : inPlan = true ∧ inBudget = true := h

example : planningAndBudgetMet true true := by decide
example : ¬ planningAndBudgetMet true false := by decide
example : ¬ planningAndBudgetMet false true := by decide

/- 原文
第十四条　市人民政府应当每五年组织气象主管机构及政府有关部门对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展普查，进行风险评估。根据气象灾害风险评估结果划定气象灾害风险区域，并向社会公布。
-/

-- 以市政府依法组织一个五年周期内的工作为范围。
@[reducible]
def riskDesignationProcedureMet
    (surveyInCycle assessmentInCycle assessmentBasedDesignation publicNotice : Bool) : Prop :=
  surveyInCycle = true ∧ assessmentInCycle = true ∧ assessmentBasedDesignation = true ∧
    publicNotice = true

theorem publicNoticeRequiresAssessmentBasedDesignation {survey assessed designated : Bool}
    (h : riskDesignationProcedureMet survey assessed designated true) : designated = true :=
  h.2.2.1

example : riskDesignationProcedureMet true true true true := by decide
example : ¬ riskDesignationProcedureMet true true false true := by decide
example : ¬ riskDesignationProcedureMet true true true false := by decide
example : ¬ riskDesignationProcedureMet false true true true := by decide

end LocalLaw.«北京市».«气象灾害防御»


/- 《北京市气象灾害防御条例》
北京市人民代表大会常务委员会 · 索引公布日 2018-11-23，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
-/

namespace LocalLaw.«北京市».«本级».«北京市气象灾害防御条例».Extra3

/- 原文
第三条　气象灾害防御工作坚持以人为本、顺应自然的理念，实行政府主导、部门联动、社会参与的原则，构建预防科学、预报准确、预警及时、应对快速、治理有效的气象防灾减灾体系。
-/

/- 气象灾害防御的组织原则。政府主导、部门联动、社会参与并重视科学预防、及时预警及快速应对 -/
def weatherDisasterPreventionGovernance (governmentLed agencyCoordination socialParticipation timelyWarning rapidResponse : Bool) : Bool :=
  governmentLed && agencyCoordination && socialParticipation && timelyWarning && rapidResponse

theorem weatherDisasterPreventionGovernanceBoundary :
    weatherDisasterPreventionGovernance true true true true true = true ∧ weatherDisasterPreventionGovernance true true true true false = false := by decide

example : weatherDisasterPreventionGovernance true true true true true = true := by decide
example : weatherDisasterPreventionGovernance true true true true false = false := by decide

/- 原文
第三十二条　本市建立健全与国家有关部门，驻京中国人民解放军、中国人民武装警察部队，周边省、自治区、直辖市的气象灾害应急联动机制，加强统一指挥，统筹应急资源，保障气象灾害应急信息沟通和资源共享。
-/

/- 跨机关跨地区应急联动。本市与列明机关及周边省区市建立气象应急联动、统一指挥并共享信息与资源 -/
def weatherEmergencyCoordination (coveredPartner coordinationMechanism unifiedCommand sharedInformationAndResources : Bool) : Bool :=
  coveredPartner && coordinationMechanism && unifiedCommand && sharedInformationAndResources

theorem weatherEmergencyCoordinationBoundary :
    weatherEmergencyCoordination true true true true = true ∧ weatherEmergencyCoordination true true true false = false := by decide

example : weatherEmergencyCoordination true true true true = true := by decide
example : weatherEmergencyCoordination true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市气象灾害防御条例».Extra3
