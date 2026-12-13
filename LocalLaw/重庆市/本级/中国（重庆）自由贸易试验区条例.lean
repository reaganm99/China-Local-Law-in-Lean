import Std

/- 《中国（重庆）自由贸易试验区条例》
重庆市人民代表大会常务委员会 · 索引公布日 2019-09-26，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
-/

namespace LocalLaw.«重庆市».«本级».«中国（重庆）自由贸易试验区条例»

/- 原文
第二十八条　自贸试验区实行下列跨境金融结算服务改革创新：
（一）实施适应内陆加工贸易、转口贸易等多种贸易业态的结算便利化措施；
（二）探索与要素市场跨境交易相适应的外汇收支便利化措施，支持区域要素市场开展国际贸易业务；
（三）支持发展总部经济，放宽跨国公司跨境资金集中运营管理准入条件；
（四）允许重庆市内银行业金融机构与自贸试验区内符合条件的支付机构合作，按照有关规定为跨境电子商务提供跨境本外币支付结算服务；
（五）推进支付机构外汇业务发展，在保证交易真实性、合法性的情况下，支持支付机构逐步扩大业务范围；
（六）探索建立与自贸试验区内各项跨境收支业务相适应的本外币账户管理体系；
（七）简化经常项目外汇收支手续，对区内货物贸易外汇管理分类等级为A类企业的外汇收入无需开立待核查账户。
-/

/- 第七项。区内货物贸易外汇管理分类等级为A类企业的外汇收入免开待核查账户。 -/
def accountExemption (inZone classA foreignExchangeIncome : Bool) : Bool :=
  inZone && classA && foreignExchangeIncome

theorem accountExemptionRequiresAll (inZone classA foreignExchangeIncome : Bool)
    (h : accountExemption inZone classA foreignExchangeIncome = true) :
    inZone = true ∧ classA = true ∧ foreignExchangeIncome = true := by
  cases inZone <;> cases classA <;> cases foreignExchangeIncome <;>
    simp_all [accountExemption]

example : accountExemption true true true = true := by decide
example : accountExemption true false true = false := by decide
example : accountExemption false true true = false := by decide

/- 原文
第四十五条　自贸试验区应当建立行政权责清单制度，深化简政放权、放管结合、优化服务改革，提高行政管理效能，营造公平公正的市场环境，加大制度创新和政府职能转变力度，对新技术、新产业、新模式、新产品、新业态推行包容审慎的监管制度，降低制度性交易成本。
除法律、行政法规或者国务院另有规定外，不得对自贸试验区企业设置检查和评比项目。
-/

/- 第二款。对区内企业设置检查或评比项目，法律、行政法规或国务院另有规定时适用该款例外。 -/
def projectProhibited (zoneEnterprise inspectionOrAssessment lawException
    regulationException stateCouncilException : Bool) : Bool :=
  zoneEnterprise && inspectionOrAssessment &&
    !(lawException || regulationException || stateCouncilException)

theorem coveredProjectProhibitedWithoutException :
    projectProhibited true true false false false = true := by decide

example : projectProhibited true true false true false = false := by decide
example : projectProhibited true true false false true = false := by decide
example : projectProhibited false true false false false = false := by decide

end LocalLaw.«重庆市».«本级».«中国（重庆）自由贸易试验区条例»


/- 《中国（重庆）自由贸易试验区条例》
重庆市人民代表大会常务委员会 · 索引公布日 2019-09-26，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
-/

namespace LocalLaw.«重庆市».«本级».«中国（重庆）自由贸易试验区条例».Extra18

/- 原文
第十八条　自贸试验区内登记设立的企业到重庆辖区内其他地区再投资或者开展业务的，适用自贸试验区投资政策，但是投资项目备案遵循属地备案原则的除外。
-/

