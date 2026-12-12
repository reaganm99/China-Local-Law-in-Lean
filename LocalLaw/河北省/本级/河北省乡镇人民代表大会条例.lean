import Std

/- 《河北省乡镇人民代表大会条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
-/

namespace LocalLaw.«河北省».«本级».«河北省乡镇人民代表大会条例»

/- 原文
第十一条　乡镇人民代表大会举行会议时，乡镇人民政府领导人员应当列席会议，其他有关机关、团体负责人，经主席团决定，可以列席会议。
-/

/- 会议列席。会议举行时，乡镇人民政府领导人员应列席，其他有关机关或团体负责人须经主席团决定方可列席 -/
inductive ObserverRole where
  | townshipGovernmentLeader
  | otherRelevantOrganizationHead

def mustObserveMeeting (role : ObserverRole) (meetingHeld : Bool) : Bool :=
  match role with
  | .townshipGovernmentLeader => meetingHeld
  | .otherRelevantOrganizationHead => false

def otherHeadMayObserveMeeting (meetingHeld presidiumApproved : Bool) : Bool :=
  meetingHeld && presidiumApproved

theorem otherHeadMayAttendAfterPresidiumDecision (meetingHeld presidiumApproved : Bool) :
    otherHeadMayObserveMeeting meetingHeld presidiumApproved = true ↔
      meetingHeld = true ∧ presidiumApproved = true := by
  cases meetingHeld <;> cases presidiumApproved <;> decide

example : mustObserveMeeting .townshipGovernmentLeader true = true := rfl
example : otherHeadMayObserveMeeting true true = true := rfl
example : otherHeadMayObserveMeeting true false = false := rfl
example : otherHeadMayObserveMeeting false true = false := rfl

/- 原文
第二十六条　代表资格审查委员会依法对补选的本届乡镇人民代表大会代表资格和选举的下一届人民代表大会代表资格进行审查。
审查当选代表是否符合宪法法律规定的代表基本条件，选举是否符合法律规定，当选代表是否存在破坏选举和其他当选无效的违法行为。应当在报告中提出个别代表当选是否有效以及对个别代表暂不确认当选结果的意见，并向本级人民代表大会主席团提出审查报告，经主席团会议确认，由人民代表大会公告。
-/

/- 代表资格审查报告及公告。将本届补选和下届选举的代表均纳入资格审查，主席团会议确认审查报告后由人民代表大会公告 -/
inductive ElectionKind where
  | currentTermByElection
  | nextTermElection
  | other

def qualificationReviewRequired (kind : ElectionKind) : Bool :=
  match kind with
  | .currentTermByElection | .nextTermElection => true
  | .other => false

def canAnnounceQualificationReview (reportSubmitted presidiumConfirmed : Bool) : Bool :=
  reportSubmitted && presidiumConfirmed

theorem announcementRequiresReportAndConfirmation (reportSubmitted presidiumConfirmed : Bool) :
    canAnnounceQualificationReview reportSubmitted presidiumConfirmed = true ↔
      reportSubmitted = true ∧ presidiumConfirmed = true := by
  cases reportSubmitted <;> cases presidiumConfirmed <;> decide

example : qualificationReviewRequired .currentTermByElection = true := rfl
example : qualificationReviewRequired .nextTermElection = true := rfl
example : canAnnounceQualificationReview true true = true := rfl
example : canAnnounceQualificationReview true false = false := rfl

end LocalLaw.«河北省».«本级».«河北省乡镇人民代表大会条例»
