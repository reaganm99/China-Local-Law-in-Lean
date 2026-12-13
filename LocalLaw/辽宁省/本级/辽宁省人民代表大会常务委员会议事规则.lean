import Std

/- 《辽宁省人民代表大会常务委员会议事规则》
辽宁省人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-05-30
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会常务委员会议事规则»

/- 原文
第十条　常务委员会举行会议，应当在会议举行七日以前，由常务委员会办公厅将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席会议人员；临时召集的会议，可以临时通知。
-/

/- 会议通知期限。常规会议须至少提前七日通知，临时召集的会议可以临时通知。 -/
def noticeTiming (calledAtShortNotice : Bool) (daysBefore : Nat) : Bool :=
  calledAtShortNotice || decide (7 ≤ daysBefore)

theorem regularNoticeSixDays : noticeTiming false 6 = false := by decide

example : noticeTiming false 7 = true := by decide
example : noticeTiming true 0 = true := by decide

/- 原文
第二十条　提请常务委员会会议审议的议案，应当在会议举行十五个工作日前，提交常务委员会。
临时召集的常务委员会会议不适用前款规定。
向常务委员会提出议案，应当同时提出议案文本、说明及其电子文档。
-/

/- 议案提交期限及材料。常规会议的议案须至少提前十五个工作日提交，临时召集的会议可免期限要求，议案文本、说明及电子文档仍须同时提出。 -/
def proposalSubmission (calledAtShortNotice : Bool) (workingDaysBefore : Nat)
    (hasProposal hasExplanation hasElectronicDocuments : Bool) : Bool :=
  (calledAtShortNotice || decide (15 ≤ workingDaysBefore)) &&
    hasProposal && hasExplanation && hasElectronicDocuments

theorem shortNoticeStillRequiresElectronicCopy (days : Nat) :
    proposalSubmission true days true true false = false := by
  simp [proposalSubmission]

example : proposalSubmission false 15 true true true = true := by decide
example : proposalSubmission false 14 true true true = false := by decide
example : proposalSubmission true 0 true true true = true := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会常务委员会议事规则»
