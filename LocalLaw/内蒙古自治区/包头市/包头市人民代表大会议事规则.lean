import Std

/- 《包头市人民代表大会议事规则》
包头市人民代表大会 · 索引公布日 2022-06-02，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市人民代表大会议事规则»

/- 原文
第三十六条　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照有关程序审议后，决定提请市人民代表大会审议。
市人民代表大会常务委员会对准备提请市人民代表大会审议的地方性法规案，应当将地方性法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。
-/

/- 法规草案公开征求意见。市人大常委会准备提请审议的草案原则上公开征求意见，主任会议决定不公布的除外 -/
def publicConsultationRequired (readyForSubmission nonpublicationDecision : Bool) : Bool :=
  readyForSubmission && !nonpublicationDecision

theorem nonpublicationDecisionExempts (ready : Bool) :
    publicConsultationRequired ready true = false := by
  cases ready <;> decide

example : publicConsultationRequired true false = true := by decide
example : publicConsultationRequired false false = false := by decide

/- 原文
第六十五条　质询案在受质询机关答复以前，提质询案的代表团和十人以上联名的代表要求撤回的，经主席团同意，该质询案即行终止。
-/

/- 答复前撤回质询案。答复前，提出质询案的代表团或至少十名原联名代表请求撤回，经主席团同意即行终止 -/
def inquiryTerminates (answered requestingSponsorDelegation presidiumApproval : Bool)
    (requestingJointSponsors : Nat) : Bool :=
  !answered && (requestingSponsorDelegation || decide (10 ≤ requestingJointSponsors)) &&
    presidiumApproval

theorem jointSponsorsThreshold (count : Nat) :
    inquiryTerminates false false true count = true ↔ 10 ≤ count := by
  simp [inquiryTerminates]

example : inquiryTerminates false false true 10 = true := by decide
example : inquiryTerminates false false true 9 = false := by decide
example : inquiryTerminates true true true 10 = false := by decide
example : inquiryTerminates false true false 10 = false := by decide

/- 原文
第七十五条　代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言；在大会全体会议上临时要求发言的，经大会执行主席许可，始得发言。
-/

/- 全体会议发言。事前报名由执行主席安排发言，临时请求发言须经执行主席许可 -/
inductive SpeechRequest where
  | inAdvance (registered arranged : Bool)
  | duringMeeting (permitted : Bool)

def maySpeakAtPlenary : SpeechRequest → Bool
  | .inAdvance registered arranged => registered && arranged
  | .duringMeeting permitted => permitted

theorem impromptuSpeechRequiresPermission (permitted : Bool) :
    maySpeakAtPlenary (.duringMeeting permitted) = permitted := rfl

example : maySpeakAtPlenary (.inAdvance true true) = true := by decide
example : maySpeakAtPlenary (.inAdvance true false) = false := by decide
example : maySpeakAtPlenary (.duringMeeting false) = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市人民代表大会议事规则»


/- 《包头市人民代表大会议事规则》
包头市人民代表大会 · 索引公布日 2022-06-02，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市人民代表大会议事规则».Extra23

/- 原文
第二十三条　市人民代表大会议案审查委员会，由主任委员和副主任委员、委员若干人组成，在主席团领导下工作。
-/

/- 全文。市人大议案审查委员会由主任、副主任及委员组成，在主席团领导下工作。 -/
def billCommitteeStructure23 (municipalCongress chair deputyChair members presidiumLeadership : Bool) : Bool := municipalCongress && chair && deputyChair && members && presidiumLeadership
theorem billCommitteeStructure23Positive : billCommitteeStructure23 true true true true true = true := rfl
example : billCommitteeStructure23 true true true true true = true := rfl
example : billCommitteeStructure23 true true true true false = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市人民代表大会议事规则».Extra23
