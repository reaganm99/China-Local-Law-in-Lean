import Std

/- 《江苏省社会保险基金监督条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
-/

namespace LocalLaw.«江苏省».«本级».«江苏省社会保险基金监督条例»

/- 原文
第三十一条　社会保险行政部门、财政部门、审计机关、税务机关对社会保险基金举报等问题线索，应当组织核查，符合立案条件的，应当及时立案。
-/

/- 线索核查和立案。所列监督机关对社会保险基金问题线索组织核查，符合立案条件则应及时立案。 -/
def mustVerifyFundClue (listedAuthority hasFundClue : Bool) : Bool :=
  listedAuthority && hasFundClue

def mustFileFundCasePromptly (listedAuthority hasFundClue meetsFilingConditions : Bool) :
    Bool :=
  mustVerifyFundClue listedAuthority hasFundClue && meetsFilingConditions

theorem verificationDoesNotDependOnFiling :
    mustVerifyFundClue true true = true ∧
    mustFileFundCasePromptly true true false = false := by decide

example : mustFileFundCasePromptly true true true = true := by decide
example : mustFileFundCasePromptly true false true = false := by decide

/- 原文
第四十一条　社会保险费征收机构应当建立健全社会保险费征收检查制度，对参保单位下列事项开展重点检查，发现未足额缴纳社会保险费的，应当责令其限期缴纳或者补足，涉及缴费基数和人数等调整的，应当将相关信息提交社会保险经办机构重新核定：
（一）缴费单位实际的职工工资总额与单位缴费基数之间的差异情况；
（二）各险种缴费人数之间的差异情况；
（三）长期拖欠社会保险费情况。
-/

/- 未足额缴费后的处理。征收机构发现参保单位未足额缴费，应责令限期缴纳或补足。涉及缴费基数、人数等调整时，还应向经办机构提交相关信息重新核定。 -/
def mustOrderPaymentByDeadline (foundUnderpayment : Bool) : Bool :=
  foundUnderpayment

def mustReferForReassessment (foundUnderpayment adjustmentInvolved : Bool) : Bool :=
  foundUnderpayment && adjustmentInvolved

theorem referralRequiresPaymentOrder (foundUnderpayment adjustmentInvolved : Bool) :
    mustReferForReassessment foundUnderpayment adjustmentInvolved = true →
    mustOrderPaymentByDeadline foundUnderpayment = true := by
  cases foundUnderpayment <;> cases adjustmentInvolved <;> decide

example : mustReferForReassessment true true = true := by decide
example : mustReferForReassessment true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省社会保险基金监督条例»
