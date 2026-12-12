import Std

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2026-06-17，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州人民代表大会常务委员会议事规则»

/- 原文
第十一条　常务委员会举行会议的七日前，常务委员会办事机构应当将开会日期、地点、建议会议议程等事项，通知常务委员会组成人员以及列席人员；临时召集的会议，可以临时通知。
地方性法规草案、具有法规性质的决议、决定草案及起草说明、审议结果的报告和相关资料，常务委员会办事机构应当在举行会议的五日前发送常务委员会组成人员。
-/

/- 第一款的开会通知期限。通常应在举行会议的七日前通知，临时召集的会议可临时通知。 -/
def MeetingNoticeTimely (speciallyConvened : Bool) (daysInAdvance : Nat) : Prop :=
  speciallyConvened = true ∨ 7 ≤ daysInAdvance

theorem ordinary_notice_below_seven_fails (daysInAdvance : Nat)
    (h : daysInAdvance < 7) : ¬ MeetingNoticeTimely false daysInAdvance := by
  simpa [MeetingNoticeTimely] using Nat.not_le_of_lt h

example : MeetingNoticeTimely false 7 := by unfold MeetingNoticeTimely; decide
example : MeetingNoticeTimely true 0 := by unfold MeetingNoticeTimely; decide
example : ¬ MeetingNoticeTimely false 6 := by unfold MeetingNoticeTimely; decide

/- 原文
第四十七条　出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员应当按表决器，可以表示赞成，可以表示反对，也可以表示弃权。
表决议案和报告，由常务委员会全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
-/

/- 第二款的议案和报告表决门槛。赞成票须超过常务委员会全体组成人员的半数。 -/
def VotePasses (members approvals : Nat) : Prop :=
  members < 2 * approvals

theorem exact_half_fails_passage (members approvals : Nat)
    (h : members = 2 * approvals) : ¬ VotePasses members approvals := by
  simp [VotePasses, h]

example : VotePasses 20 11 := by unfold VotePasses; decide
example : ¬ VotePasses 20 10 := by unfold VotePasses; decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州人民代表大会常务委员会议事规则»
