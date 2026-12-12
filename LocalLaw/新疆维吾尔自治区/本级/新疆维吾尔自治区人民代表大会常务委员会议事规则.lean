import Std

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-10-10
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会议事规则»

/- 原文
第七条　常务委员会会议应当有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
-/

/- 会议出席门槛及视频出席条件。常务委员会会议须由全体组成人员过半数出席；通过网络视频出席须有特殊情况并经主任会议决定。 -/
def attendanceMeetsRequirements
    (members attending : Nat) (usesVideo specialSituation chairDecision : Bool) : Bool :=
  decide (members < 2 * attending) && (!usesVideo || (specialSituation && chairDecision))

theorem halfAttendanceInsufficient (attending : Nat) :
    attendanceMeetsRequirements (2 * attending) attending true true true = false := by
  simp [attendanceMeetsRequirements]

example : attendanceMeetsRequirements 10 6 true true true = true := by decide
example : attendanceMeetsRequirements 10 6 true true false = false := by decide
example : attendanceMeetsRequirements 10 5 false false false = false := by decide

/- 原文
第十一条　常务委员会举行会议的七日前，常务委员会办事机构应当将开会日期、地点、建议会议议程等事项，通知常务委员会组成人员以及列席人员；临时召集的会议，可以临时通知。
地方性法规草案、具有法规性质的决议、决定草案及起草说明、审议结果的报告和相关资料，常务委员会办事机构应当在举行会议的五日前发送常务委员会组成人员。
-/

/- 会议信息通知及材料发送期限。通常须至少提前七日通知组成人员与列席人员，临时召集可临时通知；指定会议材料须至少提前五日发送组成人员。 -/
def meetingNoticeMeetsDeadlines
    (temporaryMeeting : Bool) (noticeDays materialDays : Nat) : Bool :=
  (temporaryMeeting || decide (7 ≤ noticeDays)) && decide (5 ≤ materialDays)

theorem temporaryMeetingStillRequiresMaterialsDeadline (noticeDays materialDays : Nat) :
    meetingNoticeMeetsDeadlines true noticeDays materialDays = decide (5 ≤ materialDays) := by
  simp [meetingNoticeMeetsDeadlines]

example : meetingNoticeMeetsDeadlines true 0 5 = true := by decide
example : meetingNoticeMeetsDeadlines true 0 4 = false := by decide
example : meetingNoticeMeetsDeadlines false 6 5 = false := by decide
example : meetingNoticeMeetsDeadlines false 7 5 = true := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会议事规则»
