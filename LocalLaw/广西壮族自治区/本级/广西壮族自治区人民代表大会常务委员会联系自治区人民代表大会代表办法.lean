import Std

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-09-23，施行日 2022-09-23
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法»

/- 原文
第十条　常委会和其他国家机关应当认真听取、研究、吸纳代表的意见建议。对代表出席自治区人民代表大会会议发表的审议意见、列席常委会会议提出的意见建议，能在会议期间反馈的，应当及时向代表反馈；会议期间不能及时反馈的，应当向代表说明情况，会后认真研究并及时反馈。
-/

/- 两类会议意见的反馈。可在会期反馈时须及时反馈。不能及时反馈时须说明情况并在会后研究和及时反馈。 -/
def feedbackCompliant (coveredOpinion canReplyDuring timelyDuring explained studiedAfter timelyAfter : Bool) : Bool :=
  !coveredOpinion ||
    if canReplyDuring then timelyDuring else explained && studiedAfter && timelyAfter

theorem noExplanationFailsDeferredFeedback (studiedAfter timelyAfter : Bool) :
    feedbackCompliant true false false false studiedAfter timelyAfter = false := by
  rfl

example : feedbackCompliant true true true false false false = true := by decide
example : feedbackCompliant true false false true true true = true := by decide
example : feedbackCompliant true false false false true true = false := by decide

/- 原文
第十三条　代表来访、来信向常委会组成人员反映的情况和问题，由常委会代表工作机构统一按照有关规定转相关部门处理，并督促承办部门将处理结果书面答复代表；对代表反映的重大问题，常委会代表工作机构应当及时向常委会主任会议报告。
-/

/- 代表来信来访反映问题。符合条件的问题应转有关部门并督促书面答复。重大问题还须及时报告主任会议。 -/
def handlingCompliant (reportedByVisitOrLetter toCommitteeMember major forwarded urgedWrittenReply timelyReport : Bool) : Bool :=
  !(reportedByVisitOrLetter && toCommitteeMember) ||
    (forwarded && urgedWrittenReply && (!major || timelyReport))

theorem majorIssueRequiresTimelyReport :
    handlingCompliant true true true true true false = false := by decide

example : handlingCompliant true true false true true false = true := by decide
example : handlingCompliant true true true true true true = true := by decide
example : handlingCompliant true true false true false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法»
