import Std

/- 《广西壮族自治区行政事业性收费管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区行政事业性收费管理条例»

/- 原文
第十三条　行政事业性收费实行统一的收费票据管理制度。收费票据由自治区财政主管部门印制。票据管理办法由自治区财政主管部门另行规定。
收费单位必须使用财政主管部门统一制发的行政事业性收费票据。但属于应税项目的，统一使用税务机关监制的发票。对不使用财政或者税务主管部门统一制发票据的，财会部门不得作为报销凭证。
-/

/- 收费单位开具收费凭证。应税项目使用税务机关监制的发票，其余行政事业性收费使用财政主管部门统一制发的收费票据。 -/
inductive FeeReceipt where
  | uniformFiscalReceipt
  | taxSupervisedInvoice
  | other
  deriving DecidableEq

def feeReceiptMeetsRequirement (taxable : Bool) (receipt : FeeReceipt) : Prop :=
  receipt = if taxable then .taxSupervisedInvoice else .uniformFiscalReceipt

theorem taxableFeeRequiresTaxInvoice (receipt : FeeReceipt)
    (valid : feeReceiptMeetsRequirement true receipt) :
    receipt = .taxSupervisedInvoice := by
  exact valid

example : feeReceiptMeetsRequirement false .uniformFiscalReceipt := by
  unfold feeReceiptMeetsRequirement
  decide

example : ¬ feeReceiptMeetsRequirement true .uniformFiscalReceipt := by
  unfold feeReceiptMeetsRequirement
  decide

/- 原文
第二十条　下列各项属于越权收费，应当予以取消：
（一）未经自治区财政、价格主管部门审核的收费；
（二）行使行政管理职权的单位，将管理职责范围内的公务交所属企业、事业单位以有偿服务、有偿咨询等名义进行的收费，以及摊派性、赞助性的收费；
（三）同一管理行为已经批准收取管理费，又对应发的证件、执照等的收费，国家法律、法规另有规定的除外；
（四）其他不符合本条例规定的收费。
-/

/- 第三项所列重复收取证照费用情形。对同一管理行为，在已批准收取管理费后又收取应发证照的费用，且国家法律、法规没有另行规定的，构成该项应取消的越权收费。 -/
def duplicateCertificateChargeGround
    (sameAdministrativeAct approvedManagementFee chargesRequiredCertificate
      nationalException : Prop) : Prop :=
  sameAdministrativeAct ∧ approvedManagementFee ∧ chargesRequiredCertificate ∧
    ¬ nationalException

theorem statutoryExceptionExcludesDuplicateChargeGround
    {sameAdministrativeAct approvedManagementFee chargesRequiredCertificate nationalException : Prop}
    (exception : nationalException) :
    ¬ duplicateCertificateChargeGround sameAdministrativeAct approvedManagementFee
      chargesRequiredCertificate nationalException := by
  intro ground
  exact ground.2.2.2 exception

example : duplicateCertificateChargeGround True True True False := by
  unfold duplicateCertificateChargeGround
  decide

example : ¬ duplicateCertificateChargeGround True True True True := by
  unfold duplicateCertificateChargeGround
  decide

example : ¬ duplicateCertificateChargeGround False True True False := by
  unfold duplicateCertificateChargeGround
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区行政事业性收费管理条例»
