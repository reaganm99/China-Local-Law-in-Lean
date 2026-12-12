import Std

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2016-07-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
-/

namespace LocalLaw.«重庆市».«重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第四条　人大街道工委设主任一人，副主任一人，委员三人至五人。主任、副主任、委员由区县（自治县）人民代表大会常务委员会任免。主任一般从区县（自治县）人民代表大会代表中提名。
人大街道工委主任、副主任和委员不得担任国家行政机关、审判机关和检察机关的职务；如果担任上述职务，应当辞去人大街道工委的职务。
-/

/- 街道人大工委组成人员席位。主任和副主任各一人，委员三至五人。 -/
def membershipCounts (chair deputy members : Nat) : Prop :=
  chair = 1 ∧ deputy = 1 ∧ 3 ≤ members ∧ members ≤ 5

theorem membershipBounds (chair deputy members : Nat)
    (h : membershipCounts chair deputy members) : 3 ≤ members ∧ members ≤ 5 :=
  h.2.2

example : membershipCounts 1 1 3 := by unfold membershipCounts; decide
example : ¬ membershipCounts 1 1 6 := by unfold membershipCounts; decide

/- 原文
第六条　人大街道工委每个季度至少举行一次会议。人大街道工委举行会议时，可以邀请本辖区的代表、区县（自治县）人民代表大会专门委员会、常务委员会办事机构或者工作机构、街道办事处和区县（自治县）有关国家机关派驻街道工作机构的负责人参加。
街道办事处和区县（自治县）国家机关派驻街道工作机构召开重要会议时，应当邀请人大街道工委主任或者副主任参加，听取其意见和对有关工作的建议。
-/

/- 季度开会频次和重要会议的邀请。人大街道工委每季至少开会一次。街道办或区县国家机关派驻街道工作机构召开重要会议时，应邀请主任或副主任并听取意见和建议。 -/
def meetingDuties (meetings : Nat)
    (coveredImportantMeeting invitedChair invitedDeputy heardAdvice : Prop) : Prop :=
  1 ≤ meetings ∧
    (coveredImportantMeeting → (invitedChair ∨ invitedDeputy) ∧ heardAdvice)

theorem quarterlyMeetingMinimum (meetings : Nat)
    (covered chair deputy advice : Prop)
    (h : meetingDuties meetings covered chair deputy advice) : 1 ≤ meetings :=
  h.1

example : meetingDuties 1 True False True True := by unfold meetingDuties; decide
example : ¬ meetingDuties 1 True False False True := by unfold meetingDuties; decide

/- 原文
第七条　人大街道工委组织本辖区的区县（自治县）人民代表大会代表听取专项工作报告和开展执法检查、专项工作评议提出的建议、意见，交由街道办事处或者区县（自治县）国家机关派驻街道工作机构研究处理。建议、意见的研究处理情况，街道办事处、区县（自治县）国家机关派驻街道工作机构应当书面报送人大街道工委，由人大街道工委向本辖区的区县（自治县）人民代表大会代表通报。
-/

/- 代表意见处理与反馈。指定活动中提出的意见交由街道办或区县国家机关派驻街道工作机构研究处理，处理情况书面报工委，再由工委通报辖区代表。 -/
def feedbackProcess (studiedByStreetOffice studiedByPostedOffice
    reportedInWriting notifiedLocalDeputies : Prop) : Prop :=
  (studiedByStreetOffice ∨ studiedByPostedOffice) ∧
    reportedInWriting ∧ notifiedLocalDeputies

theorem writtenReportAndNotice (street posted written notified : Prop)
    (h : feedbackProcess street posted written notified) : written ∧ notified :=
  h.2

example : feedbackProcess False True True True := by unfold feedbackProcess; decide
example : ¬ feedbackProcess True False False True := by unfold feedbackProcess; decide

end LocalLaw.«重庆市».«重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例»
