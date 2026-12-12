import Std

/- 《无锡市出租汽车管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2006-06-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市出租汽车管理条例»

/- 原文
第十六条　客运、货运出租汽车应当在批准的经营范围和核定的区域内从事经营活动。
-/

/- 客运、货运出租汽车的经营活动。经营活动须同时落在批准的经营范围和核定的区域内 -/
def taxiOperationComplies (withinApprovedScope withinApprovedArea : Bool) : Bool :=
  withinApprovedScope && withinApprovedArea

theorem approvedScopeCannotReplaceApprovedArea (withinApprovedScope : Bool) :
    taxiOperationComplies withinApprovedScope false = false := by
  simp [taxiOperationComplies]

example : taxiOperationComplies true true = true := by decide

example : taxiOperationComplies true false = false := by decide

example : taxiOperationComplies false true = false := by decide

/- 原文
第二十四条　有下列情况之一的，乘客、用户可以拒绝支付车费：
（一）出租汽车驾驶员不按照规定使用计价器或者拒绝使用电子货币收费系统的；
（二）出租汽车驾驶员不出具有效车费发票的；
（三）出租汽车在起步费里程内发生故障，无法完成运送服务的。
-/

/- 乘客、用户拒付车费的法定情形。计价器使用违规、拒绝电子货币收费、未出具有效车费发票，或者在起步费里程内发生故障且无法完成运送，均可触发本条拒付权 -/
def mayRefuseTaxiFare (meterMisused electronicPaymentRefused validInvoiceIssued
    breakdownWithinInitialFareDistance serviceUnableToFinishDueToBreakdown : Bool) :
    Bool :=
  meterMisused || electronicPaymentRefused || !validInvoiceIssued ||
    (breakdownWithinInitialFareDistance && serviceUnableToFinishDueToBreakdown)

theorem breakdownGroundRequiresBothConditions (withinDistance unableToFinish : Bool) :
    mayRefuseTaxiFare false false true withinDistance unableToFinish =
      (withinDistance && unableToFinish) := by
  rfl

example : mayRefuseTaxiFare false false true true true = true := by decide

example : mayRefuseTaxiFare false false true false true = false := by decide

example : mayRefuseTaxiFare false false true true false = false := by decide

example : mayRefuseTaxiFare false false false false false = true := by decide

example : mayRefuseTaxiFare false true true false false = true := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市出租汽车管理条例»
