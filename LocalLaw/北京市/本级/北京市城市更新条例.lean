import Std

/-
《北京市城市更新条例》 · 2022年11月25日通过，2023年3月1日起施行
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
-/

namespace LocalLaw.«北京市».«城市更新»

/- 原文
第十七条　城市更新项目应当依据控制性详细规划和项目更新需要，编制实施方案。符合本市简易低风险工程建设项目要求的，可以直接编制项目设计方案用于更新实施。
-/

-- 限于城市更新项目。选择直接编制项目设计方案时，由调用方核实其是否符合本市简易低风险工程建设项目要求。
inductive DocumentPath where
  | implementationPlan
  | directDesign

@[reducible]
def satisfiesDocumentationRule (path : DocumentPath)
    (basedOnDetailedPlan basedOnUpdateNeeds qualifiesAsSimpleLowRisk : Bool) : Prop :=
  match path with
  | .implementationPlan => basedOnDetailedPlan = true ∧ basedOnUpdateNeeds = true
  | .directDesign => qualifiesAsSimpleLowRisk = true

theorem directDesignRequiresQualification (detailedPlan updateNeeds qualifies : Bool) :
    satisfiesDocumentationRule .directDesign detailedPlan updateNeeds qualifies ↔ qualifies = true := by
  rfl

example : satisfiesDocumentationRule .implementationPlan true true false := by decide
example : ¬ satisfiesDocumentationRule .implementationPlan true false true := by decide
example : satisfiesDocumentationRule .directDesign false false true := by decide
example : ¬ satisfiesDocumentationRule .directDesign true true false := by decide

end LocalLaw.«北京市».«城市更新»
