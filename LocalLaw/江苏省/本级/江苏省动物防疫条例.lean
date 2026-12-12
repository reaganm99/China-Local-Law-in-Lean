import Std

/- 《江苏省动物防疫条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
-/

namespace LocalLaw.«江苏省».«本级».«江苏省动物防疫条例»

/- 原文
第六条　支持保险机构开展动物疫病保险业务，鼓励动物饲养场和农村散养户参加动物疫病保险。
保险机构应当依据本省农业保险政策，落实动物养殖业保险措施，并依据保险合同及时赔偿动物饲养场和农村散养户承保范围内的损失。
-/

/- 农业保险赔付。保险机构按照省农业保险政策落实措施，并及时赔付合同承保的损失。 -/
def insuranceDutiesMet (policyImplemented coveredLoss timelyPayment : Bool) : Bool :=
  policyImplemented && (!coveredLoss || timelyPayment)

theorem coveredLossRequiresTimelyPayment (implemented paid : Bool) :
    insuranceDutiesMet implemented true paid = (implemented && paid) := by
  cases implemented <;> cases paid <;> decide

example : insuranceDutiesMet true true true = true := by decide
example : insuranceDutiesMet true true false = false := by decide
example : insuranceDutiesMet true false false = true := by decide

/- 原文
第二十三条　省人民政府批准设立的临时性动物卫生监督检查站作为省外动物进入本省境内的指定通道。运载动物进入本省，应当凭有效检疫证明以及检疫标识，经指定通道接受动物卫生监督检查站查证、验物和消毒。运载的动物在取得通道检查签章后，方可进入本省。检查站所需经费纳入财政预算。
未经指定通道检查、消毒、签章的动物，不得运入本省。任何单位和个人不得接收未经指定通道检查签章运入本省的动物。
-/

/- 检查站财政预算。第一款规定，省人民政府批准设立的临时性动物卫生监督检查站所需经费应纳入财政预算。 -/
def stationBudgetCompliant (temporary provincialApproval requiredExpense budgeted : Bool) : Bool :=
  !(temporary && provincialApproval && requiredExpense) || budgeted

theorem approvedStationNeedsBudget (budgeted : Bool) :
    stationBudgetCompliant true true true budgeted = budgeted := by
  cases budgeted <;> decide

example : stationBudgetCompliant true true true true = true := by decide
example : stationBudgetCompliant true true true false = false := by decide
example : stationBudgetCompliant true true false false = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省动物防疫条例»
