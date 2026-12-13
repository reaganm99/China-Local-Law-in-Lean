import Std

/- 《呼和浩特市人民代表大会常务委员会工作条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2022-10-09，施行日 2022-10-09
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会工作条例»

/- 原文
第十三条　常务委员会主任因为健康情况不能工作或者缺位的时候，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止。
-/

/- 代理主任的起始条件。健康原因不能工作或缺位时，由常委会在副主任中推选一人代理 -/
def actingChairStart (unableForHealth vacant committeeSelected deputy : Bool) : Bool :=
  (unableForHealth || vacant) && committeeSelected && deputy

theorem vacancyRequiresSelectedDeputy (vacant committeeSelected deputy : Bool) :
    actingChairStart false vacant committeeSelected deputy =
      (vacant && committeeSelected && deputy) := rfl

example : actingChairStart false true true true = true := rfl
example : actingChairStart false true true false = false := rfl
example : actingChairStart false false true true = false := rfl
example : actingChairStart true false true true = true := rfl

/- 原文
第十四条　在市人民代表大会闭会期间，决定副市长的个别任免；市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长因故不能担任职务的时候，根据主任会议的提名，从市人民政府、市监察委员会、市中级人民法院、市人民检察院副职领导人员中决定代理的人选；决定代理检察长，须报自治区人民检察院和自治区人民代表大会常务委员会备案。
-/

/- 决定代理检察长与备案。闭会期间因故不能任职，根据主任会议提名从副职领导人员中决定代理检察长，并报自治区检察院和人大常委会备案 -/
def meetsActingChiefProsecutorRequirements
    (recess incumbentUnable nominated deputy regionalProcuratorate regionalStandingCommittee : Bool) : Bool :=
  recess && incumbentUnable && nominated && deputy && regionalProcuratorate && regionalStandingCommittee

theorem actingChiefProsecutorRequiresBothFilings
    (regionalProcuratorate regionalStandingCommittee : Bool) :
    meetsActingChiefProsecutorRequirements true true true true
      regionalProcuratorate regionalStandingCommittee =
      (regionalProcuratorate && regionalStandingCommittee) := rfl

example : meetsActingChiefProsecutorRequirements true true true true true true = true := rfl
example : meetsActingChiefProsecutorRequirements true true true true true false = false := rfl
example : meetsActingChiefProsecutorRequirements true true true true false true = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会工作条例»


/- 《呼和浩特市人民代表大会常务委员会工作条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2022-10-09，施行日 2022-10-09
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会工作条例».Extra26

/- 原文
第二十六条　常务委员会举行会议时，召开全体会议，并召开分组会议和联组会议。
-/

/- 常委会会议形式。常委会开会时须召开全体会议、分组会议和联组会议。 -/
def standingCommitteeConferenceFormats (standingCommitteeConvenes plenary groupMeetings jointGroupMeetings : Bool) : Bool :=
  !(standingCommitteeConvenes) || (plenary && groupMeetings && jointGroupMeetings)
theorem standingCommitteeConferenceFormatsRequired (plenary groupMeetings jointGroupMeetings : Bool) :
    standingCommitteeConferenceFormats true plenary groupMeetings jointGroupMeetings = true ↔ plenary = true ∧ groupMeetings = true ∧ jointGroupMeetings = true := by
  simp [standingCommitteeConferenceFormats, Bool.and_eq_true, and_assoc]
example : standingCommitteeConferenceFormats true true true true = true := by decide
example : standingCommitteeConferenceFormats true false true true = false := by decide

/- 原文
第三十六条　常务委员会主任、副主任和秘书长组成主任会议，处理常务委员会的重要日常工作。
-/

/- 主任会议组成及职能。主任、副主任及秘书长组成主任会议，处理常委会重要日常工作。 -/
def standingCommitteeChairsMeeting (chairParticipates deputyChairsParticipate secretaryGeneralParticipates handlesImportantDailyBusiness : Bool) : Bool :=
  chairParticipates && deputyChairsParticipate && secretaryGeneralParticipates && handlesImportantDailyBusiness

theorem standingCommitteeChairsMeetingIff (chairParticipates deputyChairsParticipate secretaryGeneralParticipates handlesImportantDailyBusiness : Bool) :
    standingCommitteeChairsMeeting chairParticipates deputyChairsParticipate secretaryGeneralParticipates handlesImportantDailyBusiness = true ↔ chairParticipates = true ∧ deputyChairsParticipate = true ∧ secretaryGeneralParticipates = true ∧ handlesImportantDailyBusiness = true := by
  simp [standingCommitteeChairsMeeting, Bool.and_eq_true, and_assoc]

example : standingCommitteeChairsMeeting true true true true = true := by decide
example : standingCommitteeChairsMeeting false true true true = false := by decide
example : standingCommitteeChairsMeeting true false true true = false := by decide
example : standingCommitteeChairsMeeting true true false true = false := by decide
example : standingCommitteeChairsMeeting true true true false = false := by decide

/- 原文
第四十六条　专门委员会主任委员主持专门委员会的会议和工作，副主任委员协助主任委员工作。
专门委员会下设办公室，承办专门委员会的日常工作。
-/

/- 专门委员会分工。主任委员主持，副主任委员协助，办公室承办日常工作。 -/
inductive SpecialCommitteeRole where
  | chair | deputy | office
inductive SpecialCommitteeDuty where
  | presiding | assisting | dailyBusiness
  deriving DecidableEq
def specialCommitteeDuty : SpecialCommitteeRole → SpecialCommitteeDuty
  | .chair => .presiding
  | .deputy => .assisting
  | .office => .dailyBusiness
theorem specialCommitteeOfficeDailyBusiness : specialCommitteeDuty .office = .dailyBusiness := by rfl
example : specialCommitteeDuty .chair = .presiding := by decide
example : specialCommitteeDuty .office ≠ .presiding := by decide

/- 原文
第五十四条　常务委员会要组织代表进行多种形式的视察活动。
常务委员会组成人员要有计划地进行视察和调查研究，并提出报告。
-/

/- 组织视察和报告。常委会组织代表多形式视察；组成人员须计划视察调研并提出报告。 -/
def committeeInspectionArrangements (organizesVariedDelegateInspections membersInspectAndResearchAsPlanned membersSubmitReports : Bool) : Bool :=
  organizesVariedDelegateInspections && membersInspectAndResearchAsPlanned && membersSubmitReports

theorem committeeInspectionArrangementsIff (organizesVariedDelegateInspections membersInspectAndResearchAsPlanned membersSubmitReports : Bool) :
    committeeInspectionArrangements organizesVariedDelegateInspections membersInspectAndResearchAsPlanned membersSubmitReports = true ↔ organizesVariedDelegateInspections = true ∧ membersInspectAndResearchAsPlanned = true ∧ membersSubmitReports = true := by
  simp [committeeInspectionArrangements, Bool.and_eq_true, and_assoc]

example : committeeInspectionArrangements true true true = true := by decide
example : committeeInspectionArrangements false true true = false := by decide
example : committeeInspectionArrangements true false true = false := by decide
example : committeeInspectionArrangements true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会工作条例».Extra26
