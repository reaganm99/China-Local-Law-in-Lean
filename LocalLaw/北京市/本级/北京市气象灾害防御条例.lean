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
