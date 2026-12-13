import Std

/- 《通化市人民代表大会常务委员会议事规则》
通化市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-04-02
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
-/

namespace LocalLaw.«吉林省».«通化市».«通化市人民代表大会常务委员会议事规则»

/- 原文
第十七条　提请常务委员会会议审议的议案，应当在会议召开十日前提交常务委员会。
临时召集的常务委员会会议不适用前款规定。
向常务委员会提出议案，应当同时提出议案文本和说明。
-/

/- 常委会议案提交期限和随附材料。临时召集的会议免于十日前的提交期限，议案文本与说明仍须同时提交。 -/
def ProposalSubmissionCompliant (temporary hasText hasExplanation : Bool)
    (daysBefore : Nat) : Prop :=
  (temporary = true ∨ 10 ≤ daysBefore) ∧ hasText = true ∧ hasExplanation = true

theorem shortNoticeWithMaterialsIffTemporary (temporary : Bool) (daysBefore : Nat)
    (hShort : daysBefore < 10) :
    ProposalSubmissionCompliant temporary true true daysBefore ↔ temporary = true := by
  constructor
  · intro h
    rcases h.1 with hTemporary | hDeadline
    · exact hTemporary
    · exact False.elim (Nat.not_lt_of_ge hDeadline hShort)
  · intro h
    exact ⟨Or.inl h, rfl, rfl⟩

example : ProposalSubmissionCompliant true true true 9 := by
  unfold ProposalSubmissionCompliant
  decide

example : ¬ ProposalSubmissionCompliant true true false 9 := by
  unfold ProposalSubmissionCompliant
  decide

/- 原文
第二十二条　提请批准的国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会审查，也可以同时交其他有关的专门委员会审查，由财政经济委员会向常务委员会会议提出审查结果的报告。有关专门委员会的审查意见印发常务委员会会议。
国民经济和社会发展规划纲要、计划、预算的调整方案和决算草案应当在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查。
-/

/- 财经委员会的初步审查期限与送交对象。适用的草案应当在常委会全体会议审查三十日前交财政经济委员会初步审查。 -/
def PreliminaryReviewSubmissionCompliant (daysBefore : Nat)
    (sentToFinanceCommittee : Bool) : Prop :=
  30 ≤ daysBefore ∧ sentToFinanceCommittee = true

theorem lateOrMissingFinanceSubmission (daysBefore : Nat) (sentToFinanceCommittee : Bool) :
    ¬ PreliminaryReviewSubmissionCompliant daysBefore sentToFinanceCommittee ↔
      daysBefore < 30 ∨ sentToFinanceCommittee = false := by
  unfold PreliminaryReviewSubmissionCompliant
  cases sentToFinanceCommittee <;> simp [Nat.not_le]

example : PreliminaryReviewSubmissionCompliant 30 true := by
  unfold PreliminaryReviewSubmissionCompliant
  decide

example : ¬ PreliminaryReviewSubmissionCompliant 30 false := by
  unfold PreliminaryReviewSubmissionCompliant
  decide

example : ¬ PreliminaryReviewSubmissionCompliant 29 true := by
  unfold PreliminaryReviewSubmissionCompliant
  decide

end LocalLaw.«吉林省».«通化市».«通化市人民代表大会常务委员会议事规则»
