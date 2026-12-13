import Std

/- 《黑河市人民代表大会常务委员会议事规则》
黑河市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市人民代表大会常务委员会议事规则»

/- 原文
第三十三条　常务委员会办公室应当在常务委员会举行会议的七日前，将专项工作报告、调研报告及时送交常务委员会组成人员。
临时召集的常务委员会会议不适用前款规定。
-/

/- 报告送交期限。常规常委会会议的专项工作报告和调研报告应在会议七日前送交常委会组成人员，临时召集的会议不适用此期限 -/
def reportDeliveryTimingSatisfied (speciallyConvoked : Bool) (daysBeforeMeeting : Nat) : Bool :=
  speciallyConvoked || decide (7 ≤ daysBeforeMeeting)

theorem shorterLeadTimeRequiresSpecialMeeting
    (speciallyConvoked : Bool) (daysBeforeMeeting : Nat) (tooLate : daysBeforeMeeting < 7) :
    reportDeliveryTimingSatisfied speciallyConvoked daysBeforeMeeting = speciallyConvoked := by
  simp [reportDeliveryTimingSatisfied, Nat.not_le_of_gt tooLate]

example : reportDeliveryTimingSatisfied false 7 = true := by decide
example : reportDeliveryTimingSatisfied false 6 = false := by decide
example : reportDeliveryTimingSatisfied true 6 = true := by decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市人民代表大会常务委员会议事规则»


/- 《黑河市人民代表大会常务委员会议事规则》
黑河市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市人民代表大会常务委员会议事规则».Extra44

/- 原文
第四十四条　质询案由主任会议决定交由有关的专门委员会审议或者提请常务委员会会议审议。
-/

/- 质询案审议的决定主体与审议途径。主任会议决定将质询案交由有关的专门委员会审议，或者提请常务委员会会议审议。 -/
inductive InterpellationReviewRoute where
  | relevantSpecialCommittee
  | standingCommitteeSession
  | other
  deriving DecidableEq

def ValidInterpellationReview (decidedByDirectorsMeeting : Prop)
    (route : InterpellationReviewRoute) : Prop :=
  decidedByDirectorsMeeting ∧
    (route = .relevantSpecialCommittee ∨ route = .standingCommitteeSession)

theorem review_arrangement_iff (decidedByDirectorsMeeting : Prop)
    (route : InterpellationReviewRoute) :
    ValidInterpellationReview decidedByDirectorsMeeting route ↔
      (decidedByDirectorsMeeting ∧ route = .relevantSpecialCommittee) ∨
      (decidedByDirectorsMeeting ∧ route = .standingCommitteeSession) := by
  constructor
  · rintro ⟨decision, related | session⟩
    · exact Or.inl ⟨decision, related⟩
    · exact Or.inr ⟨decision, session⟩
  · rintro (⟨decision, related⟩ | ⟨decision, session⟩)
    · exact ⟨decision, Or.inl related⟩
    · exact ⟨decision, Or.inr session⟩

example : ValidInterpellationReview True .relevantSpecialCommittee := by
  unfold ValidInterpellationReview
  decide

example : ValidInterpellationReview True .standingCommitteeSession := by
  unfold ValidInterpellationReview
  decide

example : ¬ ValidInterpellationReview False .standingCommitteeSession := by
  unfold ValidInterpellationReview
  decide

example : ¬ ValidInterpellationReview True .other := by
  unfold ValidInterpellationReview
  decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市人民代表大会常务委员会议事规则».Extra44
