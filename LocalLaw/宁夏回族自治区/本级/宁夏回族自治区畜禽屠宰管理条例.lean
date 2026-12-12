import Std

/- 《宁夏回族自治区畜禽屠宰管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2017-11-30，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区畜禽屠宰管理条例»

/- 原文
第五条　县级以上人民政府应当建立畜禽产品质量安全追溯监管体系和畜禽屠宰监督管理工作协调机制，将畜禽屠宰监督管理所需经费纳入本级财政预算。
-/

/- 财政预算及工作协调。县级以上人民政府将监督管理所需经费纳入本级财政预算，并建立监督管理工作协调机制。 -/
def art5BudgetAndCoordination (inOwnBudget coordinationEstablished : Bool) : Bool :=
  inOwnBudget && coordinationEstablished

theorem art5_missing_budget (coordinationEstablished : Bool) :
    art5BudgetAndCoordination false coordinationEstablished = false := by
  rfl

example : art5BudgetAndCoordination true true = true := by decide
example : art5BudgetAndCoordination true false = false := by decide

/- 原文
第三十四条　县级以上人民政府畜牧兽医主管部门应当建立投诉举报制度，公布投诉举报电话、信箱或者电子邮箱，受理违反本条例规定行为的投诉举报，并依法及时处理。
-/

/- 投诉举报办理。主管部门建立投诉举报制度，公布电话、信箱或电子邮箱，受理投诉举报并依法及时处理。 -/
def art34ComplaintProcedure
    (systemEstablished phonePublished mailboxPublished emailPublished
      accepted lawfullyHandledInTime : Bool) : Bool :=
  systemEstablished && (phonePublished || mailboxPublished || emailPublished) &&
    accepted && lawfullyHandledInTime

theorem art34_no_contact_channel (systemEstablished accepted handled : Bool) :
    art34ComplaintProcedure systemEstablished false false false accepted handled = false := by
  cases systemEstablished <;> rfl

example : art34ComplaintProcedure true false true false true true = true := by decide
example : art34ComplaintProcedure true true false false true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区畜禽屠宰管理条例»
