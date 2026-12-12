import Std

/- 《江苏省收费公路管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
-/

namespace LocalLaw.«江苏省».«本级».«江苏省收费公路管理条例»

/- 原文
第二十条　收费公路经营管理者在实施收费前，应当依法领取收费票据，并在收费公路及相关收费设施交工验收合格后，按照批准的收费标准和收费期限，收取车辆通行费。
-/

/- 第二十条车辆通行费的收费条件。实施收费前依法领取票据，公路与相关设施均须交工验收合格，并按批准标准及期限收费。 -/
def tollConditions
    (ticketsReceived roadAccepted facilitiesAccepted approvedRate approvedPeriod : Bool) : Bool :=
  ticketsReceived && roadAccepted && facilitiesAccepted && approvedRate && approvedPeriod

theorem tollConditionsFailWithoutBothAcceptances
    (ticketsReceived roadAccepted facilitiesAccepted approvedRate approvedPeriod : Bool)
    (missing : roadAccepted = false ∨ facilitiesAccepted = false) :
    tollConditions ticketsReceived roadAccepted facilitiesAccepted approvedRate approvedPeriod = false := by
  rcases missing with h | h <;> simp [tollConditions, h]

example : tollConditions true true true true true = true := by decide
example : tollConditions true true false true true = false := by decide
example : tollConditions true true true true false = false := by decide

/- 原文
第三十条　政府还贷公路收取的车辆通行费，除必要的管理、养护等费用从财政部门批准的车辆通行费预算中列支外，应当全部用于偿还贷款和有偿集资款，不得挪作他用。
经营性公路收取的车辆通行费应当按照企业章程、投资经营协议和转让协议使用。
-/

/- 第三十条第一款政府还贷公路通行费用途。通行费可用于偿还贷款或有偿集资款。必要管理养护等费用须从财政部门批准的通行费预算中列支。 -/
def governmentTollSpendingAllowed
    (repaysLoan repaysPaidFundraising necessaryExpense approvedTollBudget : Bool) : Bool :=
  repaysLoan || repaysPaidFundraising || (necessaryExpense && approvedTollBudget)

theorem otherGovernmentTollSpendingRequiresBothConditions
    (necessaryExpense approvedTollBudget : Bool) :
    governmentTollSpendingAllowed false false necessaryExpense approvedTollBudget = true ↔
      necessaryExpense = true ∧ approvedTollBudget = true := by
  simp [governmentTollSpendingAllowed]

example : governmentTollSpendingAllowed false false true true = true := by decide
example : governmentTollSpendingAllowed false false true false = false := by decide
example : governmentTollSpendingAllowed false true false false = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省收费公路管理条例»
