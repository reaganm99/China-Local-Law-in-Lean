import Std

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-09-19
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会代表建议、批评和意见处理办法»

/- 原文
第十一条　代表应当坚持实事求是，坚持问题导向，发挥专业特长，认真梳理人民群众反映的共性、普遍性问题，注重从法律法规、制度、政策层面研究提出建议、批评和意见；可以通过视察、调研、联系选举单位和人民群众等多种形式发现问题，提出建议、批评和意见。
代表建议、批评和意见应当一事一议，明确具体，注重反映实际情况和问题。
-/

/- 代表建议、批评和意见的内容要求。应当一事一议、明确具体并注重反映实际情况和问题。 -/
def contentCompliant (issues : Nat) (specific reflectsReality : Bool) : Bool :=
  (issues == 1) && specific && reflectsReality

theorem oneIssueWhenContentCompliant (issues : Nat) (specific reflectsReality : Bool)
    (h : contentCompliant issues specific reflectsReality = true) :
    issues = 1 ∧ specific = true := by
  unfold contentCompliant at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

example : contentCompliant 1 true true = true := by decide
example : contentCompliant 2 true true = false := by decide
example : contentCompliant 1 true false = false := by decide

/- 原文
第三十八条　自治区人民代表大会常务委员会举行会议，专门委员会和常务委员会办事机构、工作机构组织有关会议，应当根据会议议程，邀请部分提出相关建议、批评和意见的代表列席或者参加。
-/

/- 有关会议根据议程邀请代表。常务委员会会议及所列机构组织的有关会议，根据议程从提出相关意见的代表中邀请部分代表。 -/
inductive MeetingOrganizer where
  | standingCommittee
  | specialCommittee
  | standingCommitteeOffice
  | standingCommitteeWorkingBody
  | other

def withinMeetingScope : MeetingOrganizer → Bool
  | .other => false
  | _ => true

def eligibleForInvitation (organizer : MeetingOrganizer) (agendaRelated raisedRelevant : Bool) : Bool :=
  withinMeetingScope organizer && agendaRelated && raisedRelevant

theorem invitableRaisedRelevantProposal (organizer : MeetingOrganizer) (agendaRelated raisedRelevant : Bool)
    (h : eligibleForInvitation organizer agendaRelated raisedRelevant = true) :
    agendaRelated = true ∧ raisedRelevant = true := by
  unfold eligibleForInvitation at h
  simp only [Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : eligibleForInvitation .specialCommittee true true = true := by decide
example : eligibleForInvitation .other true true = false := by decide
example : eligibleForInvitation .standingCommittee true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区人民代表大会代表建议、批评和意见处理办法»
