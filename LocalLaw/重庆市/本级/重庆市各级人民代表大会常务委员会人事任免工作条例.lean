import Std

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-06-10，施行日 2022-06-10
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
-/

namespace LocalLaw.«重庆市».«重庆市各级人民代表大会常务委员会人事任免工作条例»

/- 原文
第十四条　由人大常委会决定任命、任命、批准任命的国家机关工作人员，工作机构撤销或任职期间去世的，其职务自然终止，不办理免职手续。上述情况应当报人大常委会备案，并由人大常委会予以公告。
-/

/- 人大常委会任命人员自然终止职务。机构撤销或任职期间去世，职务自然终止并须备案和公告。 -/
def article14NaturalTermination (institutionAbolished diedInOffice : Bool) : Bool :=
  institutionAbolished || diedInOffice

def article14FilingAndAnnouncementRequired (institutionAbolished diedInOffice : Bool) : Bool :=
  article14NaturalTermination institutionAbolished diedInOffice

theorem deathTriggersTerminationAndReporting (institutionAbolished : Bool) :
    article14NaturalTermination institutionAbolished true = true ∧
    article14FilingAndAnnouncementRequired institutionAbolished true = true := by
  cases institutionAbolished <;> decide

example : article14NaturalTermination true false = true := by decide
example : article14FilingAndAnnouncementRequired false false = false := by decide

/- 原文
第十六条　凡提请人大常委会决定任命、任命的国家机关工作人员，必须具备法律规定和国家有关规定的任职资格，必须通过由本级人大常委会人事任免工作机构组织的法律知识考试，考试成绩在本届内有效。
不具有任职资格、考试不及格并经补考仍不及格者，不得提请人大常委会会议审议。
-/

/- 决定任命和任命的任职资格与考试。任职资格和本届有效的法律知识考试成绩均为提请审议的条件，考试可经补考及格。 -/
def article16MeetsRequirements
    (qualified currentTerm initialPass retakePass : Bool) : Bool :=
  qualified && currentTerm && (initialPass || retakePass)

theorem passingExamCannotReplaceQualification :
    article16MeetsRequirements false true true false = false := by decide

example : article16MeetsRequirements true true false true = true := by decide
example : article16MeetsRequirements true false true false = false := by decide

/- 原文
第十七条　凡提请本级人大常委会审议的任免案，提名人应当在人大常委会举行会议的七日前向人大常委会提出。特殊情况不能按期提出的，应当向人大常委会主任会议说明。
任免案应当附说明、被提名人的考核材料或者简介等。
提请决定任命、任命、批准任命新设机构的国家机关工作人员，应当附有权机关批准设立该机构的文件。
-/

/- 任免案提交期限与随附材料。提名人须提前七日提交，特殊情况不能按期提出时向主任会议说明；任免案附说明和考核材料或简介，新设机构的任命还须附批准设立文件。 -/
def article17MeetsSubmissionRequirements (daysBeforeMeeting : Nat)
    (exceptionExplained statement assessment biography newInstitution approval : Bool) : Bool :=
  (decide (7 ≤ daysBeforeMeeting) || exceptionExplained) && statement &&
    (assessment || biography) && (!newInstitution || approval)

theorem newInstitutionNeedsEstablishmentApproval (daysBeforeMeeting : Nat) :
    article17MeetsSubmissionRequirements daysBeforeMeeting false true true false true false =
      false := by
  simp [article17MeetsSubmissionRequirements]

example : article17MeetsSubmissionRequirements 6 true true false true true true = true := by decide
example : article17MeetsSubmissionRequirements 6 false true true false false false = false := by decide

/- 原文
第二十二条　人大常委会会议表决任免案、撤销职务案、接受辞职等，一般采用无记名逐人表决方式；经主任会议决定，也可以采用合并表决方式。
人大常委会组成人员对被提名人和辞职人员可以赞成，可以反对，也可以弃权。被提名人和辞职人员必须获得人大常委会组成人员过半数赞成，始得通过。表决结果由会议主持人当场宣布。
-/

/- 被提名人和辞职人员的表决门槛。被提名人和辞职人员须获得人大常委会组成人员过半数赞成。 -/
def article22VotePasses (memberCount yesVotes : Nat) : Bool :=
  decide (memberCount < 2 * yesVotes)

theorem exactlyHalfDoesNotPass (yesVotes : Nat) :
    article22VotePasses (2 * yesVotes) yesVotes = false := by
  simp [article22VotePasses]

example : article22VotePasses 11 6 = true := by decide
example : article22VotePasses 11 5 = false := by decide

