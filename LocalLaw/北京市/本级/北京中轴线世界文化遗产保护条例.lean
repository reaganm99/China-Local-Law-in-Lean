import Std

/-
《北京中轴线世界文化遗产保护条例》 · 2025年5月30日通过、公布并施行
国家法律法规数据库 ID：ff808181971b83ab01977ccc43836f4b
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
-/

namespace LocalLaw.«北京市».«北京中轴线世界文化遗产保护条例»

/- 原文 · 第五条
第五条　市人民政府和保护对象所在地的区人民政府应当加强组织领导，完善体制机制和政策保障，将保护工作纳入本级国民经济和社会发展规划，将保护经费列入本级预算，促进遗产内涵挖掘、价值传播和保护利用。
-/

/- 节选建模：规划与预算两项义务。区人民政府是否位于保护对象所在地由输入提供。 -/
inductive PlanningGovernment where
  | municipal
  | district (containsProtectedObject : Bool)

def meetsPlanningAndBudgetDuties
    (government : PlanningGovernment) (inOwnDevelopmentPlan inOwnBudget : Bool) : Bool :=
  match government with
  | .municipal | .district true => inOwnDevelopmentPlan && inOwnBudget
  | .district false => true

theorem requiredPlanningAndBudget (government : PlanningGovernment)
    (inOwnDevelopmentPlan inOwnBudget : Bool)
    (covered : government = .municipal ∨ government = .district true) :
    meetsPlanningAndBudgetDuties government inOwnDevelopmentPlan inOwnBudget = true ↔
      inOwnDevelopmentPlan = true ∧ inOwnBudget = true := by
  rcases covered with rfl | rfl <;> simp [meetsPlanningAndBudgetDuties]

example : meetsPlanningAndBudgetDuties .municipal true false = false := by decide
example : meetsPlanningAndBudgetDuties (.district true) false true = false := by decide
example : meetsPlanningAndBudgetDuties (.district true) true true = true := by decide
example : meetsPlanningAndBudgetDuties (.district false) false false = true := by decide

/- 原文 · 第八条
第八条　本市建立北京中轴线保护专家咨询制度。遴选文物保护、规划、建筑、历史、考古、法律等相关领域专家学者组成北京中轴线保护专家库；市、区人民政府及其有关部门作出涉及北京中轴线保护等方面决策时，应当征求专家意见。
-/

/- 节选建模：作出相关决策时征求专家意见。部门是否属于有关部门、决策是否涉及
   北京中轴线保护等方面均由输入提供。 -/
inductive DecisionMaker where
  | municipalGovernment
  | districtGovernment
  | department (isRelevant : Bool)
  | other

def requiresExpertOpinion (decisionMaker : DecisionMaker) (relevantDecision : Bool) : Bool :=
  match decisionMaker with
  | .municipalGovernment | .districtGovernment | .department true => relevantDecision
  | .department false | .other => false

theorem expertOpinionForCoveredDecision (decisionMaker : DecisionMaker)
    (relevantDecision : Bool)
    (covered : decisionMaker = .municipalGovernment ∨ decisionMaker = .districtGovernment ∨
      decisionMaker = .department true) :
    requiresExpertOpinion decisionMaker relevantDecision = true ↔ relevantDecision = true := by
  rcases covered with rfl | rfl | rfl <;> rfl

example : requiresExpertOpinion .districtGovernment true = true := by decide
example : requiresExpertOpinion (.department true) false = false := by decide
example : requiresExpertOpinion (.department false) true = false := by decide
example : requiresExpertOpinion .other true = false := by decide

end LocalLaw.«北京市».«北京中轴线世界文化遗产保护条例»
