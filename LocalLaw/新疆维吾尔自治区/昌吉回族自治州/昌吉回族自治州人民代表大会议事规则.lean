import Std

/- 《昌吉回族自治州人民代表大会议事规则》
昌吉回族自治州人民代表大会 · 索引公布日 2023-05-10，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州人民代表大会议事规则»

/- 原文
第二条　自治州人民代表大会以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家做主、依法治国有机统一,完整准确贯彻新时代党的治疆方略。
-/

/- 三项原则的有机统一。坚持党的领导、人民当家做主、依法治国有机统一 -/
def governancePrinciplesRule (partyLeadership peopleAsMasters ruleOfLaw : Bool) : Bool :=
  partyLeadership && peopleAsMasters && ruleOfLaw

theorem governancePrinciples (a b : Bool) : governancePrinciplesRule a b false = false := by
  cases a <;> cases b <;> rfl

example : governancePrinciplesRule true true true = true := by decide
example : governancePrinciplesRule true true false = false := by decide

/- 原文
第三条　自治州人民代表大会坚持以人民为中心，发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
-/

/- 联系人民、倾听意见和接受监督。自治州人大同人民保持密切联系，倾听意见建议，接受人民监督 -/
def peopleEngagementRule (closeContact listens acceptsOversight : Bool) : Bool :=
  closeContact && listens && acceptsOversight

theorem peopleEngagement (a b : Bool) : peopleEngagementRule a b false = false := by
  cases a <;> cases b <;> rfl

example : peopleEngagementRule true true true = true := by decide
example : peopleEngagementRule true true false = false := by decide

/- 原文
第十一条　自治州人民代表大会会议举行前，代表按照选举单位组成代表团；驻自治州中国人民解放军和中国人民武装警察部队组成一个代表团。
-/

/- 按选举单位组团。人大会议前，代表按选举单位组成代表团 -/
def delegationFormationRule (beforeMeeting byElectoralUnit : Bool) : Bool :=
  beforeMeeting && byElectoralUnit

theorem delegationFormation : delegationFormationRule true true = true := by
  rfl

example : delegationFormationRule true true = true := by decide
example : delegationFormationRule true false = false := by decide

/- 原文
第十四条　审议会议议程草案、主席团和秘书长名单草案以及拟准备提交大会审议的其他事项，提出意见。
-/

/- 会议议程及名单草案审议。审议会议议程、主席团和秘书长名单草案并提出意见 -/
def preparatoryReviewRule (agendaReviewed rosterReviewed opinionsOffered : Bool) : Bool :=
  agendaReviewed && rosterReviewed && opinionsOffered

theorem preparatoryReview (a b : Bool) : preparatoryReviewRule a b false = false := by
  cases a <;> cases b <;> rfl

example : preparatoryReviewRule true true true = true := by decide
example : preparatoryReviewRule true true false = false := by decide

/- 原文
第二十三条　自治州人民代表大会会议设立秘书处。秘书处由秘书长、副秘书长组成，副秘书长协助秘书长工作。秘书处办理主席团交办的事项和会议日常工作。
-/

/- 秘书处工作。秘书处办理主席团交办事项和会议日常工作 -/
def secretariatWorkRule (presidiumAssignment routineMeetingWork : Bool) : Bool :=
  presidiumAssignment || routineMeetingWork

theorem secretariatWork (r : Bool) : secretariatWorkRule true r = true := by
  rfl

example : secretariatWorkRule false true = true := by decide
example : secretariatWorkRule false false = false := by decide

/- 原文
第五十条　自治州人民代表大会会议选举自治州人民代表大会常务委员会组成人员，自治州州长、副州长，自治州监察委员会主任，自治州中级人民法院院长，自治州人民检察院检察长，自治州出席自治区人民代表大会代表，通过自治州人民代表大会专门委员会组成人员。
-/

/- 专门委员会组成人员的产生。由自治州人大会议通过专门委员会组成人员 -/
def approveCommitteeMembersRule (congressMeeting specializedCommitteeMembers : Bool) : Bool :=
  congressMeeting && specializedCommitteeMembers

