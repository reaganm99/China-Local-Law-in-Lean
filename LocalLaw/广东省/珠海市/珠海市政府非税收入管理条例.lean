import Std

/- 《珠海市政府非税收入管理条例》
珠海市人民代表大会常务委员会 · 索引公布日 2006-04-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市政府非税收入管理条例»

/- 原文
第三条　本条例所称政府非税收入，是指除税收以外，各级国家机关、事业单位、代行政府职能的社会团体以及其他组织，依法利用政府权力、政府信誉、国有资产、国有资源、国家赋予的垄断职能或者提供公共服务、准公共服务取得并用于满足社会公共需要或者准公共需要的各种财政性资金。包括下列各项：
（一）行政事业性收费；
（二）政府性基金（资金、附加）；
（三）彩票公益金；
（四）罚没收入；
（五）国有资本经营收益；
（六）国有资产有偿使用收入；
（七）土地、海域、滩涂、矿藏、场地、无线电频率等国有资源有偿使用收入；
（八）公共资源开发权、使用权、冠名权、广告权、特许（垄断）经营权等有偿使用取得的收益；
（九）国有的广播、电视机构和报社等文化企（事）业单位的经营、服务性收益；
（十）以政府名义接受的各种捐赠资金；
（十一）按照国家规定集中的非财政预算安排的收入；
（十二）法律、法规规定的其他政府非税收入；
（十三）上述第（一）至第（十二）项的利息收入。
上述项目属应纳税范围的，其依法纳税后的资金为政府非税收入。
-/

/- 已列明且应纳税项目的资金归类。应纳税项目依法纳税后的资金列入政府非税收入 -/
def taxableListedProceedsIncludeOnlyAfterTaxRule (isListed taxable paidTax : Bool) : Bool :=
  isListed && (!taxable || paidTax)
theorem taxableListedProceedsIncludeOnlyAfterTax : taxableListedProceedsIncludeOnlyAfterTaxRule true true true = true := by decide
example : taxableListedProceedsIncludeOnlyAfterTaxRule true true true = true := by decide
example : taxableListedProceedsIncludeOnlyAfterTaxRule true true false = false := by decide

/- 原文
第九条　政府非税收入实行收缴分离制度，由执收单位开票、银行代收，禁止执收单位或者受委托单位当场收取现款。依法可以当场收取的除外。
-/

/- 收费单位当场收取现款的例外。收缴分离下，执收或受委托单位当场收取现款需有法律依据 -/
def onSiteCashRequiresAuthorizationRule (isCollectingOrEntrusted collectsCashOnSite legallyPermitted : Bool) : Bool :=
  !(isCollectingOrEntrusted && collectsCashOnSite) || legallyPermitted
theorem onSiteCashRequiresAuthorization : onSiteCashRequiresAuthorizationRule true true true = true := by decide
example : onSiteCashRequiresAuthorizationRule true true true = true := by decide
example : onSiteCashRequiresAuthorizationRule true true false = false := by decide

/- 原文
第十八条　政府非税收入按照资金性质实行分类管理：
（一）按规定具有专门用途的专项收费和政府性基金（资金、附加）等，纳入预算管理，并实行专款专用；
（二）罚没收入和用于执收单位基本支出的收费，纳入预算管理，并实行部门预算收支脱钩管理；
（三）国有资本经营收益和国有资产、国有资源、公共资源的有偿使用所取得的收入和其他政府非税收入，按规定纳入预算管理或者财政专户管理。
-/

/- 专门用途的专项收费和政府性基金。规定为专门用途的专项收费或政府性基金纳入预算并专款专用 -/
def earmarkedFeesBudgetAndRestrictedRule (designatedPurpose specialFee governmentFund : Bool) : Bool :=
  designatedPurpose && (specialFee || governmentFund)
theorem earmarkedFeesBudgetAndRestricted : earmarkedFeesBudgetAndRestrictedRule true false true = true := by decide
example : earmarkedFeesBudgetAndRestrictedRule true false true = true := by decide
example : earmarkedFeesBudgetAndRestrictedRule false false true = false := by decide

/- 原文
第二十一条　除应依法纳税的政府非税收入使用税务发票外，执收单位征收或者收取政府非税收入，应当向缴款义务人出具由省人民政府财政部门统一印制的政府非税收入票据。
-/

/- 税务发票的适用条件。应依法纳税的政府非税收入使用税务发票 -/
def taxableNonTaxRevenueUsesTaxInvoiceRule (isGovernmentNonTaxRevenue legallyTaxable : Bool) : Bool :=
  isGovernmentNonTaxRevenue && legallyTaxable
theorem taxableNonTaxRevenueUsesTaxInvoice : taxableNonTaxRevenueUsesTaxInvoiceRule true true = true := by decide
example : taxableNonTaxRevenueUsesTaxInvoiceRule true true = true := by decide
example : taxableNonTaxRevenueUsesTaxInvoiceRule true false = false := by decide

/- 原文
第二十八条　任何单位和个人有权举报政府非税收入管理中的违法行为，对重大违法行为的举报，经查证核实，可以对举报单位或者个人给予适当奖励。财政、审计、监察、物价等部门应当按照各自法定的职责，查明事实，依法作出处理，并为举报人保密。
-/

/- 重大违法举报的奖励条件。重大违法行为的举报经查证核实后可以给予适当奖励 -/
def verifiedMajorReportMayBeRewardedRule (majorViolation reportVerified : Bool) : Bool :=
  majorViolation && reportVerified
theorem verifiedMajorReportMayBeRewarded : verifiedMajorReportMayBeRewardedRule true true = true := by decide
example : verifiedMajorReportMayBeRewardedRule true true = true := by decide
example : verifiedMajorReportMayBeRewardedRule true false = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市政府非税收入管理条例»
