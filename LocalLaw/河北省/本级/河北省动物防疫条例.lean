import Std

/- 《河北省动物防疫条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
-/

namespace LocalLaw.«河北省».«本级».«河北省动物防疫条例»

/- 原文
第四十三条　县级以上人民政府应当将动物疫病的监测、预防、控制、净化、消灭，动物、动物产品的检疫、病死动物的无害化处理，以及监督管理所需经费纳入本级预算；统筹现有资金为入冀动物指定通道管理提供支持保障。
-/

/- 经费纳入本级预算的规定。县级以上人民政府须将本条所列工作所需经费纳入本级预算 -/
inductive GovernmentBudgetLevel where
  | own
  | higher
  deriving DecidableEq

def requiredBudgetLevel (countyOrHigher listedExpense : Bool) : Option GovernmentBudgetLevel :=
  if countyOrHigher && listedExpense then some .own else none

theorem coveredExpenseBelongsInOwnBudget (countyOrHigher listedExpense : Bool)
    (governmentCovered : countyOrHigher = true) (expenseCovered : listedExpense = true) :
    requiredBudgetLevel countyOrHigher listedExpense = some .own := by
  simp [requiredBudgetLevel, governmentCovered, expenseCovered]

example : requiredBudgetLevel true true = some .own := by decide
example : requiredBudgetLevel true true ≠ some .higher := by decide
example : requiredBudgetLevel false true = none := by decide
example : requiredBudgetLevel true false = none := by decide

/- 原文
第四十八条　对从事动物疫病预防、检疫、监督检查、现场处理疫情以及在工作中接触动物疫病病原体的人员，有关单位应当按照国家规定采取有效的卫生防护、医疗保健措施，给予畜牧兽医医疗卫生津贴等相关待遇。
有关单位应当依法为动物防疫人员缴纳工伤保险费。对因参与动物防疫工作致病、致残、死亡的人员，按照国家有关规定给予补助或者抚恤。
-/

/- 第二款的工伤保险费与补助抚恤。有关单位依法为动物防疫人员缴纳工伤保险费，因参与工作致病、致残、死亡的人员按国家规定获补助或者抚恤 -/
def employmentProtections (coveredWorker workCausedIllness workCausedDisability
    workCausedDeath : Bool) : Bool × Bool :=
  (coveredWorker, workCausedIllness || workCausedDisability || workCausedDeath)

theorem insuranceContributionDoesNotDependOnHarm
    (workCausedIllness workCausedDisability workCausedDeath : Bool) :
    (employmentProtections true workCausedIllness workCausedDisability workCausedDeath).1 =
      true := by
  rfl

example : employmentProtections true false true false = (true, true) := by decide
example : employmentProtections true false false false = (true, false) := by decide
example : employmentProtections false false false false = (false, false) := by decide

end LocalLaw.«河北省».«本级».«河北省动物防疫条例»
