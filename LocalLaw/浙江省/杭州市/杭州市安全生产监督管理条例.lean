import Std

/- 《杭州市安全生产监督管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2010-10-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市安全生产监督管理条例»

/- 原文
第二十四条　生产经营单位将生产经营项目、场所、设备发包或者出租给其他单位、个人从事生产经营活动的，应当与承包方或者承租方签订安全生产管理协议，明确各自的安全生产责任，并履行下列安全生产管理职责：
（一）查验承包方或者承租方的生产经营范围和有关资质，书面告知发包项目、出租场所或者设备的基本情况及安全生产要求；
（二）统一协调管理同一生产经营项目、场所的多个承包方、承租方的安全生产工作；
（三）发现承包方、承租方有安全生产违法行为的，应当及时劝阻，并向负有安全生产监督管理职责的部门报告。
未签订安全生产管理协议的，由发包方、出租方承担安全生产责任。
-/

/- 生产经营发包、出租时未签订管理协议的责任。适用于将项目、场所或设备交由他人从事生产经营且未签协议的情形 -/
def responsibilityWithoutAgreementApplies
    (contractedOut leased forBusiness agreementSigned : Bool) : Bool :=
  (contractedOut || leased) && forBusiness && !agreementSigned

theorem responsibilityWithoutAgreement (forBusiness agreementSigned : Bool) :
    responsibilityWithoutAgreementApplies true true forBusiness agreementSigned =
      (forBusiness && !agreementSigned) := by
  rfl

example : responsibilityWithoutAgreementApplies false true true false = true := by decide
example : responsibilityWithoutAgreementApplies true false true true = false := by decide
example : responsibilityWithoutAgreementApplies true false false false = false := by decide

/- 原文
第二十六条　建设工程实行施工总承包的，由总承包单位对施工现场的安全生产负总责。
总承包单位依法将建设工程的专业工程或者劳务作业分包给其他单位的，分包合同中应当明确总承包单位和分包单位在安全生产方面的权利和义务，但不得约定劳务分包单位承担主要安全生产责任。
-/

/- 分包合同的安全生产条款。专业工程或劳务分包合同均须明确双方的权利义务，劳务分包合同还不得约定由劳务分包单位承担主要安全生产责任 -/
def subcontractSafetyTermsMeetRequirements
    (laborSubcontract rightsAndDutiesSpecified assignsPrimaryResponsibility : Bool) : Bool :=
  rightsAndDutiesSpecified && !(laborSubcontract && assignsPrimaryResponsibility)

theorem laborSubcontractCannotAssignPrimaryResponsibility :
    subcontractSafetyTermsMeetRequirements true true true = false := by
  decide

example : subcontractSafetyTermsMeetRequirements true true false = true := by decide
example : subcontractSafetyTermsMeetRequirements false false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市安全生产监督管理条例»


/- 《杭州市安全生产监督管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2010-10-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市安全生产监督管理条例».Extra17

/- 原文
第十七条　鼓励矿山、建筑施工、危险化学品、烟花爆竹、民用爆破器材、交通运输等危险性较大的生产经营单位投保安全生产责任保险，投保安全生产责任保险的责任范围、保险限额不得少于风险抵押金的使用范围和缴纳金额。
-/

/- 安全生产责任保险最低范围和限额。鼓励高风险单位投保，投保后的责任范围和限额均不得低于风险抵押金的使用范围和金额 -/
def hazardousBusinessInsuranceFloor (higherRiskBusiness carriesSafetyInsurance scopeAtLeastDepositUse limitAtLeastDepositAmount : Bool) : Bool :=
  higherRiskBusiness && carriesSafetyInsurance && scopeAtLeastDepositUse && limitAtLeastDepositAmount

theorem hazardousBusinessInsuranceFloorBoundary :
    hazardousBusinessInsuranceFloor true true true true = true ∧ hazardousBusinessInsuranceFloor true true true false = false := by decide

example : hazardousBusinessInsuranceFloor true true true true = true := by decide
example : hazardousBusinessInsuranceFloor true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市安全生产监督管理条例».Extra17
