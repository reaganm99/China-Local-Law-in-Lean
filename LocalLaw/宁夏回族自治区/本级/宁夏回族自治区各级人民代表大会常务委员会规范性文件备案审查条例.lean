import Std

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第十三条　规范性文件应当自公布之日起三十日内报送备案。
报送备案时，应当一并报送纸质文本和电子文本。
制定机关应当将备案报告、政府令或者公告、有关修改或者废止的决定、规范性文件文本以及说明等有关文件（以下简称备案文件）的纸质文本装订成册，一式五份报送备案。
电子文本应当通过备案审查信息平台报送。报送的电子文本应当包括全部备案文件，并符合相关格式标准和要求。
-/

/- 规范性文件报送备案。公布之日起三十日内一并报送装订成册的一式五份纸本及通过备案审查信息平台提交的完整合格式电子文本。 -/
def filingSubmissionCompliant (elapsedDays paperCopies : Nat)
    (submittedTogether boundPaperIncludesFilingDocuments
      electronicSentThroughPlatform electronicComplete electronicFormatValid : Prop) : Prop :=
  elapsedDays ≤ 30 ∧ paperCopies = 5 ∧ submittedTogether ∧
    boundPaperIncludesFilingDocuments ∧ electronicSentThroughPlatform ∧
    electronicComplete ∧ electronicFormatValid

theorem filingRequiresDeadlineAndCopyCount
    {elapsedDays paperCopies : Nat}
    {submittedTogether boundPaperIncludesFilingDocuments electronicSentThroughPlatform
      electronicComplete electronicFormatValid : Prop}
    (compliant : filingSubmissionCompliant elapsedDays paperCopies submittedTogether
      boundPaperIncludesFilingDocuments electronicSentThroughPlatform electronicComplete
      electronicFormatValid) :
    elapsedDays ≤ 30 ∧ paperCopies = 5 :=
  ⟨compliant.1, compliant.2.1⟩

example : filingSubmissionCompliant 30 5 True True True True True := by
  unfold filingSubmissionCompliant
  decide
example : ¬ filingSubmissionCompliant 31 5 True True True True True := by
  unfold filingSubmissionCompliant
  decide
example : ¬ filingSubmissionCompliant 30 4 True True True True True := by
  unfold filingSubmissionCompliant
  decide

/- 原文
第十四条　备案审查工作机构应当自收到备案文件之日起十日内进行形式审查，对符合法定范围、备案文件齐全、符合格式标准和要求的，予以备案登记并通过备案审查信息平台发送电子回执；对不符合法定范围、备案文件不齐全或者不符合格式标准和要求的，以电子指令形式予以退回并说明理由。
因备案文件不齐全或者不符合格式标准和要求被退回的，制定机关应当自收到电子指令之日起十日内重新报送备案。
-/

/- 备案文件形式审查与退回后的重新报送。法定范围、齐全性与格式要求均通过时予以登记。因文件不齐全或格式不合要求退回时，自收到电子指令起十日内重新报送。 -/
def registrableAfterFormalReview (inScope complete validFormat : Prop) : Prop :=
  inScope ∧ complete ∧ validFormat

def formalReviewResubmissionRequired
    (returnedForIncompleteDocuments returnedForInvalidFormat : Prop) : Prop :=
  returnedForIncompleteDocuments ∨ returnedForInvalidFormat

def resubmissionMeetsDeadline (daysAfterElectronicInstruction : Nat) : Prop :=
  daysAfterElectronicInstruction ≤ 10

theorem scopeOnlyReturnDoesNotTriggerResubmission :
    ¬ formalReviewResubmissionRequired False False := by
  unfold formalReviewResubmissionRequired
  decide

example : registrableAfterFormalReview True True True := by
  unfold registrableAfterFormalReview
  decide
example : ¬ registrableAfterFormalReview True True False := by
  unfold registrableAfterFormalReview
  decide
example : formalReviewResubmissionRequired False True := by
  unfold formalReviewResubmissionRequired
  decide
example : resubmissionMeetsDeadline 10 := by
  unfold resubmissionMeetsDeadline
  decide
example : ¬ resubmissionMeetsDeadline 11 := by
  unfold resubmissionMeetsDeadline
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例»
