import Std

/- 《黑龙江省农村合作经济承包合同管理条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127cd42440d69
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省农村合作经济承包合同管理条例»

/- 原文
第十条　订立承包合同必须由发包方法定代表人和承包人或承包方法定代表人签字或盖章，发包方须加盖合作经济组织印章。 \
-/

/- 订立承包合同的签章。发包方法定代表人及承包人或承包方法定代表人各自签字或盖章，且发包方须另外加盖合作经济组织印章。 -/
def contractExecutionComplete (issuerRepresentativeSignedOrSealed
    contractorSignedOrSealed contractorRepresentativeSignedOrSealed organizationSeal : Bool) :
    Bool :=
  issuerRepresentativeSignedOrSealed &&
    (contractorSignedOrSealed || contractorRepresentativeSignedOrSealed) && organizationSeal

theorem organizationSealRequired :
    contractExecutionComplete true true false false = false := by decide

example : contractExecutionComplete true false true true = true := by decide
example : contractExecutionComplete true false false true = false := by decide

/- 原文
第十八条　当事人一方需要变更或解除承包合同，应当及时以书面形式通知对方。对方应在接到通知后十五天内答复，除当事人另有约定外，逾期不答复者视为默认。\
-/

/- 变更或解除承包合同通知的逾期默认。一方应及时书面通知对方，收悉后十五天内应答复。以收到该书面通知且已核定期间经过天数为前提，无另约且逾期未答复才适用本条默认规则。 -/
def defaultByLateNonresponse (receivedWrittenNotice replied otherwiseAgreed : Bool)
    (elapsedDays : Nat) : Bool :=
  receivedWrittenNotice && !replied && !otherwiseAgreed && decide (15 < elapsedDays)

theorem fifteenthDayNotOverdue :
    defaultByLateNonresponse true false false 15 = false := by decide

example : defaultByLateNonresponse true false false 16 = true := by decide
example : defaultByLateNonresponse true false true 16 = false := by decide
example : defaultByLateNonresponse true true false 16 = false := by decide

/- 原文
第十九条　变更或解除承包合同应当经双方协商同意，并订立新的协议书，由双方签字或盖章，并报乡（镇）承包合同管理部门备案。\
-/

/- 承包合同的协议变更或解除。双方应协商同意，订立新协议书并各自签字或盖章，再报乡镇承包合同管理部门备案。 -/
def amendmentProcedureComplete (mutualConsent newWrittenAgreement
    issuerSignedOrSealed contractorSignedOrSealed filedWithTownshipDepartment : Bool) : Bool :=
  mutualConsent && newWrittenAgreement && issuerSignedOrSealed &&
    contractorSignedOrSealed && filedWithTownshipDepartment

theorem filingRequiredForCompleteProcedure :
    amendmentProcedureComplete true true true true false = false := by decide

example : amendmentProcedureComplete true true true true true = true := by decide
example : amendmentProcedureComplete true true false true true = false := by decide

/- 原文
第二十条　承包方在承包合同有效期间将承包的项目部分或全部转包给第三者，必须经发包方同意，由承包方同第三者订立转包合同，重新明确原承包合同中承包方承担义务的履行人和相互间的经济补偿。已经转包的项目，第三者不得再转包。 \
-/

/- 有效承包合同的项目转包。合同有效期间首次向第三者部分或全部转包，须取得发包方同意、订立转包合同，并重新明确原义务履行人和相互经济补偿。第三者不得再转包。 -/
def subcontractMeetsArticle (originalContractInForce alreadySubcontracted issuerConsented
    subcontractConcluded performancePartySpecified compensationSpecified : Bool) : Bool :=
  originalContractInForce && !alreadySubcontracted && issuerConsented &&
    subcontractConcluded && performancePartySpecified && compensationSpecified

theorem onwardSubcontractProhibited :
    subcontractMeetsArticle true true true true true true = false := by decide

example : subcontractMeetsArticle true false true true true true = true := by decide
example : subcontractMeetsArticle true false true true true false = false := by decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省农村合作经济承包合同管理条例»
