import Std

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-12-27，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市人民代表大会常务委员会议事规则»

/- 原文
第十七条　法规案应当在常务委员会会议召开四十五日前，其他议案应当在会议召开十日前，送交有关专门委员会或者常务委员会工作机构。临时召集的常务委员会会议除外。
向常务委员会提出议案，应当同时提出议案文本和说明。
-/

/- 议案提前送交和随案材料。非临时会议的法规案与其他议案分别适用四十五日、十日期限；临时会议仍需同时提出文本和说明。 -/
def proposalCompliant (temporary legislative sentToProperBody submittedTextAndExplanationTogether : Bool)
    (daysBeforeMeeting : Nat) : Prop :=
  (temporary = true ∨ sentToProperBody = true ∧
    (if legislative then 45 else 10) ≤ daysBeforeMeeting) ∧
    submittedTextAndExplanationTogether = true

theorem temporaryMeetingStillRequiresProposalMaterials
    (legislative properBody materials : Bool) (days : Nat) :
    proposalCompliant true legislative properBody materials days ↔ materials = true := by
  simp [proposalCompliant]

example : proposalCompliant false true true true 45 := by
  unfold proposalCompliant
  decide

example : ¬ proposalCompliant false true true true 44 := by
  unfold proposalCompliant
  decide

example : ¬ proposalCompliant true false false false 0 := by
  unfold proposalCompliant
  decide

/- 原文
第二十二条　有关机关应当在常务委员会会议召开二十日前，将报告送交相关专门委员会或者常务委员会工作机构征求意见，对报告修改后，在会议召开十日前送交常务委员会。临时召集的常务委员会会议除外。
-/

/- 报告送交征求意见和修改后再送交的程序。非临时会议的报告应至少提前二十日送交相关机构征求意见，修改后至少提前十日送交常委会。临时会议除外。 -/
def meetingReportCompliant (temporary consultedProperBody revisedBeforeDelivery deliveredToStandingCommittee : Bool)
    (consultationLeadDays deliveryLeadDays : Nat) : Prop :=
  temporary = true ∨
    consultedProperBody = true ∧ 20 ≤ consultationLeadDays ∧
    revisedBeforeDelivery = true ∧ deliveredToStandingCommittee = true ∧ 10 ≤ deliveryLeadDays

theorem regularMeetingReportRequiresRevision (consulted delivered : Bool)
    (consultationDays deliveryDays : Nat) :
    ¬ meetingReportCompliant false consulted false delivered consultationDays deliveryDays := by
  simp [meetingReportCompliant]

example : meetingReportCompliant false true true true 20 10 := by
  unfold meetingReportCompliant
  decide

example : ¬ meetingReportCompliant false true true true 19 10 := by
  unfold meetingReportCompliant
  decide

example : meetingReportCompliant true false false false 0 0 := by
  unfold meetingReportCompliant
  decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市人民代表大会常务委员会议事规则»


/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2022-12-27，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市人民代表大会常务委员会议事规则».Extra4

/- 原文
第四条　常务委员会审议议案、报告和决定事项，实行民主集中制原则，充分发扬民主，集体行使职权**。
-/

/- 常务委员会审议议案、报告和决定事项。实行民主集中制，充分发扬民主，集体行使职权。 -/
def deliberationPrinciples (democraticCentralism fullDemocracy collectiveAuthority : Bool) : Bool :=
  democraticCentralism && fullDemocracy && collectiveAuthority

theorem deliberationPrinciplesTogether (democraticCentralism fullDemocracy collectiveAuthority : Bool) :
    deliberationPrinciples democraticCentralism fullDemocracy collectiveAuthority = true ↔ democraticCentralism = true ∧ fullDemocracy = true ∧ collectiveAuthority = true := by
  simp [deliberationPrinciples, Bool.and_eq_true, and_assoc]

example : deliberationPrinciples true true true = true := by decide
example : deliberationPrinciples true true false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市人民代表大会常务委员会议事规则».Extra4
