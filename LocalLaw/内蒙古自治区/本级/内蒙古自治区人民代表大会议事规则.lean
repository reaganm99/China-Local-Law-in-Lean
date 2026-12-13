import Std

/- 《内蒙古自治区人民代表大会议事规则》
内蒙古自治区人民代表大会 · 索引公布日 2022-01-24，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会议事规则»

/- 原文
第三十三条　向自治区人民代表大会提出的地方性法规案，在自治区人民代表大会闭会期间，可以先向自治区人民代表大会常务委员会提出，经自治区人民代表大会常务委员会会议依照有关程序审议后，决定提请自治区人民代表大会审议。
自治区人民代表大会常务委员会对准备提请自治区人民代表大会审议的地方性法规案，应当将地方性法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。
-/

/- 第二款对准备提请大会审议的地方性法规草案的公布和征求意见义务。常委会准备提请大会审议，且主任会议未决定不公布时，应将草案向社会公布并广泛征求意见。 -/
def publicationRequired (preparedForCongress nonpublicationDecided : Bool) : Bool :=
  preparedForCongress && !nonpublicationDecided

theorem publication_required_iff (prepared exempted : Bool) :
    publicationRequired prepared exempted = true ↔
      prepared = true ∧ exempted = false := by
  cases prepared <;> cases exempted <;> decide

example : publicationRequired true false = true := rfl
example : publicationRequired true true = false := rfl
example : publicationRequired false false = false := rfl

/- 原文
第三十六条　一个代表团或者十人以上的代表联名提出的议案，经主席团决定不列入本次会议议程的，交有关的专门委员会或者自治区人民代表大会常务委员会的工作机构在自治区人民代表大会闭会后进行审议、办理。有关的专门委员会或者自治区人民代表大会常务委员会的工作机构审议、研究后，向自治区人民代表大会常务委员会提出审议、办理情况的报告，经自治区人民代表大会常务委员会会议审议通过后，印发自治区人民代表大会下次会议。
-/

/- 议案交有关专门委员会或常委会工作机构在闭会后审议办理的条件。一个代表团提出或者至少十名代表联名提出的议案，经主席团决定不列入本次会议议程的，交闭会后审议办理。 -/
def postSessionReferral (delegationProposal : Bool) (jointRepresentatives : Nat)
    (excludedByPresidium : Bool) : Bool :=
  excludedByPresidium && (delegationProposal || decide (10 ≤ jointRepresentatives))

theorem post_session_referral_iff (delegation excluded : Bool) (representatives : Nat) :
    postSessionReferral delegation representatives excluded = true ↔
      excluded = true ∧ (delegation = true ∨ 10 ≤ representatives) := by
  simp [postSessionReferral]

example : postSessionReferral false 10 true = true := by decide
example : postSessionReferral false 9 true = false := by decide
example : postSessionReferral true 0 true = true := by decide
example : postSessionReferral true 10 false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会议事规则»
