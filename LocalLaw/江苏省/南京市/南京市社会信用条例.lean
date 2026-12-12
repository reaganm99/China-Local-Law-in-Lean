import Std

/- 《南京市社会信用条例》
南京市人民代表大会常务委员会 · 索引公布日 2020-01-16，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
-/

namespace LocalLaw.«江苏省».«南京市».«南京市社会信用条例»

/- 原文
第二十六条　公共信用信息提供单位负责记录本单位履行职责过程中形成的公共信用信息，并根据公共信用信息目录清单要求，向市公共信用信息归集和服务平台进行归集。
公共信用信息提供单位应当及时、准确、全面地履行归集义务，不得以业务信息系统管理权限等理由拒绝归集公共信用信息，已通过国家、省行业管理信用信息系统共享的公共信用信息除外。
-/

/- 公共信用信息提供单位的归集义务。提供单位归集其履职过程中形成并在目录清单要求范围内的信息。已经通过国家或省行业管理信用信息系统共享的信息适用例外。 -/
def collectionRequired
    (provider dutyGenerated requiredByCatalog sharedNationally sharedProvincially : Bool) : Bool :=
  provider && dutyGenerated && requiredByCatalog && !(sharedNationally || sharedProvincially)

theorem provincialSharingExemptsCollection
    (provider dutyGenerated requiredByCatalog sharedNationally : Bool) :
    collectionRequired provider dutyGenerated requiredByCatalog sharedNationally true = false := by
  simp [collectionRequired]

example : collectionRequired true true true false false = true := by decide
example : collectionRequired true true true true false = false := by decide

/- 原文
第六十五条　信用服务机构出具的下列社会信用报告应当由应用或者购买单位及时推送到市公共信用信息归集和服务平台：
（一）在行政审批、政府采购、政府投资工程建设招标投标、政策扶持资金分配审批中出具的社会信用报告；
（二）在行政管理活动中要求行政管理对象提供的社会信用报告。
-/

/- 应用或购买单位推送社会信用报告。信用服务机构在列举的四类业务中出具的报告，或行政管理中要求行政管理对象提供的报告，由应用或购买单位及时推送至市平台。 -/
def reportSubmissionRequired
    (issuedByCreditService used purchased approval procurement
      publicProjectTender policyFunding requiredOfManagedParty : Bool) : Bool :=
  issuedByCreditService && (used || purchased) &&
    (approval || procurement || publicProjectTender || policyFunding || requiredOfManagedParty)

theorem purchasedProcurementReportRequiresSubmission
    (used approval publicProjectTender policyFunding requiredOfManagedParty : Bool) :
    reportSubmissionRequired true used true approval true
      publicProjectTender policyFunding requiredOfManagedParty = true := by
  simp [reportSubmissionRequired]

example : reportSubmissionRequired true false true false true false false false = true := by decide
example : reportSubmissionRequired true true false false false false false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市社会信用条例»
