import Std

/- 《呼和浩特市人民代表大会议事规则》
呼和浩特市人民代表大会 · 索引公布日 2023-04-07，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会议事规则»

/- 原文
第二十七条　一个代表团或者十人以上的代表联名提出的议案，经主席团决定不列入本次会议议程的，交有关的专门委员会或者市人民代表大会常务委员会的工作机构在市人民代表大会闭会后进行审议、办理。有关的专门委员会或者市人民代表大会常务委员会的工作机构审议、研究后，向市人民代表大会常务委员会提出审议、办理情况的报告，经市人民代表大会常务委员会会议审议通过后，印发市人民代表大会下次会议。
-/

/- 未列入议程的议案交办。一个代表团提出或至少十名代表联名提出，且主席团决定不列入本次会议议程的，交有关机构闭会后审议、办理。 -/
def postSessionReferral (delegation : Bool) (signers : Nat) (excludedByPresidium : Bool) : Prop :=
  (delegation = true ∨ 10 ≤ signers) ∧ excludedByPresidium = true

theorem postSessionReferralIff (delegation : Bool) (signers : Nat) (excluded : Bool) :
    postSessionReferral delegation signers excluded ↔
      (delegation = true ∧ excluded = true) ∨ (10 ≤ signers ∧ excluded = true) := by
  unfold postSessionReferral
  constructor
  · rintro ⟨h | h, he⟩
    · exact Or.inl ⟨h, he⟩
    · exact Or.inr ⟨h, he⟩
  · rintro (⟨h, he⟩ | ⟨h, he⟩)
    · exact ⟨Or.inl h, he⟩
    · exact ⟨Or.inr h, he⟩

example : postSessionReferral false 10 true := by unfold postSessionReferral; decide
example : ¬ postSessionReferral false 9 true := by unfold postSessionReferral; decide
example : ¬ postSessionReferral true 10 false := by unfold postSessionReferral; decide

/- 原文
第三十一条　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照有关程序审议后，决定提请市人民代表大会审议。
市人民代表大会常务委员会对准备提请市人民代表大会审议的地方性法规案，应当将地方性法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。
-/

/- 法规草案公开征求意见。市人大常委会对准备提请市人大审议的地方性法规案，应当公开草案征求意见，但经主任会议决定不公布的除外。 -/
def publicationRequired (readyForSubmission noPublicationDecision : Bool) : Bool :=
  readyForSubmission && !noPublicationDecision

theorem publicationRequiredUnlessExempt (ready exempt : Bool) :
    publicationRequired ready exempt = true ↔ ready = true ∧ exempt = false := by
  cases ready <;> cases exempt <;> decide

example : publicationRequired true false = true := by decide
example : publicationRequired true true = false := by decide
example : publicationRequired false false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会议事规则»
