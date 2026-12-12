import Std

/- 《江西省渡口管理条例》
江西省人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-07-27
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
-/

namespace LocalLaw.«江西省».«本级».«江西省渡口管理条例»

/- 原文
第八条　凡修建渡口码头，建设单位必须按照河道管理权限，将工程建设方案报送河道主管机关审查同意后，方可按其基本建设程序履行审批手续。建设项目批准后，建设单位应将施工安排告知河道主管机关。
城市区划内渡口的选址，还应征得城市规划部门的同意。
-/

/- 渡口码头工程与城市区划内选址。河道主管机关同意后方可履行基本建设审批手续；城市区划内选址还需规划部门同意。项目已批准时，施工安排须告知河道主管机关。 -/
def article8Requirements (urban riverConsent planningConsent projectApproved notified : Bool) : Bool :=
  riverConsent && (!urban || planningConsent) && (!projectApproved || notified)

theorem approvedUrbanProjectNeedsNotice (notified : Bool) :
    article8Requirements true true true true notified = notified := by
  cases notified <;> rfl

example : article8Requirements true true true true true = true := by decide
example : article8Requirements true true true true false = false := by decide
example : article8Requirements true true false false true = false := by decide
example : article8Requirements false true false false false = true := by decide

/- 原文
第十条　城市、乡村渡口管理经费用于渡口管理人员、渡工的工资、福利和奖励，办公和宣传费用，渡船维修更新、工属具添置和渡口基础设施建设等，不得挪作他用。
-/

/- 城市和乡村渡口管理经费的部分明列用途。工资、福利、办公和渡船维修更新属于明列用途。模型还区分已认定与渡口管理无关的支出。 -/
inductive Article10Expense where
  | staffWages | staffBenefits | office | ferryMaintenanceOrRenewal | unrelated

def article10ExpenseAllowed : Article10Expense → Bool
  | .staffWages | .staffBenefits | .office | .ferryMaintenanceOrRenewal => true
  | .unrelated => false

def article10PlanAllowed (expenses : List Article10Expense) : Bool :=
  expenses.all article10ExpenseAllowed

theorem unrelatedExpenseInvalidatesPlan (prior : List Article10Expense) :
    article10PlanAllowed (.unrelated :: prior) = false := by
  rfl

example : article10PlanAllowed [.staffWages, .ferryMaintenanceOrRenewal] = true := by decide
example : article10PlanAllowed [.office, .unrelated] = false := by decide

/- 原文
第十八条　渡运时不得在渡口码头上洗涤，禁止在渡口码头上下游各五十米（支流小河上下游各三十米）范围内游泳、停泊船只排筏、下网捕鱼或其他有碍渡运的行为。
-/

/- 渡运时的码头洗涤与码头附近的列举行为。上下游采用同一距离界限，普通河道五十米，支流小河三十米。码头洗涤单独限制。距离以自然数米表示，含界限。 -/
inductive Article18Action where
  | washAtDock | swim | moor | fishWithNet | otherwiseObstruct | other

def article18Prohibited (operating smallTributary : Bool) (distanceMeters : Nat)
    (action : Article18Action) : Bool :=
  operating &&
    (match action with
     | .washAtDock => true
     | .swim | .moor | .fishWithNet | .otherwiseObstruct =>
         decide (distanceMeters ≤ if smallTributary then 30 else 50)
     | .other => false)

theorem fortyMeterSwimmingDiffersByWaterway :
    article18Prohibited true false 40 .swim = true ∧
    article18Prohibited true true 40 .swim = false := by
  decide

example : article18Prohibited true true 30 .moor = true := by decide
example : article18Prohibited true true 31 .moor = false := by decide
example : article18Prohibited false false 0 .washAtDock = false := by decide

end LocalLaw.«江西省».«本级».«江西省渡口管理条例»
