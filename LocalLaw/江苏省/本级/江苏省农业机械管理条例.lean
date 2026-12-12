import Std

/- 《江苏省农业机械管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农业机械管理条例»

/- 原文
第十一条　农业机械科研、推广、培训和安全监理所需事业经费，列入地方各级人民政府财政预算。
农业机械科研、推广、培训和安全生产设施基本建设项目列入地方各级人民政府的基本建设计划。
-/

/- 地方财政预算与基本建设计划。分别建模科研、推广和培训的事业经费与基本建设项目 -/
inductive CivilProgram where
  | research | extension | training

inductive ProgramItem where
  | operatingExpense | capitalProject

inductive LocalPlan where
  | fiscalBudget | capitalPlan
  deriving DecidableEq

def allocation (_program : CivilProgram) : ProgramItem → LocalPlan
  | .operatingExpense => .fiscalBudget
  | .capitalProject => .capitalPlan

theorem research_and_training_allocation :
    allocation .research .operatingExpense = .fiscalBudget ∧
    allocation .training .capitalProject = .capitalPlan := by decide

example : allocation .extension .capitalProject = .capitalPlan := by decide
example : allocation .extension .capitalProject ≠ .fiscalBudget := by decide

/- 原文
第四十条　违反本条例第七条规定推广农业机械产品，造成农业生产损失或者其他损失的，应当依法赔偿损失。
-/

/- 推广违规导致损失的赔偿。采用第七条违规为外部事实，并区分农业生产损失及其他损失 -/
def compensationDue (violatesArticle7 agriculturalLoss otherLoss : Bool) : Bool :=
  violatesArticle7 && (agriculturalLoss || otherLoss)

theorem compensation_for_either_loss (other : Bool) :
    compensationDue true true other = true ∧ compensationDue true other true = true := by
  cases other <;> decide

example : compensationDue true false true = true := by decide
example : compensationDue false true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省农业机械管理条例»
