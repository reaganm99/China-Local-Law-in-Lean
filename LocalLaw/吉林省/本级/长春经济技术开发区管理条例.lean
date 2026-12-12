import Std

/- 《长春经济技术开发区管理条例》
吉林省人民代表大会常务委员会 · 索引公布日 1994-01-15，施行日 1994-01-15
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
-/

namespace LocalLaw.«吉林省».«本级».«长春经济技术开发区管理条例»

/- 原文
第十六条　开发区内禁止新办下列项目：
（一）技术落后或设备陈旧的；
（二）排放污染物超过法定标准的；
（三）国家明令禁止的。
-/

/- 开发区内新办项目。技术落后、设备陈旧、排污超过法定标准或国家明令禁止，任一项构成新办项目禁止事由。 -/
def newProjectProhibited
    (newProjectInZone outdatedTechnology obsoleteEquipment excessDischarge nationalBan : Bool) :
    Bool :=
  newProjectInZone &&
    (excessDischarge || outdatedTechnology || obsoleteEquipment || nationalBan)

theorem excessDischargeProhibitsNewProject (outdatedTechnology obsoleteEquipment nationalBan : Bool) :
    newProjectProhibited true outdatedTechnology obsoleteEquipment true nationalBan = true := rfl

example : newProjectProhibited true false true false false = true := by decide
example : newProjectProhibited true false false false false = false := by decide
example : newProjectProhibited false false false true false = false := by decide

/- 原文
第二十一条　外商投资企业应在开发区的银行开户。
外商投资企业的各项保险，应向开发区内的保险公司或中国法律、法规允许的其他保险公司投保。
-/

/- 开发区外商投资企业开户及投保要求。开户须在开发区银行，各项保险须投向开发区内保险公司或中国法律、法规允许的其他保险公司。 -/
def bankingAndInsuranceComply
    (bankInZone allPoliciesWithEligibleInsurers : Bool) : Bool :=
  bankInZone && allPoliciesWithEligibleInsurers

def insurerEligible (insurerInZone otherInsurerLegallyAllowed : Bool) : Bool :=
  insurerInZone || otherInsurerLegallyAllowed

theorem otherInsurerRequiresLegalPermission (allowed : Bool) :
    insurerEligible false allowed = allowed := rfl

example : bankingAndInsuranceComply true (insurerEligible false true) = true := by decide
example : bankingAndInsuranceComply true (insurerEligible false false) = false := by decide
example : bankingAndInsuranceComply false (insurerEligible true false) = false := by decide

/- 原文
第二十三条　开发区内的企业、事业单位，必须严格执行《中华人民共和国环境保护法》及有关法规，污染物的排放和处理必须符合国家和省的有关标准。
-/

/- 开发区内企业、事业单位污染物排放和处理标准。排放和处理分别均须符合国家和省有关标准，具体标准的符合性由外部事实认定。 -/
def pollutionStandardsMet
    (nationalDischarge provincialDischarge nationalTreatment provincialTreatment : Bool) : Bool :=
  nationalDischarge && provincialDischarge && nationalTreatment && provincialTreatment

theorem provincialTreatmentStandardRequired (provincialTreatment : Bool) :
    pollutionStandardsMet true true true provincialTreatment = provincialTreatment := rfl

example : pollutionStandardsMet true true true true = true := by decide
example : pollutionStandardsMet true true true false = false := by decide
example : pollutionStandardsMet false true true true = false := by decide

/- 原文
第二十四条　开发区内的企业经营期满或中途歇业，应向原批准机关申报，经批准，清理企业的税务、债务和财产，提出清算报告，附中国注册会计师查帐报告，缴销营业执照后，投资者的资产可以转让，外商的资金可按外汇管理的规定汇出。海关另有规定的，从海关规定。
-/

/- 开发区内企业经营期满或中途歇业后投资者资产转让的一般路径。向原批准机关申报并获批准，清理税务、债务和财产，提交清算报告及中国注册会计师查账报告，并缴销营业执照。海关另有规定时适用海关规定，故本判断限于海关无另行规定的情形。 -/
def ordinaryAssetTransferAvailable
    (expiredOrClosed customsOrdinary originalAuthorityApproval taxDebtAssetsCleared
      liquidationReport licenseSurrendered cpaAuditReport : Bool) : Bool :=
  cpaAuditReport && expiredOrClosed && customsOrdinary && originalAuthorityApproval &&
    taxDebtAssetsCleared && liquidationReport && licenseSurrendered

theorem auditReportRequiredForTransfer
    (expiredOrClosed customsOrdinary originalAuthorityApproval taxDebtAssetsCleared
      liquidationReport licenseSurrendered : Bool) :
    ordinaryAssetTransferAvailable expiredOrClosed customsOrdinary originalAuthorityApproval
      taxDebtAssetsCleared liquidationReport licenseSurrendered false = false := rfl

example : ordinaryAssetTransferAvailable true true true true true true true = true := by decide
example : ordinaryAssetTransferAvailable true true true true true true false = false := by decide
example : ordinaryAssetTransferAvailable true true true true true false true = false := by decide

end LocalLaw.«吉林省».«本级».«长春经济技术开发区管理条例»
