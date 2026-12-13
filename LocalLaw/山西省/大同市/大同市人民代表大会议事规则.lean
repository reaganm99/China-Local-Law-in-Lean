import Std

/- 《大同市人民代表大会议事规则》
大同市人民代表大会 · 索引公布日 2026-04-21，施行日 2026-04-21
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会议事规则»

/- 原文
第十条　在代表大会会议举行的三十日前，常务委员会应当公布开会的日期和建议议程，并通知代表。
拟提请代表大会会议审议的法规草案、工作报告草稿应当在会议举行前发放代表征求意见。
临时召开的代表大会会议，不适用前两款规定。
-/

/- 代表大会会前通知与征求意见。普通会议须至少提前三十日公布日期和建议议程并通知代表，拟审议草案和报告草稿须在会前发放征求意见。临时会议免于这两款要求。 -/
def meetingPreparationMet (temporary : Bool) (noticeDays : Nat)
    (dateAndAgendaPublished representativesNotified draftsDistributedBeforeMeeting : Bool) :
    Bool :=
  temporary || (decide (30 ≤ noticeDays) && dateAndAgendaPublished &&
    representativesNotified && draftsDistributedBeforeMeeting)

theorem regularMeetingNeedsThirtyDays (noticeDays : Nat) (published notified distributed : Bool)
    (shortNotice : noticeDays < 30) :
    meetingPreparationMet false noticeDays published notified distributed = false := by
  simp [meetingPreparationMet, Nat.not_le.mpr shortNotice]

example : meetingPreparationMet false 30 true true true = true := rfl
example : meetingPreparationMet false 29 true true true = false := rfl
example : meetingPreparationMet true 0 false false false = true := rfl

/- 原文
第二十八条　代表十人以上联名，可以对列入会议议程的议案或者准备交付代表大会表决的决议草案提出书面修正案。修正案应当在代表大会表决前举行的主席团会议召开四个小时前提出，由主席团决定是否提交代表团审议和提请代表大会全体会议表决。
-/

/- 书面修正案的提出条件。十名以上代表可联名对列入议程的议案或备交表决的决议草案提出书面修正案，须在表决前举行的主席团会议召开四小时前提出。 -/
def meetsAmendmentSubmissionConditions (signers hoursBeforePresidium : Nat)
    (agendaMotion draftResolutionReadyForVote written : Bool) : Bool :=
  decide (10 ≤ signers) && decide (4 ≤ hoursBeforePresidium) &&
    (agendaMotion || draftResolutionReadyForVote) && written

theorem nineSignersInsufficient :
    meetsAmendmentSubmissionConditions 9 4 true false true = false := by
  decide

example : meetsAmendmentSubmissionConditions 10 4 false true true = true := rfl
example : meetsAmendmentSubmissionConditions 10 3 true false true = false := rfl
example : meetsAmendmentSubmissionConditions 10 4 false false true = false := rfl

end LocalLaw.«山西省».«大同市».«大同市人民代表大会议事规则»
