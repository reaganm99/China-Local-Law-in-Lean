import Std

/- 《大同市人民防空工程建设和管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民防空工程建设和管理条例»

/- 原文
第十九条　申请办理《人民防空工程平时使用证》，使用单位或个人应当向人民防空主管部门提出申请，并提交下列资料：
（一）使用申请书；
（二）使用单位法定代表人的合法证件；
（三）《人民防空工程基本情况登记表》；
（四）与工程隶属单位签订的《人民防空工程租赁合同》；
（五）与工程隶属单位签订的《人民防空工程消防安全责任书》。
-/

/- 平时使用证申请资料。逐项检查向主管部门申请时应提交的五项资料 -/
structure ApplicationDocuments where
  useApplication : Prop
  representativeCredential : Prop
  registrationForm : Prop
  signedLease : Prop
  signedFireResponsibilityStatement : Prop

def documentsComplete (d : ApplicationDocuments) : Prop :=
  d.useApplication ∧ d.representativeCredential ∧ d.registrationForm ∧
    d.signedLease ∧ d.signedFireResponsibilityStatement

theorem completeIncludesSignedDocuments (d : ApplicationDocuments)
    (h : documentsComplete d) : d.signedLease ∧ d.signedFireResponsibilityStatement :=
  h.2.2.2

example : documentsComplete ⟨True, True, True, True, True⟩ := by
  change True ∧ True ∧ True ∧ True ∧ True
  decide
example : ¬ documentsComplete ⟨True, True, True, False, True⟩ := by
  change ¬ (True ∧ True ∧ True ∧ False ∧ True)
  decide

/- 原文
第三十条　违反本条例，《人民防空工程平时使用证》审验不合格的，由县级以上人民政府人民防空主管部门责令限期整改，整改后仍不合格的，不得继续使用。
-/

/- 平时使用证审验整改。区分审验合格、初次不合格和整改后仍不合格的结果 -/
inductive ReviewOutcome where
  | passed | failedInitialReview | failedAfterRectification

inductive ReviewConsequence where
  | noMeasureUnderThisArticle | orderCorrectionByDeadline | continuedUseProhibited

def reviewConsequence : ReviewOutcome → ReviewConsequence
  | .passed => .noMeasureUnderThisArticle
  | .failedInitialReview => .orderCorrectionByDeadline
  | .failedAfterRectification => .continuedUseProhibited

theorem failedRectificationBarsContinuedUse :
    reviewConsequence .failedAfterRectification = .continuedUseProhibited := rfl

example : reviewConsequence .failedInitialReview = .orderCorrectionByDeadline := rfl
example : reviewConsequence .passed = .noMeasureUnderThisArticle := rfl

end LocalLaw.«山西省».«大同市».«大同市人民防空工程建设和管理条例»
