import Std

/- 《伊犁哈萨克自治州人民代表大会议事规则》
伊犁哈萨克自治州人民代表大会 · 索引公布日 2024-08-10，施行日 2024-08-10
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州人民代表大会议事规则»

/- 原文
第三条　自治州人民代表大会行使职权，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，坚持党的领导、人民当家作主、依法治国有机统一。
自治州人民代表大会议事活动，坚持以人民为中心，坚持和发展全过程人民民主，依照法定权限，遵循法定程序，实行民主集中制原则，充分发扬民主，集体行使职权。
-/

/- 自治州人大议事活动中的法定权限、程序和集体行使职权。以三个布尔条件表现本款所列程序约束中的一部分。 -/
def proceduralConditions (withinAuthority followsProcedure collective : Bool) : Bool :=
  withinAuthority && followsProcedure && collective

theorem noncollectiveFails (withinAuthority followsProcedure : Bool) :
    proceduralConditions withinAuthority followsProcedure false = false := by
  simp [proceduralConditions]

example : proceduralConditions true true true = true := by decide
example : proceduralConditions true false true = false := by decide

/- 原文
第十三条　主席团第一次会议分两个阶段举行。第一阶段会议推选主席团常务主席若干人，由自治州人民代表大会常务委员会主任召集并主持；第二阶段会议由推选出的主席团常务主席主持，并决定下列事项：
（一）推选大会全体会议执行主席；
（二）决定大会副秘书长的人选；
（三）决定会议日程；
（四）决定会议期间代表提出议案的截止时间；
（五）其他需要主席团第一次会议决定的事项。
-/

/- 主席团第一次会议两个阶段的主持安排。第一阶段由自治州人大常委会主任主持，第二阶段由推选出的主席团常务主席主持。 -/
inductive FirstMeetingStage where
  | first
  | second
  deriving DecidableEq

inductive FirstMeetingChair where
  | standingCommitteeDirector
  | electedPresidiumStandingChairs
  deriving DecidableEq

def meetingChair : FirstMeetingStage → FirstMeetingChair
  | .first => .standingCommitteeDirector
  | .second => .electedPresidiumStandingChairs

theorem secondStageChair :
    meetingChair .second = .electedPresidiumStandingChairs := rfl

example : meetingChair .first = .standingCommitteeDirector := by decide
example : meetingChair .first ≠ .electedPresidiumStandingChairs := by decide

/- 原文
第二十二条　自治州人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
-/

/- 大会以技术手段便利代表履职。电子化会议文件资料以及以网络视频等方式为代表履职提供便利和服务，分别建模为会议的两项措施。 -/
def meetingTechMeasures (electronicDocuments technologyAssistedServices : Bool) : Bool :=
  electronicDocuments && technologyAssistedServices

theorem documentsAloneInsufficient :
    meetingTechMeasures true false = false := rfl

example : meetingTechMeasures true true = true := by decide
example : meetingTechMeasures false true = false := by decide

/- 原文
第三十二条　自治州人民代表大会代表向自治州人民代表大会提出的对各方面工作的建议、批评和意见，由自治州人民代表大会常务委员会的办事机构交由有关机关、组织研究办理。
-/

/- 代表向大会提出建议、批评和意见的交办路径。三类事项均由自治州人大常委会办事机构交有关机关、组织研究办理。 -/
inductive RepresentativeSubmission where
  | suggestion
  | criticism
  | opinion
  deriving DecidableEq

inductive FeedbackActor where
  | standingCommitteeOffice
  | relevantOrgansAndOrganizations
  deriving DecidableEq

def feedbackReferral (_submission : RepresentativeSubmission) :
    FeedbackActor × FeedbackActor :=
  (.standingCommitteeOffice, .relevantOrgansAndOrganizations)

theorem feedbackReferralRoute (submission : RepresentativeSubmission) :
    feedbackReferral submission =
      (.standingCommitteeOffice, .relevantOrgansAndOrganizations) := rfl

example : (feedbackReferral .criticism).2 = .relevantOrgansAndOrganizations := by decide
example : (feedbackReferral .opinion).2 ≠ .standingCommitteeOffice := by decide

/- 原文
第三十七条　自治州国民经济和社会发展计划、自治州预算经自治州人民代表大会批准后，在执行过程中必须作部分调整的，州人民政府应当将调整方案提请州人民代表大会常务委员会审查和批准。
-/

/- 已获大会批准的自治州计划或预算在执行中必须部分调整。州人民政府应将调整方案提请州人大常委会审查和批准。 -/
def mustSubmitAdjustmentForReviewAndApproval
    (approvedByCongress inExecution partialAdjustmentNecessary : Bool) : Bool :=
  approvedByCongress && inExecution && partialAdjustmentNecessary

theorem approvedExecutionAdjustmentRequiresReview :
    mustSubmitAdjustmentForReviewAndApproval true true true = true := rfl

example : mustSubmitAdjustmentForReviewAndApproval true true true = true := by decide
example : mustSubmitAdjustmentForReviewAndApproval true true false = false := by decide

/- 原文
第四十八条　自治州人民代表大会常务委员会组成人员、专门委员会组成人员，辞去州人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止。
-/

/- 代表辞职请求获接受时相应委员会职务的终止。常委会或专门委员会组成人员辞去自治州人大代表职务的请求被接受后，相应职务终止。 -/
def committeeOfficeTerminatesUnderResignation
    (holdsCommitteeOffice resignationAccepted : Bool) : Bool :=
  holdsCommitteeOffice && resignationAccepted

theorem acceptedResignationEndsHeldOffice :
    committeeOfficeTerminatesUnderResignation true true = true := rfl

example : committeeOfficeTerminatesUnderResignation true true = true := by decide
example : committeeOfficeTerminatesUnderResignation true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州人民代表大会议事规则»
