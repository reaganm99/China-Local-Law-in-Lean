import Std

/- 《江苏省建筑市场管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2004-08-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
-/

namespace LocalLaw.«江苏省».«本级».«江苏省建筑市场管理条例»

/- 原文
第九条　工程项目发包时，发包人应当有相应的资金或者资金来源已经落实。发包人发包时应当提供开户银行出具的到位资金证明、付款保函或者其他第三方出具的担保证明。
-/

/- 项目发包资金证明。有相应资金或资金来源已落实，同时须提供到位资金证明、付款保函或第三方担保证明之一。 -/
def awardFundingCompliant (hasFunds securedSource bankProof paymentGuarantee thirdPartyProof :
    Bool) : Bool :=
  (hasFunds || securedSource) && (bankProof || paymentGuarantee || thirdPartyProof)

theorem securedFundingWithPaymentGuarantee (hasFunds bankProof thirdPartyProof : Bool) :
    awardFundingCompliant hasFunds true bankProof true thirdPartyProof = true := by
  simp [awardFundingCompliant]

example : awardFundingCompliant true false false false true = true := by decide
example : awardFundingCompliant true false false false false = false := by decide
example : awardFundingCompliant false false true false false = false := by decide

/- 原文
第三十五条　发包人应当按照合同的约定及时进行工程结算，支付价款；合同对结算期限和价款支付没有约定的，承包人应当在单位工程验收后一个月内编制完成结算书，发包人应当在接到承包人结算书之日起三个月内完成审核工作，并办理完毕工程结算。
支付工程价款，应当使用税务部门监制的江苏省工程建设专用发票。
-/

/- 无合同约定时的工程结算期限。本条默认期限适用于合同对结算期限和价款支付均未约定的情形。以相应起算点后的月数记录两个动作的完成时间。 -/
def defaultSettlementTimely (noContractTerms : Bool)
    (statementMonths afterReceiptMonths : Nat) : Bool :=
  noContractTerms && decide (statementMonths ≤ 1) && decide (afterReceiptMonths ≤ 3)

theorem defaultSettlementDeadlinesMet (statementMonths afterReceiptMonths : Nat)
    (statementOnTime : statementMonths ≤ 1) (reviewOnTime : afterReceiptMonths ≤ 3) :
    defaultSettlementTimely true statementMonths afterReceiptMonths = true := by
  simp [defaultSettlementTimely, statementOnTime, reviewOnTime]

example : defaultSettlementTimely true 1 3 = true := by decide
example : defaultSettlementTimely true 2 3 = false := by decide
example : defaultSettlementTimely true 1 4 = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省建筑市场管理条例»