theorem approveCommitteeMembers (a : Bool) : approveCommitteeMembersRule a false = false := by
  cases a <;> rfl

example : approveCommitteeMembersRule true true = true := by decide
example : approveCommitteeMembersRule true false = false := by decide

/- 原文
第六十四条　质询案按照主席团决定的形式和时间，由受质询机关的负责人在主席团会议、大会全体会议或者有关的专门委员会会议口头答复，或者由受质询的机关书面答复。
-/

/- 质询案书面答复。按主席团决定的形式和时间，由受质询机关书面答复 -/
def writtenInterpellationReplyRule (byQuestionedOrgan writtenFormChosen timely : Bool) : Bool :=
  byQuestionedOrgan && writtenFormChosen && timely

theorem writtenInterpellationReply : writtenInterpellationReplyRule true true true = true := by
  rfl

example : writtenInterpellationReplyRule true true true = true := by decide
example : writtenInterpellationReplyRule false true true = false := by decide

/- 原文
第七十一条　自治州人民代表大会或者常务委员会会议认为必要，可以不公布调查情况和材料。
-/

/- 不公布调查情况和材料。自治州人大或常委会会议认为必要时，可以不公布调查情况和材料 -/
def withholdInvestigationRule (congressMeeting standingCommitteeMeeting considersNecessary : Bool) : Bool :=
  (congressMeeting || standingCommitteeMeeting) && considersNecessary

theorem withholdInvestigation : withholdInvestigationRule false true true = true := by
  rfl

example : withholdInvestigationRule false true true = true := by decide
example : withholdInvestigationRule true false false = false := by decide

/- 原文
第七十二条　代表在自治州人民代表大会各种会议上的发言和表决，不受法律追究。
-/

/- 代表会议发言和表决。代表在自治州人大各种会议上的发言和表决不受法律追究 -/
def meetingSpeechProtectionRule (delegate inCongressMeeting speech vote : Bool) : Bool :=
  delegate && inCongressMeeting && (speech || vote)

theorem meetingSpeechProtection (s : Bool) : meetingSpeechProtectionRule true true s true = true := by
  cases s <;> rfl

example : meetingSpeechProtectionRule true true false true = true := by decide
example : meetingSpeechProtectionRule true false true false = false := by decide

/- 原文
第七十六条　在进行大会表决和选举的全体会议上，代表不进行大会发言。
-/

/- 全体会议进行表决和选举时的发言。在进行大会表决和选举的全体会议上代表不进行大会发言 -/
def barPlenarySpeechRule (votingAndElectionPlenary delegateSpeech : Bool) : Bool :=
  votingAndElectionPlenary && delegateSpeech

theorem barPlenarySpeech : barPlenarySpeechRule true true = true := by
  rfl

example : barPlenarySpeechRule true true = true := by decide
example : barPlenarySpeechRule false true = false := by decide

/- 原文
第七十七条　大会全体会议表决议案和决议、决定时，有修正案的，先表决修正案。
-/

/- 修正案优先表决。大会全体会议表决议案、决议或决定而有修正案时，先表决修正案 -/
def amendmentFirstRule (coveredPlenaryVote hasAmendment : Bool) : Bool :=
  coveredPlenaryVote && hasAmendment

theorem amendmentFirst (a : Bool) : amendmentFirstRule a false = false := by
  cases a <;> rfl

example : amendmentFirstRule true true = true := by decide
example : amendmentFirstRule true false = false := by decide

/- 原文
第八十二条　自治州人民代表大会会议审议通过的各项议案、工作报告、决议等依照相关规定分类、整理、归档。
-/

/- 会议通过文件的归档。会议审议通过的议案、工作报告和决议等依规分类、整理、归档 -/
def archiveApprovedDocumentsRule (classified organized filed : Bool) : Bool :=
  classified && organized && filed

theorem archiveApprovedDocuments (a b : Bool) : archiveApprovedDocumentsRule a b false = false := by
  cases a <;> cases b <;> rfl

example : archiveApprovedDocumentsRule true true true = true := by decide
example : archiveApprovedDocumentsRule true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州人民代表大会议事规则»
