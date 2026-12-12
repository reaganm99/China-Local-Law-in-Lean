import Std

/- 《浙江省价格条例》
浙江省人民代表大会常务委员会 · 索引公布日 2013-11-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
-/

namespace LocalLaw.«浙江省».«本级».«浙江省价格条例»

/- 原文
第十条　经营者与交易相对人不得就商品和服务达成下列价格垄断协议：
（一）固定向第三人转售的价格；
（二）限定向第三人转售的最低价格；
（三）法律、法规、规章规定的其他价格垄断协议。
-/

/- 经营者与交易相对人的转售价格协议。固定第三人转售价格、限制第三人转售最低价格，或者属于法律法规规章规定的其他价格垄断协议，均落入本条禁止范围。 -/
def prohibitedResaleAgreement (fixedPrice minimumPrice otherStatutory : Bool) : Bool :=
  fixedPrice || minimumPrice || otherStatutory

theorem minimum_resale_price_triggers_prohibition (otherStatutory : Bool) :
    prohibitedResaleAgreement false true otherStatutory = true := by
  cases otherStatutory <;> decide

example : prohibitedResaleAgreement false false true = true := by decide
example : prohibitedResaleAgreement false false false = false := by decide

/- 原文
第二十条　价格主管部门进行定价成本监审时，定价成本应当依据经营者正常生产经营活动过程中发生的合理费用进行核算。下列费用不得列入定价成本：
（一）不符合《中华人民共和国会计法》等有关法律、行政法规和财务会计制度规定的费用；
（二）因捐赠、赞助和支付罚款、违约金而产生的费用；
（三）与定价的商品、服务生产经营活动无关的费用；
（四）不符合相关商品、服务定价成本监审办法规定的其他费用。
-/

/- 价格主管部门对定价成本的监审核算。以正常生产经营中的合理费用为基础，并排除违法或不合会计规定、捐赠赞助及罚款违约金、与定价项目无关、违反其他监审规定的费用。 -/
def allowablePricingExpense
    (normalAndReasonable accountingNoncompliant donationSponsorshipOrPenalty
      unrelated otherAuditNoncompliant : Bool) : Bool :=
  normalAndReasonable && !accountingNoncompliant && !donationSponsorshipOrPenalty &&
    !unrelated && !otherAuditNoncompliant

theorem specified_expenses_excluded :
    allowablePricingExpense true false true false false = false := by decide

example : allowablePricingExpense true false false false false = true := by decide
example : allowablePricingExpense true false false true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省价格条例»