/- 原文
第三十条　撤销职务案，分别由本级人大常委会主任会议、人民政府、监察委员会、人民法院、人民检察院提出或者本级人大常委会五分之一以上的组成人员书面联名提出。
-/

/- 撤销职务案的提出主体和联名门槛。主任会议及列明的四类国家机关可以提出，常委会组成人员须以书面方式五分之一以上联名提出。 -/
def article30ProperProposer
    (listedBody writtenJointProposal : Bool) (memberCount signers : Nat) : Bool :=
  listedBody || (writtenJointProposal && decide (memberCount ≤ 5 * signers))

theorem writtenJointProposalAtOneFifthQualifies (signers : Nat) :
    article30ProperProposer false true (5 * signers) signers = true := by
  simp [article30ProperProposer]

example : article30ProperProposer true false 26 0 = true := by decide
example : article30ProperProposer false true 26 5 = false := by decide
example : article30ProperProposer false false 25 5 = false := by decide

end LocalLaw.«重庆市».«重庆市各级人民代表大会常务委员会人事任免工作条例»


/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-06-10，施行日 2022-06-10
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
-/

namespace LocalLaw.«重庆市».«本级».«重庆市各级人民代表大会常务委员会人事任免工作条例».Extra3

/- 原文
第三条　本市各级人大常委会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、"三个代表"重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使任免权。
-/

/- 任免权行使原则。本市各级常委会坚持党的领导及规定的思想指导，依法依宪行使任免权。 -/
def appointmentGovernancePrinciples (standingCommittee partyLeadership prescribedIdeologicalGuidance constitutionalAuthority statutoryProcedure : Bool) : Bool :=
  standingCommittee && partyLeadership && prescribedIdeologicalGuidance && constitutionalAuthority && statutoryProcedure

theorem appointmentGovernancePrinciplesIff (standingCommittee partyLeadership prescribedIdeologicalGuidance constitutionalAuthority statutoryProcedure : Bool) :
    appointmentGovernancePrinciples standingCommittee partyLeadership prescribedIdeologicalGuidance constitutionalAuthority statutoryProcedure = true ↔ standingCommittee = true ∧ partyLeadership = true ∧ prescribedIdeologicalGuidance = true ∧ constitutionalAuthority = true ∧ statutoryProcedure = true := by
  simp [appointmentGovernancePrinciples, Bool.and_eq_true, and_assoc]

example : appointmentGovernancePrinciples true true true true true = true := by decide
example : appointmentGovernancePrinciples false true true true true = false := by decide
example : appointmentGovernancePrinciples true false true true true = false := by decide
example : appointmentGovernancePrinciples true true false true true = false := by decide
example : appointmentGovernancePrinciples true true true false true = false := by decide
example : appointmentGovernancePrinciples true true true true false = false := by decide

/- 原文
第五条　本市各级人大常委会人事任免工作机构在人大常委会的领导下，负责有关决定任免、任免、批准任免等事项的具体工作。
-/

/- 任免工作机构分工。常委会领导下由工作机构具体负责决定任免、任免及批准任免。 -/
def appointmentAdministrativeWork (underStandingCommitteeLeadership handlesDecidedAppointmentsAndRemovals handlesAppointmentsAndRemovals handlesApprovalOfAppointmentsAndRemovals : Bool) : Bool :=
  underStandingCommitteeLeadership && handlesDecidedAppointmentsAndRemovals && handlesAppointmentsAndRemovals && handlesApprovalOfAppointmentsAndRemovals

theorem appointmentAdministrativeWorkIff (underStandingCommitteeLeadership handlesDecidedAppointmentsAndRemovals handlesAppointmentsAndRemovals handlesApprovalOfAppointmentsAndRemovals : Bool) :
    appointmentAdministrativeWork underStandingCommitteeLeadership handlesDecidedAppointmentsAndRemovals handlesAppointmentsAndRemovals handlesApprovalOfAppointmentsAndRemovals = true ↔ underStandingCommitteeLeadership = true ∧ handlesDecidedAppointmentsAndRemovals = true ∧ handlesAppointmentsAndRemovals = true ∧ handlesApprovalOfAppointmentsAndRemovals = true := by
  simp [appointmentAdministrativeWork, Bool.and_eq_true, and_assoc]

example : appointmentAdministrativeWork true true true true = true := by decide
example : appointmentAdministrativeWork false true true true = false := by decide
example : appointmentAdministrativeWork true false true true = false := by decide
example : appointmentAdministrativeWork true true false true = false := by decide
example : appointmentAdministrativeWork true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市各级人民代表大会常务委员会人事任免工作条例».Extra3
