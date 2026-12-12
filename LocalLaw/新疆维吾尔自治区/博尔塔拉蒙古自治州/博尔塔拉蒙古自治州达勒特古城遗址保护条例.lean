import Std

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州达勒特古城遗址保护条例»

/- 原文
第四条　自治州人民政府应当加强对古城遗址保护工作的统筹规划，协调解决古城遗址保护、管理、文化传承和利用工作中的重大事项、重大问题。
博乐市人民政府应当将古城遗址保护事业纳入国民经济和社会发展规划，将古城遗址保护所需经费列入本级财政预算，完善古城遗址保护机制，协调解决与古城遗址保护有关的问题。
达勒特镇人民政府按照职责做好古城遗址保护相关工作。古城遗址所在地村民委员会协助做好古城遗址保护工作。
-/

/- 博乐市人民政府的规划和预算义务。博乐市人民政府应将保护事业纳入国民经济和社会发展规划，并将保护所需经费纳入本级财政预算。 -/
def followsPlanningAndBudgetRule (inDevelopmentPlan inCityBudget : Bool) : Bool :=
  inDevelopmentPlan && inCityBudget

theorem planningAndBudgetAreBothRequired (inDevelopmentPlan inCityBudget : Bool) :
    followsPlanningAndBudgetRule inDevelopmentPlan inCityBudget = true ↔
      inDevelopmentPlan = true ∧ inCityBudget = true := by
  cases inDevelopmentPlan <;> cases inCityBudget <;> decide

example : followsPlanningAndBudgetRule true true = true := by decide
example : followsPlanningAndBudgetRule true false = false := by decide

/- 原文
第十九条　博乐市人民政府应当统筹协调古城遗址保护与群众生产生活需要，建设完善基础设施和公共服务设施。因古城遗址保护需要，实施土地征收、征用的，应当依照土地管理法律、法规规定的权限和程序办理。
博乐市人民政府应当建立古城遗址保护补偿机制，因古城遗址保护对单位和个人合法权益造成损失的，依法给予补偿。
-/

/- 古城遗址保护造成合法权益损失的补偿。因古城遗址保护造成单位或个人合法权益损失的，依法给予补偿。 -/
inductive Claimant where
  | organization
  | individual
  | other

def compensationTriggered (claimant : Claimant) (lossOfLawfulInterest causedByProtection : Bool) : Bool :=
  match claimant with
  | .organization | .individual => lossOfLawfulInterest && causedByProtection
  | .other => false

theorem protectionLossTriggersCompensation (claimant : Claimant)
    (eligible : claimant = .organization ∨ claimant = .individual) :
    compensationTriggered claimant true true = true := by
  rcases eligible with h | h <;> rw [h] <;> rfl

example : compensationTriggered .organization true true = true := by decide
example : compensationTriggered .individual true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州达勒特古城遗址保护条例»
