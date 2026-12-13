import Std

/- 《南昌市优化投资环境条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281b5f2b5c7e
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市优化投资环境条例»

/- 原文
第十七条　行政机关及其工作人员不得为企业指定中介服务机构和商业保险机构，不得要求企业在指定的媒体发布广告。
行政机关组织企业参加的各类评比活动，不得收取任何费用。
行政机关组织企业参加各类培训班、学习班等需收取费用的，应当按照价格主管部门依法核定的标准收费，并报同级人民政府法制机构备案。

-/

/- 企业评比活动与培训收费。行政机关组织企业参评不得收费；组织企业参加培训等确需收费时，应符合核定标准并备案。 -/
inductive EnterpriseEvent where
  | evaluation
  | training

def eventFeeCompliant (event : EnterpriseEvent) (charges meetsRate filed : Bool) : Bool :=
  match event with
  | .evaluation => !charges
  | .training => !charges || (meetsRate && filed)

theorem evaluationChargeIsForbidden (meetsRate filed : Bool) :
    eventFeeCompliant .evaluation true meetsRate filed = false := by
  rfl

example : eventFeeCompliant .training true true true = true := by decide
example : eventFeeCompliant .training true true false = false := by decide

/- 原文
第三十二条　因举报实施的行政检查，行政执法人员应当持有本部门负责人签发的检查批准文书，并在检查结束后5日内报同级人民政府法制机构备案。

-/

/- 因举报实施检查的批准文书和备案。因举报实施检查时，执法人员须持有本部门负责人签发的批准文书，并于检查结束后五日内备案。 -/
def complaintInspectionCompliant (signedApproval : Bool) (filingDays : Nat) : Prop :=
  signedApproval = true ∧ filingDays ≤ 5

theorem timelyFilingDoesNotReplaceApproval (filingDays : Nat)
    (compliant : complaintInspectionCompliant false filingDays) : False := by
  exact Bool.noConfusion compliant.1

example : complaintInspectionCompliant true 5 := by unfold complaintInspectionCompliant; decide
example : ¬ complaintInspectionCompliant true 6 := by unfold complaintInspectionCompliant; decide

end LocalLaw.«江西省».«南昌市».«南昌市优化投资环境条例»
