import Std

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
铜陵市人民代表大会 · 施行日 2016-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市人民代表大会及其常务委员会立法程序规定»

/- 原文
第二十条　常务委员会分组审议法规案时，应全文宣读法规草案或者法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应在全体会议上全文宣读。
-/

/- 常委会审议和表决前的全文宣读。分组审议时全文宣读草案或者草案修改文本；提交表决的表决稿在表决前于全体会议全文宣读。 -/
structure FullReadings where
  draftOrRevisedDraftDuringGroupReview : Bool
  votingDraftInPlenaryBeforeVote : Bool

def requiredFullReadings (groupReview submittedForVote : Bool) : FullReadings :=
  ⟨groupReview, submittedForVote⟩

theorem groupReviewAndSubmissionRequireBothReadings (groupReview submittedForVote : Bool)
    (review : groupReview = true) (submission : submittedForVote = true) :
    requiredFullReadings groupReview submittedForVote = ⟨true, true⟩ := by
  simp [requiredFullReadings, review, submission]

example : (requiredFullReadings true false).draftOrRevisedDraftDuringGroupReview = true := by decide
example : (requiredFullReadings true false).votingDraftInPlenaryBeforeVote = false := by decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市人民代表大会及其常务委员会立法程序规定»
