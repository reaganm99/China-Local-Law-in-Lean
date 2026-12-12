import Std

/- 《浙江省村经济合作社组织条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
-/

namespace LocalLaw.«浙江省».«本级».«浙江省村经济合作社组织条例»

/- 原文
第二十条　村经济合作社应当编制社员名册，经公示无异议或者异议不成立的，报乡镇人民政府和县级人民政府农业农村主管部门备案。
-/

/- 全条。合作社应编制社员名册，公示无异议或者异议不成立后，报乡镇人民政府和县级人民政府农业农村主管部门备案。 -/
inductive RosterNoticeResult where
  | awaitingResult
  | noObjection
  | objectionRejected
  | objectionEstablished
  deriving DecidableEq

def RosterFilingTriggered (result : RosterNoticeResult) : Prop :=
  result = .noObjection ∨ result = .objectionRejected

def RequiredRosterFilings (result : RosterNoticeResult) : Prop × Prop :=
  (RosterFilingTriggered result, RosterFilingTriggered result)

theorem rejectedObjectionRequiresBothFilings :
    (RequiredRosterFilings .objectionRejected).1 ∧
      (RequiredRosterFilings .objectionRejected).2 := by
  simp [RequiredRosterFilings, RosterFilingTriggered]

example : (RequiredRosterFilings .noObjection).1 := by
  simp [RequiredRosterFilings, RosterFilingTriggered]

example : ¬ (RequiredRosterFilings .objectionEstablished).2 := by
  simp [RequiredRosterFilings, RosterFilingTriggered]

/- 原文
第二十六条　社员（代表）大会每年至少召开一次。有十分之一以上有选举权的社员提议或者社管会、社监会提议，应当召开临时社员（代表）大会。
-/

/- 全条。社员（代表）大会每年至少召开一次；有十分之一以上有选举权的社员提议，或者社管会、社监会提议，应召开临时大会。 -/
def MeetsAnnualMeetingMinimum (meetings : Nat) : Prop :=
  1 ≤ meetings

def SpecialMeetingRequired
    (votingMembers supportingMembers : Nat) (managementProposal supervisionProposal : Prop) :
    Prop :=
  (0 < supportingMembers ∧ votingMembers ≤ 10 * supportingMembers) ∨
    managementProposal ∨ supervisionProposal

theorem exactTenthTriggersSpecialMeeting (supportingMembers : Nat)
    (positive : 0 < supportingMembers) :
    SpecialMeetingRequired (10 * supportingMembers) supportingMembers False False :=
  Or.inl ⟨positive, Nat.le_refl _⟩

example : MeetsAnnualMeetingMinimum 1 := by simp [MeetsAnnualMeetingMinimum]

example : ¬ MeetsAnnualMeetingMinimum 0 := by simp [MeetsAnnualMeetingMinimum]

example : SpecialMeetingRequired 100 0 False True := by
  simp [SpecialMeetingRequired]

example : ¬ SpecialMeetingRequired 101 10 False False := by
  simp [SpecialMeetingRequired]

end LocalLaw.«浙江省».«本级».«浙江省村经济合作社组织条例»
