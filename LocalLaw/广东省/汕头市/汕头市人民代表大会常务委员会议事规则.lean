import Std

/- 《汕头市人民代表大会常务委员会议事规则》
汕头市人民代表大会常务委员会 · 索引公布日 2023-08-03，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市人民代表大会常务委员会议事规则»

/- 原文
第十三条　常务委员会办事机构应当在常务委员会举行会议的七日前，将会议日程和议程草案发送常务委员会组成人员和列席人员，会议有关资料应当提前发送常务委员会组成人员。
临时召集的会议不适用前款规定。
-/

/- 会议通知与临时会议例外。常规会议的日程和议程草案至少提前七日发送组成人员及列席人员，相关资料提前发送组成人员。 -/
def meetingNoticeComplies (temporary sentToBoth materialsSentEarly : Bool) (daysBefore : Nat) : Bool :=
  temporary || (sentToBoth && decide (7 ≤ daysBefore) && materialsSentEarly)

theorem meetingNoticeCompliesRule (sentToBoth materialsSentEarly : Bool) (daysBefore : Nat) : meetingNoticeComplies true sentToBoth materialsSentEarly daysBefore = true := by
  rfl

example : meetingNoticeComplies false true true 7 = true := by decide
example : meetingNoticeComplies false true true 6 = false := by decide

/- 原文
第二十五条　提请批准国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会审查，也可以同时交其他有关专门委员会审查，由财政经济委员会向常务委员会会议提出审查结果的报告。有关专门委员会的审查意见印发常务委员会会议。
国民经济和社会发展规划纲要、计划的调整方案应当在常务委员会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查。
预算调整初步方案、决算草案应当在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查。
-/

/- 全体会议审查前的财政经济委员会初审期限。规划纲要或计划调整方案至少提前四十五日送交初审，预算调整初步方案或决算草案至少提前三十日。 -/
def preliminaryReviewTimely (planAdjustment : Bool) (daysBefore : Nat) : Bool :=
  decide ((if planAdjustment then 45 else 30) ≤ daysBefore)

theorem preliminaryReviewTimelyRule  : preliminaryReviewTimely false 30 = true ∧ preliminaryReviewTimely true 30 = false := by
  decide

example : preliminaryReviewTimely true 45 = true := by decide
example : preliminaryReviewTimely false 29 = false := by decide

/- 原文
第二十六条　列入常务委员会会议议程的议案、议案修正案，在交付表决前，提议案人要求撤回的，经主任会议同意，并向常务委员会报告，会议对该议案、议案修正案的审议即行终止。
-/

/- 议案以及议案修正案撤回。已列入会议议程、尚未交付表决，提议案人请求撤回，经主任会议同意且向常委会报告后，审议终止。 -/
def motionReviewEnds (onAgenda beforeVote requested agreed reported : Bool) : Bool :=
  beforeVote && onAgenda && requested && agreed && reported

theorem motionReviewEndsRule (onAgenda requested agreed reported : Bool) : motionReviewEnds onAgenda false requested agreed reported = false := by
  rfl

example : motionReviewEnds true true true true true = true := by decide
example : motionReviewEnds true true true true false = false := by decide

/- 原文
第四十二条　列入常务委员会会议的质询案，在未作出答复前，提质询案人要求撤回的，经主任会议同意，对该质询案的审议即行终止。
-/

/- 质询案撤回。质询案列入会议且未作答复，提质询案人提出撤回并经主任会议同意，审议终止。 -/
def inquiryReviewEnds (listed unanswered requested agreed : Bool) : Bool :=
  agreed && listed && unanswered && requested

theorem inquiryReviewEndsRule (listed unanswered requested : Bool) : inquiryReviewEnds listed unanswered requested false = false := by
  rfl

example : inquiryReviewEnds true true true true = true := by decide
example : inquiryReviewEnds true false true true = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市人民代表大会常务委员会议事规则»


/- 《汕头市人民代表大会常务委员会议事规则》
汕头市人民代表大会常务委员会 · 索引公布日 2023-08-03，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市人民代表大会常务委员会议事规则».Extra37

/- 原文
第三十七条　常务委员会听取的专项工作报告、国民经济和社会发展计划执行情况的报告、预算执行情况的报告、审计工作报告、国有资产管理情况报告、执法检查报告、专题调研报告及其审议意见，市人民政府、市监察委员会、市中级人民法院、市人民检察院对审议意见的研究处理情况或者执行决议情况的报告，向市人民代表大会代表通报并向社会公布。
-/

/- 报告及审议意见的通报和公开。常委会听取的列举报告及其审议意见，以及四机关办理情况报告，须通报代表并向社会公布 -/
inductive StandingReport where
  | specialWork | plan | budget | audit | stateAssets | enforcementInspection | research

inductive FollowupBody where
  | government | supervisoryCommission | intermediateCourt | procuratorate | other

inductive FollowupSubject where
  | handlingOpinions | implementingResolution | other

inductive DisclosureDocument where
  | report (kind : StandingReport)
  | deliberationOpinion (onReport : StandingReport)
  | followup (body : FollowupBody) (subject : FollowupSubject)

def notifyRepresentativesAndPublish : DisclosureDocument → Bool
  | .report _ | .deliberationOpinion _ => true
  | .followup .other _ | .followup _ .other => false
  | .followup _ _ => true

theorem courtImplementationDisclosed :
    notifyRepresentativesAndPublish (.followup .intermediateCourt .implementingResolution) =
      true := rfl

example : notifyRepresentativesAndPublish (.deliberationOpinion .audit) = true := rfl
example : notifyRepresentativesAndPublish (.followup .other .handlingOpinions) = false := rfl

end LocalLaw.«广东省».«汕头市».«汕头市人民代表大会常务委员会议事规则».Extra37
