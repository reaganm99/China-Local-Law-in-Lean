import Std

/- 《山西省人民代表大会常务委员会议事规则》
山西省人民代表大会常务委员会 · 索引公布日 2023-09-22，施行日 2023-09-22
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
-/

namespace LocalLaw.«山西省».«本级».«山西省人民代表大会常务委员会议事规则»

/- 原文
第二十一条　提请常务委员会会议审议的议案，应当在会议召开十日前将议案文本和说明提交常务委员会。本省地方性法规对相关议案提交时间另有规定的，从其规定。
临时召集的常务委员会会议不适用前款规定。
-/

/- 议案提交期限及例外。临时召集会议不适用本条提交要求。其他会议须提交议案文本和说明，默认提前至少十日，省地方性法规另有规定时使用其规定期限。 -/
def submissionMeetsArticle21 (temporaryMeeting textSubmitted explanationSubmitted : Bool)
    (daysInAdvance : Nat) (specialDeadlineDays : Option Nat) : Prop :=
  temporaryMeeting = true ∨
    (textSubmitted = true ∧ explanationSubmitted = true ∧
      specialDeadlineDays.getD 10 ≤ daysInAdvance)

theorem ordinaryMeetingUsesSpecialDeadline {days deadline : Nat} (h : deadline ≤ days) :
    submissionMeetsArticle21 false true true days (some deadline) :=
  Or.inr ⟨rfl, rfl, h⟩

example : submissionMeetsArticle21 false true true 7 (some 7) := by
  unfold submissionMeetsArticle21
  decide

example : ¬ submissionMeetsArticle21 false true true 7 none := by
  unfold submissionMeetsArticle21
  decide

example : ¬ submissionMeetsArticle21 false true false 10 none := by
  unfold submissionMeetsArticle21
  decide

example : submissionMeetsArticle21 true false false 0 none := Or.inl rfl

/- 原文
第四十五条　提出质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，经主任会议决定，由受质询机关再作答复。
-/

/- 质询案的再次答复。不满意答复的组成人员超过提出质询案的组成人员半数，且已提出要求并经主任会议决定，由受质询机关再次答复。 -/
def secondReplyRequired (proposers dissatisfied : Nat) (requested decided : Bool) : Prop :=
  dissatisfied ≤ proposers ∧ proposers < 2 * dissatisfied ∧
    requested = true ∧ decided = true

theorem exactHalfCannotTriggerSecondReply (half : Nat) :
    ¬ secondReplyRequired (2 * half) half true true := by
  intro h
  exact Nat.lt_irrefl _ h.2.1

example : secondReplyRequired 5 3 true true := by
  unfold secondReplyRequired
  decide

example : ¬ secondReplyRequired 6 3 true true := exactHalfCannotTriggerSecondReply 3

example : ¬ secondReplyRequired 5 3 true false := by
  unfold secondReplyRequired
  decide

end LocalLaw.«山西省».«本级».«山西省人民代表大会常务委员会议事规则»
