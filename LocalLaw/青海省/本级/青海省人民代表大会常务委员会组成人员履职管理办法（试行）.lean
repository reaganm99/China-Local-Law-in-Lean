import Std

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
青海省人民代表大会常务委员会 · 索引公布日 2018-03-30，施行日 2018-03-30
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
-/

namespace LocalLaw.«青海省».«本级».«青海省人民代表大会常务委员会组成人员履职管理办法（试行）»

/- 原文
第十四条　常委会组成人员在会议期间应当围绕议题，认真准备，积极发言。连续三次常委会分组会议上未发言的，由常委会主任或主持日常工作的副主任进行约谈，予以沟通提醒。
-/

/- 分组会议发言与约谈。连续三次常委会分组会议未发言时，由主任或主持日常工作的副主任约谈。 -/
def meetingReminderRequired (consecutiveSilentMeetings : Nat) : Bool :=
  decide (3 ≤ consecutiveSilentMeetings)

theorem fourSilentMeetingsRequireReminder :
    meetingReminderRequired 4 = true := by decide

example : meetingReminderRequired 3 = true := by decide
example : meetingReminderRequired 2 = false := by decide

/- 原文
第十六条　常委会组成人员一年内连续两次无故不参加常委会组织的履职活动的，由常委会办公厅采取适当方式通报，通报后仍不参加的，应当劝其辞去常委会组成人员职务。
-/

/- 缺席履职活动的通报及劝辞。一年内连续两次无故缺席常委会组织的履职活动须通报，通报后仍不参加的须劝辞。 -/
def attendanceNoticeRequired (consecutiveUnexcusedAbsencesInYear : Nat) : Bool :=
  decide (2 ≤ consecutiveUnexcusedAbsencesInYear)

def resignationAdviceRequired (noticeIssuedForAbsences stillAbsent : Bool) : Bool :=
  noticeIssuedForAbsences && stillAbsent

theorem noResignationAdviceBeforeNotice (stillAbsent : Bool) :
    resignationAdviceRequired false stillAbsent = false := by
  rfl

example : attendanceNoticeRequired 2 = true ∧ resignationAdviceRequired true true = true :=
  by decide
example : attendanceNoticeRequired 1 = false ∧ resignationAdviceRequired true false = false :=
  by decide

end LocalLaw.«青海省».«本级».«青海省人民代表大会常务委员会组成人员履职管理办法（试行）»
