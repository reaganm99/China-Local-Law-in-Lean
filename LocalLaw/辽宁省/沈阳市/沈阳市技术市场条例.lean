import Std

/- 《沈阳市技术市场条例》
沈阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286473452363
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市技术市场条例»

/- 原文
第三条　本条例所称技术贸易包括技术开发、技术转让、技术咨询、技术服务、技术进出口、技术投资、技术入股、技术承包、技术产权交易以及科技新产品的试产试销等。
-/

/- 列举的技术贸易类型。识别条文明列的活动 -/
def listedTechTrade (kind : String) : Bool :=
  ["开发", "转让", "咨询", "服务", "进出口", "投资", "入股", "承包", "产权交易", "科技新产品试产试销"].contains kind

theorem technologyImportExportIncluded : listedTechTrade "进出口" = true := by decide
example : listedTechTrade "科技新产品试产试销" = true := by decide
example : listedTechTrade "普通商品零售" = false := by decide

/- 原文
第十二条　从事技术贸易和技术贸易服务活动，应使用由市税务部门监制的技术贸易专用发票。
-/

/- 发票要求。技术贸易及技术贸易服务所用发票须为市税务部门监制的技术贸易专用发票 -/
def validTradeInvoice (special cityTaxSupervised : Bool) : Bool :=
  special && cityTaxSupervised

theorem unsupervisedInvoiceFails (special : Bool) : validTradeInvoice special false = false := by
  cases special <;> rfl
example : validTradeInvoice true true = true := rfl
example : validTradeInvoice false true = false := rfl

/- 原文
第十五条　对非法垄断技术、妨碍技术进步、侵害他人权益的技术合同，由市工商行政管理部门委托市技术市场管理部门作出结论后，再行处理。
-/

/- 受规制技术合同的处理程序。出现三项情形之一时市工商行政管理部门须委托市技术市场管理部门先作结论 -/
def requiredContractReferral (monopoly obstruction infringement : Bool) : Bool :=
  monopoly || obstruction || infringement

def contractHandlingSequence (monopoly obstruction infringement cityCommerceEntrusted priorMarketConclusion : Bool) : Bool :=
  !requiredContractReferral monopoly obstruction infringement ||
    (cityCommerceEntrusted && priorMarketConclusion)

theorem obstructionRequiresPriorConclusion (entrusted : Bool) :
    contractHandlingSequence false true false entrusted false = false := by
  cases entrusted <;> rfl
example : contractHandlingSequence true false false true true = true := rfl
example : contractHandlingSequence false false true false true = false := rfl

/- 原文
第十八条　经认定登记的技术合同，买方在三年内可从投产项目的新增利润中每年一次性提取3％至5％的费用，奖励实施该项目有贡献的科技人员。
-/

/- 买方提取科技人员奖励的条件。经认定登记的合同买方可于前三年每年一次从投产项目新增利润提取百分之三至五并奖励有贡献的科技人员 -/
def techRewardWithdrawal (registered buyer newOperatingProfit contributor : Bool)
    (year pastWithdrawalsThisYear basisPoints : Nat) : Bool :=
  registered && buyer && newOperatingProfit && contributor &&
    decide (1 ≤ year ∧ year ≤ 3 ∧ pastWithdrawalsThisYear = 0 ∧
      300 ≤ basisPoints ∧ basisPoints ≤ 500)

theorem fourthYearOutsideWindow :
    techRewardWithdrawal true true true true 4 0 400 = false := by decide
example : techRewardWithdrawal true true true true 3 0 500 = true := by decide
example : techRewardWithdrawal true true true true 1 1 300 = false := by decide
example : techRewardWithdrawal true true true true 1 0 501 = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市技术市场条例»
