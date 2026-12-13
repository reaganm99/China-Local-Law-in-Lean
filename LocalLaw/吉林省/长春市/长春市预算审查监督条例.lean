import Std

/- 《长春市预算审查监督条例》
长春市人民代表大会常务委员会 · 索引公布日 2004-06-17
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
-/

namespace LocalLaw.«吉林省».«长春市».«长春市预算审查监督条例»

/- 原文
第二条　长春市人民代表大会常务委员会（以下简称市人大常委会）监督市级总预算的执行；审查和批准市本级预算调整方案；审查和批准市本级决算；撤销长春市人民政府（以下简称市人民政府）和下一级人民代表大会及其常务委员会关于预算、决算的不适当的决定、命令和决议。
长春市人民代表大会财政经济委员会（以下简称市人大财经委员会）负责对市本级预算初步方案、预算调整方案、决算草案进行初步审查；承担监督预算执行的具体工作；办理预算审查监督方面的有关事项。
-/

/- 各机构预算审查监督职责。区分市人大常委会的监督与决定权限及市人大财经委员会的初步审查与具体监督职责。 -/
inductive BudgetBody where
  | standingCommittee | financeCommittee

inductive BudgetTask where
  | superviseTotalBudget | approveAdjustment | approveFinalAccounts
  | revokeImproperBudgetDecision | preliminaryBudget | preliminaryAdjustment
  | preliminaryFinalAccounts | concreteSupervision | relatedMatters

def responsible : BudgetBody → BudgetTask → Bool
  | .standingCommittee, .superviseTotalBudget | .standingCommittee, .approveAdjustment
  | .standingCommittee, .approveFinalAccounts | .standingCommittee, .revokeImproperBudgetDecision => true
  | .financeCommittee, .preliminaryBudget | .financeCommittee, .preliminaryAdjustment
  | .financeCommittee, .preliminaryFinalAccounts | .financeCommittee, .concreteSupervision
  | .financeCommittee, .relatedMatters => true
  | _, _ => false

theorem finalAccountsReviewAllocation :
    responsible .standingCommittee .approveFinalAccounts = true ∧
    responsible .financeCommittee .preliminaryFinalAccounts = true := by decide

example : responsible .financeCommittee .concreteSupervision = true := by decide
example : responsible .financeCommittee .approveAdjustment = false := by decide

/- 原文
第五条　一切组织和个人，对违反预算法律、法规的行为有权向市人大常委会或者其他有关国家机关进行检举、揭发和控告，任何人不得压制和打击报复。
-/

/- 违法预算行为举报与保护。组织、个人可向市人大常委会或其他有关国家机关举报违法预算行为，禁止压制或报复。 -/
inductive Reporter where
  | organization | individual

inductive Recipient where
  | standingCommittee | otherRelevantStateAgency | unrelated

def mayReport (_ : Reporter) (recipient : Recipient) (budgetViolation : Bool) : Bool :=
  match recipient with
  | .standingCommittee | .otherRelevantStateAgency => budgetViolation
  | .unrelated => false

def prohibitedResponse (suppression retaliation : Bool) : Bool :=
  suppression || retaliation

theorem bothReporterTypesMayReport (reporter : Reporter) :
    mayReport reporter .standingCommittee true = true := by cases reporter <;> decide

example : mayReport .organization .otherRelevantStateAgency true = true := by decide
example : mayReport .individual .unrelated true = false := by decide
example : prohibitedResponse false true = true := by decide
example : prohibitedResponse false false = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市预算审查监督条例»