/- 区内企业对市内其他地区投资。区内企业向重庆其他地区投资或营业适用试验区政策，属地项目备案除外。 -/
def freeTradeReinvestmentPolicyApplies (registeredInZone activityElsewhereInChongqing localFilingException : Bool) : Bool :=
  registeredInZone && activityElsewhereInChongqing && !localFilingException
theorem freeTradeReinvestmentRuleIff (registeredInZone activityElsewhereInChongqing localFilingException : Bool) :
    freeTradeReinvestmentPolicyApplies registeredInZone activityElsewhereInChongqing localFilingException = true ↔
    registeredInZone = true ∧ activityElsewhereInChongqing = true ∧ localFilingException = false := by
  cases registeredInZone <;> cases activityElsewhereInChongqing <;> cases localFilingException <;> decide
example : freeTradeReinvestmentPolicyApplies true true false = true := by decide
example : freeTradeReinvestmentPolicyApplies true true true = false := by decide

/- 原文
第二十一条　自贸试验区实行国际贸易"单一窗口"服务模式，实施海关、边检、海事、税务、外汇等口岸管理部门信息共享、监管互认、执法互助。
自贸试验区应当推进国际贸易"单一窗口"服务模式改革创新，公示口岸进出口收费目录清单，定期对收费标准的合理性进行评估，完善在线收付汇、出口退税申报等功能，共享国际贸易链条信息，支持扩大跨部门联网核查监管证件范围。
自贸试验区应当依托中新（重庆）战略性互联互通示范项目（以下简称中新互联互通项目），加强与新加坡"单一窗口"数据与信息的对接。
-/

/- 贸易单一窗口治理。多部门共享互认和互助，公示及评估收费，完善收付汇退税、共享核验并衔接新加坡窗口。 -/
def freeTradeSingleWindowGovernance (agencyInformationSharing mutualRecognitionAndAssistance publishesChargeList reviewsChargeReasonableness onlineForeignExchangeAndRefunds tradeChainSharing broaderCertificateVerification singaporeSingleWindowConnection : Bool) : Bool :=
  agencyInformationSharing && mutualRecognitionAndAssistance && publishesChargeList && reviewsChargeReasonableness && onlineForeignExchangeAndRefunds && tradeChainSharing && broaderCertificateVerification && singaporeSingleWindowConnection

theorem freeTradeSingleWindowGovernanceIff (agencyInformationSharing mutualRecognitionAndAssistance publishesChargeList reviewsChargeReasonableness onlineForeignExchangeAndRefunds tradeChainSharing broaderCertificateVerification singaporeSingleWindowConnection : Bool) :
    freeTradeSingleWindowGovernance agencyInformationSharing mutualRecognitionAndAssistance publishesChargeList reviewsChargeReasonableness onlineForeignExchangeAndRefunds tradeChainSharing broaderCertificateVerification singaporeSingleWindowConnection = true ↔ agencyInformationSharing = true ∧ mutualRecognitionAndAssistance = true ∧ publishesChargeList = true ∧ reviewsChargeReasonableness = true ∧ onlineForeignExchangeAndRefunds = true ∧ tradeChainSharing = true ∧ broaderCertificateVerification = true ∧ singaporeSingleWindowConnection = true := by
  simp [freeTradeSingleWindowGovernance, Bool.and_eq_true, and_assoc]

example : freeTradeSingleWindowGovernance true true true true true true true true = true := by decide
example : freeTradeSingleWindowGovernance false true true true true true true true = false := by decide
example : freeTradeSingleWindowGovernance true false true true true true true true = false := by decide
example : freeTradeSingleWindowGovernance true true false true true true true true = false := by decide
example : freeTradeSingleWindowGovernance true true true false true true true true = false := by decide
example : freeTradeSingleWindowGovernance true true true true false true true true = false := by decide
example : freeTradeSingleWindowGovernance true true true true true false true true = false := by decide
example : freeTradeSingleWindowGovernance true true true true true true false true = false := by decide
example : freeTradeSingleWindowGovernance true true true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«中国（重庆）自由贸易试验区条例».Extra18
