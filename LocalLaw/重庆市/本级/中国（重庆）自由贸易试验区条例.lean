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
