import Std

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
吕梁市人民代表大会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市人民代表大会及其常务委员会立法程序规定»

/- 原文
第三十一条　拟经常务委员会一次审议即交付表决的法规案，在常务委员会分组审议后，法制委员会根据各方面意见进行统一审议，提出审议结果的报告和法规草案修改表决稿，交付表决。
-/

/- 拟一次审议即交付表决的法规案。记录分组审议后统一审议交付表决所涉材料 -/
def singleReviewRecord (groupReview unifiedReview report amendedVotingDraft : Bool) : Bool :=
  groupReview && unifiedReview && report && amendedVotingDraft

theorem singleReviewNeedsReport (groups unified draft : Bool) :
    singleReviewRecord groups unified false draft = false := by
  cases groups <;> cases unified <;> rfl

example : singleReviewRecord true true true true = true := rfl
example : singleReviewRecord true true true false = false := rfl

/- 原文
第四十一条　法规解释草案经常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的意见进行统一审议，提出法规解释草案表决稿。
-/

/- 地方性法规解释草案。记录常委会会议审议、法制委员会依常委会组成人员意见统一审议和提出表决稿 -/
def interpretationDraftProcedure
    (standingCommitteeReview unifiedReviewBasedOnMemberViews votingDraft : Bool) : Prop :=
  standingCommitteeReview = true ∧ unifiedReviewBasedOnMemberViews = true ∧ votingDraft = true

theorem interpretationDraftProcedureSteps (meeting unified draft : Bool)
    (completed : interpretationDraftProcedure meeting unified draft) :
    meeting = true ∧ draft = true :=
  ⟨completed.1, completed.2.2⟩

example : interpretationDraftProcedure true true true := by
  unfold interpretationDraftProcedure
  decide
example : ¬ interpretationDraftProcedure true false true := by
  unfold interpretationDraftProcedure
  decide

end LocalLaw.«山西省».«吕梁市».«吕梁市人民代表大会及其常务委员会立法程序规定»
