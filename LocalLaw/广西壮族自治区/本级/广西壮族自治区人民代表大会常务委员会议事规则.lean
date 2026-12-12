import Std

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-09-23，施行日 2022-09-23
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会常务委员会议事规则»

/- 原文
第十一条　常委会举行会议，常委会办事机构应当在会议举行的十日前，将开会日期、建议会议讨论的主要事项通知常委会组成人员和列席会议的人员。临时召集的常委会会议，可以临时通知。
常委会办事机构应当在常委会会议举行的七日前，将会议审议的议案以及说明、工作报告等有关文件和材料发送常委会组成人员。临时召开的常委会会议除外。
-/

/- 常规会议的通知和材料发送期限。会议日期及主要事项提前十日通知，议案等材料提前七日发送；临时会议不受这两个提前期限限制。 -/
def meetingLeadTimesMet (temporary : Bool) (noticeDays materialDays : Nat) : Prop :=
  temporary = true ∨ (10 ≤ noticeDays ∧ 7 ≤ materialDays)

theorem regular_meeting_lead_times (noticeDays materialDays : Nat) :
    meetingLeadTimesMet false noticeDays materialDays ↔
      10 ≤ noticeDays ∧ 7 ≤ materialDays := by
  simp [meetingLeadTimesMet]

example : meetingLeadTimesMet false 10 7 := by
  unfold meetingLeadTimesMet
  decide

example : ¬ meetingLeadTimesMet false 10 6 := by
  unfold meetingLeadTimesMet
  decide

example : meetingLeadTimesMet true 0 0 := by
  unfold meetingLeadTimesMet
  decide

/- 原文
第三十条　提案人或者常委会组成人员五人以上联名，可以提出对议案的修正案。
修正案应当采用书面形式，并附有修正草案及说明。
-/

/- 提出议案修正案的主体与材料。提案人可提出修正案，常委会组成人员也可五人以上联名提出。修正案须采用书面形式并附修正草案与说明。 -/
def amendmentMeetsRequirements (fromProposer : Bool) (jointMembers : Nat)
    (written hasDraft hasExplanation : Bool) : Prop :=
  (fromProposer = true ∨ 5 ≤ jointMembers) ∧
    written = true ∧ hasDraft = true ∧ hasExplanation = true

theorem joint_amendment_minimum (jointMembers : Nat) :
    amendmentMeetsRequirements false jointMembers true true true ↔
      5 ≤ jointMembers := by
  simp [amendmentMeetsRequirements]

example : amendmentMeetsRequirements false 5 true true true := by
  unfold amendmentMeetsRequirements
  decide

example : ¬ amendmentMeetsRequirements false 4 true true true := by
  unfold amendmentMeetsRequirements
  decide

example : ¬ amendmentMeetsRequirements true 0 true false true := by
  unfold amendmentMeetsRequirements
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会常务委员会议事规则»
